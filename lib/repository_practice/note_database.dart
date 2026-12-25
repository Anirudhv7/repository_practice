import 'package:sembast/sembast_io.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

Future<Database> openNoteDatabase() async {
  final directory = await getApplicationDocumentsDirectory();
  final databasePath = p.join(directory.path, 'notes.db');

  final database = await databaseFactoryIo.openDatabase(databasePath);

  return database;
}

final notesStore = intMapStoreFactory.store("notes");
