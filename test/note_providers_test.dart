import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:repository_practice/repository_practice/note.dart';
import 'package:repository_practice/repository_practice/note_providers.dart';
import 'package:repository_practice/repository_practice/note_repository.dart';
import 'package:repository_practice/repository_practice/note_service.dart';
import 'package:repository_practice/repository_practice/note_notifier.dart';
import 'package:sembast/sembast_memory.dart';

void main() {
  late NoteRepository repository;
  late NoteService service;
  late ProviderContainer container;

  int databaseId = 0;

  setUp(() async {
    final database = await databaseFactoryMemory.openDatabase(
      'test_${databaseId++}.db',
    );

    addTearDown(database.close);

    container = ProviderContainer.test(
      overrides: [noteDatabaseProvider.overrideWith((ref) => database)],
    );

    repository = await container.read(noteRepositoryProvider.future);
    service = await container.read(noteServiceProvider.future);
  });

  // SERVICE TESTS

  group('NoteService Tests', () {
    // Test 1
    test('Service saves notes to the shared repository', () async {
      final note = Note(id: 1, title: 'Learn Dart');

      final result = await service.createNote(note);
      final notes = await repository.getAll();

      expect(result, isTrue);
      expect(notes, hasLength(1));
      expect(notes.first.id, 1);
      expect(notes.first.title, 'Learn Dart');
    });

    // Test 2
    test('Service rejects notes with empty titles', () async {
      final note = Note(id: 1, title: '');

      final result = await service.createNote(note);
      final notes = await repository.getAll();

      expect(result, isFalse);
      expect(notes, isEmpty);
    });

    // Test 3
    test('Service rejects whitespace-only titles', () async {
      final note = Note(id: 1, title: '     ');

      final result = await service.createNote(note);
      final notes = await repository.getAll();

      expect(result, isFalse);
      expect(notes, isEmpty);
    });
  });

  // REPOSITORY TESTS

  group('NoteRepository Tests', () {
    // Test 4
    test('Repository updates an existing note', () async {
      final note = Note(id: 1, title: 'Learn Dart');
      await repository.addNote(note);

      final updatedNote = Note(id: 1, title: 'Learn Flutter');
      await repository.updateNote(updatedNote);

      final notes = await repository.getAll();

      expect(notes, hasLength(1));
      expect(notes.first.id, 1);
      expect(notes.first.title, 'Learn Flutter');
    });

    // Test 5
    test('Updating a nonexistent note does not create it', () async {
      final note = Note(id: 999, title: 'Missing Note');

      await repository.updateNote(note);

      final notes = await repository.getAll();

      expect(notes, isEmpty);
    });

    // Test 6
    test('Repository deletes only the requested note', () async {
      await repository.addNote(Note(id: 1, title: 'Learn Dart'));
      await repository.addNote(Note(id: 2, title: 'Learn Flutter'));

      await repository.deleteNote(1);

      final notes = await repository.getAll();

      expect(notes, hasLength(1));
      expect(notes.first.id, 2);
      expect(notes.first.title, 'Learn Flutter');
    });

    // Test 7
    test('Deleting a nonexistent note preserves existing notes', () async {
      await repository.addNote(Note(id: 1, title: 'Learn Dart'));

      await repository.deleteNote(999);

      final notes = await repository.getAll();

      expect(notes, hasLength(1));
      expect(notes.first.id, 1);
      expect(notes.first.title, 'Learn Dart');
    });
  });

  // ASYNC NOTIFIER TESTS

  group('NoteNotifier Tests', () {
    late NoteNotifier notifier;

    setUp(() async {
      await container.read(notesProvider.future);
      notifier = container.read(notesProvider.notifier);
    });

    // Test 8
    test('Notifier initially returns an empty list', () async {
      final notes = await container.read(notesProvider.future);

      expect(notes, isEmpty);
    });

    // Test 9
    test('Notifier creates a note and refreshes state', () async {
      final note = Note(id: 1, title: 'Learn Flutter');

      final result = await notifier.createNote(note);
      final notes = await container.read(notesProvider.future);

      expect(result, isTrue);
      expect(notes, hasLength(1));
      expect(notes.first.id, 1);
      expect(notes.first.title, 'Learn Flutter');
    });

    // Test 10
    test('Notifier rejects an invalid note', () async {
      final note = Note(id: 1, title: '   ');

      final result = await notifier.createNote(note);
      final notes = await container.read(notesProvider.future);

      expect(result, isFalse);
      expect(notes, isEmpty);
    });

    // Test 11
    test('Notifier updates a note and refreshes state', () async {
      await notifier.createNote(Note(id: 1, title: 'Learn Dart'));
      await container.read(notesProvider.future);

      final updatedNote = Note(id: 1, title: 'Learn Flutter');

      final result = await notifier.updateNote(updatedNote);
      final notes = await container.read(notesProvider.future);

      expect(result, isTrue);
      expect(notes, hasLength(1));
      expect(notes.first.id, 1);
      expect(notes.first.title, 'Learn Flutter');
    });

    // Test 12
    test('Notifier rejects an invalid title update', () async {
      await notifier.createNote(Note(id: 1, title: 'Learn Dart'));
      await container.read(notesProvider.future);

      final updatedNote = Note(id: 1, title: '   ');

      final result = await notifier.updateNote(updatedNote);
      final notes = await container.read(notesProvider.future);
      final storedNotes = await repository.getAll();

      expect(result, isFalse);
      expect(notes, hasLength(1));
      expect(notes.first.title, 'Learn Dart');
      expect(storedNotes.single.title, 'Learn Dart');
    });

    // Test 13
    test('Notifier deletes a note and refreshes state', () async {
      await notifier.createNote(Note(id: 1, title: 'Learn Dart'));
      await container.read(notesProvider.future);

      await notifier.createNote(Note(id: 2, title: 'Learn Flutter'));

      final beforeDelete = await container.read(notesProvider.future);

      expect(beforeDelete, hasLength(2));

      await notifier.deleteNote(1);

      final notes = await container.read(notesProvider.future);

      expect(notes, hasLength(1));
      expect(notes.first.id, 2);
      expect(notes.first.title, 'Learn Flutter');
    });
  });
}
