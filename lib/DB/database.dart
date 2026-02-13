import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  // Singleton
  DBHelper._();
  static final DBHelper getInstance = DBHelper._();

  static const String _TABLENOTE = 'note';
  static const String COLUMN_ID = 'id';
  static const String COLUMN_NOTE_TITLE = 'title';
  static const String COLUMN_NOTE_DESCRIPTION = 'description';

  Database? _db;

  Future<Database> get db async {
    return _db ??= await _initDb();
  }

  Future<Database> _initDb() async {
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, "noteDB.db");

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_TABLENOTE (
            $COLUMN_ID INTEGER PRIMARY KEY AUTOINCREMENT,
            $COLUMN_NOTE_TITLE TEXT,
            $COLUMN_NOTE_DESCRIPTION TEXT
          )
        ''');
      },
    );
  }

  // Insert
  Future<int> addNote(Map<String, dynamic> row) async {
    final dbClient = await db;
    return await dbClient.insert(_TABLENOTE, row);
  }

  // Fetch all
  Future<List<Map<String, dynamic>>> fetchNotes() async {
    final dbClient = await db;
    return await dbClient.query(_TABLENOTE);
  }

  // Update
  Future<int> updateNote(Map<String, dynamic> row) async {
    final dbClient = await db;
    return await dbClient.update(
      _TABLENOTE,
      row,
      where: '$COLUMN_ID = ?',
      whereArgs: [row[COLUMN_ID]],
    );
  }

  // Delete
  Future<int> deleteNote(int id) async {
    final dbClient = await db;
    return await dbClient.delete(
      _TABLENOTE,
      where: '$COLUMN_ID = ?',
      whereArgs: [id],
    );
  }
}
