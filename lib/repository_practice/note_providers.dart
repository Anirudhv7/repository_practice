import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:repository_practice/repository_practice/note_repository.dart';
import 'package:repository_practice/repository_practice/note_service.dart';
import 'package:repository_practice/repository_practice/note_database.dart';
import 'package:sembast/sembast.dart';

final noteDatabaseProvider = FutureProvider<Database>(((ref) {
  return openNoteDatabase();
}));

final noteRepositoryProvider = FutureProvider<NoteRepository>((ref) async {
  final database = await ref.watch(noteDatabaseProvider.future);
  return NoteRepository(database);
});

final noteServiceProvider = FutureProvider<NoteService>(((ref) async {
  return NoteService(await ref.watch(noteRepositoryProvider.future));
}));
