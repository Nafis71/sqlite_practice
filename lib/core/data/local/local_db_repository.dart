import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class LocalDBRepository {
  static LocalDBRepository? _instance;

  LocalDBRepository._();

  factory LocalDBRepository() => _instance ??= LocalDBRepository._();

  final String noteTableName = "note";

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

  Future<bool> write({
    required String tableName,
    required Map<String, dynamic> jsonData,
  }) async {
    Database db = await getDB();
    int rowsAffected = await db.insert(
      tableName,
      jsonData,
    );
    return rowsAffected > 0;
  }

  Future<List<Map<String, dynamic>>> readAll(String tableName) async {
    Database db = await getDB();
    return await db.query(tableName);
  }
}
