import 'package:repository_practice/repository_practice/note.dart';
import 'package:repository_practice/repository_practice/note_repository.dart';
import 'package:repository_practice/repository_practice/note_service.dart';
import 'package:flutter/widgets.dart';
import 'package:repository_practice/repository_practice/note_database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = await openNoteDatabase();
  final repository = NoteRepository(database);
  final service = NoteService(repository);

  debugPrint((await service.createNote(Note(id: 1, title: "Test"))).toString());
  debugPrint((await service.createNote(Note(id: 2, title: ""))).toString());
  debugPrint((await service.createNote(Note(id: 3, title: "   "))).toString());

  final notes = await repository.getAll();

  for (final note in notes) {
    debugPrint("${note.id}, ${note.title}");
  }

  await database.close();
}
