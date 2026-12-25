import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:repository_practice/repository_practice/note.dart';
import 'package:repository_practice/repository_practice/note_providers.dart';

final notesProvider = AsyncNotifierProvider<NoteNotifier, List<Note>>(
  NoteNotifier.new,
);

class NoteNotifier extends AsyncNotifier<List<Note>> {
  @override
  Future<List<Note>> build() async {
    final repository = await ref.watch(noteRepositoryProvider.future);

    return repository.getAll();
  }

  Future<bool> createNote(Note note) async {
    final noteService = await ref.read(noteServiceProvider.future);

    final success = await noteService.createNote(note);

    if (success == true) {
      ref.invalidateSelf();
    }

    return success;
  }

  Future<void> deleteNote(int id) async {
    final repository = await ref.read(noteRepositoryProvider.future);
    await repository.deleteNote(id);

    ref.invalidateSelf();
  }

  Future<bool> updateNote(Note note) async {
    final service = await ref.read(noteServiceProvider.future);
    final result = await service.updateNote(note);

    if (result == true) {
      ref.invalidateSelf();
    }
    return result;
  }
}
