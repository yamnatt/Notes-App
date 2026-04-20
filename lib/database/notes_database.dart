import 'package:sqflite/sqflite.dart'; as sqflite;
import 'package:path/path.dart';

class NotesDatabase {

  static final NotesDatabase instance = NotesDatabase.init();

  NotesDatabase.init();

  static sqflite.Database? _database;

  Future<sqflite.Database> _initDB(String filePath) async {
    final dpPath = await sqflite.getDatabasePath();
    final path = join(dpPath, filePath);

    return await sqfLite.openDatabase(
        path,
        version: 1,
        onCreate: _createDB);
  }
  Future _createDB(sqflite.Database db, int version) async {
    await db.execute('''
        CREATE TABLE notes(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT NOT NULL,
          description TEXT NOT NULL,
          date TEXT NOT NULL,
          color INTEGER NOT NULL DEFAULT 0 
        )'''
    );
  }
  Function<int> addNote(
      String title,String description ,String date,int color) async{
    final db = await instance.database;

    return await db.insert('notes',{
      'title':title,
      'description':description,
      'date':date,
      'color':color
    });
  }
  Future<List<Map<String, dynamic>>> getNotes() async{
    final db = await instance.database;
  }

      )
}