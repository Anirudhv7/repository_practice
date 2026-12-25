import 'package:repository_practice/repository_practice/note.dart';
import 'package:repository_practice/repository_practice/note_database.dart';
import 'package:sembast/sembast.dart';

class NoteRepository {
  final Database _database;

  NoteRepository(this._database);

  Future<void> addNote(Note note) async {
    await notesStore.record(note.id).put(_database, {"title": note.title});
  }

  Future<List<Note>> getAll() async {
    final records = await notesStore.find(_database);

    return records
        .map(
          (record) =>
              Note(id: record.key, title: record.value['title'] as String),
        )
        .toList();
  }

  Future<void> deleteNote(int id) async {
    await notesStore.record(id).delete(_database);
  }

  Future<void> updateNote(Note note) async {
    await notesStore.record(note.id).update(_database, {"title": note.title});
  }
}
