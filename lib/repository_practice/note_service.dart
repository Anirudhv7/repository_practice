import 'package:repository_practice/repository_practice/note_repository.dart';
import 'package:repository_practice/repository_practice/note.dart';

class NoteService {
  final NoteRepository _repository;
  bool _isValidTitle(String title) {
    return title.trim().isNotEmpty;
  }

  NoteService(this._repository);

  Future<bool> createNote(Note note) async {
    if (!_isValidTitle(note.title)) {
      return false;
    }
    await _repository.addNote(note);

    return true;
  }

  Future<bool> updateNote(Note note) async {
    if (!_isValidTitle(note.title)) {
      return false;
    }
    await _repository.updateNote(note);
    return true;
  }
}
