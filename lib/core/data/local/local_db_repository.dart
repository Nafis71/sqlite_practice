import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class LocalDBRepository {
  static LocalDBRepository? _instance;

  LocalDBRepository._();

  factory LocalDBRepository() => _instance ??= LocalDBRepository._();

  static const String noteTableName = "note";

  Database? localDB;

  Future<Database> getDB() async {
    localDB ??= await openDB();
    return localDB!;
  }

  //db open (path -> if exists than open else create db)
  Future<Database> openDB() async {
    Directory applicationDir = await getApplicationDocumentsDirectory();
    String dbPath = join(applicationDir.path, "note.db");
    return await openDatabase(dbPath, onCreate: (Database db, int version) {
      db.execute(
        "create table $noteTableName (s_no integer primary key autoincrement,title,description)",
      );
    }, version: 2);
  }

  Future<bool> addNote(
      {required String title, required String description}) async {
    Database db = await getDB();
    int rowsAffected = await db.insert(
      noteTableName,
      {
        "title": title,
        "description": description,
      },
    );
    return rowsAffected > 0;
  }

  Future<List<Map<String, dynamic>>> getAllNotes(String tableName)async{
    Database db = await getDB();
    return await db.query(noteTableName);
  }
}
