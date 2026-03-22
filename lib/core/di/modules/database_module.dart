import 'package:sqflite/sqflite.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart';

@module
abstract class DatabaseModule {
  @preResolve
  @singleton
  Future<Database> get database async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'azodha.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE tasks (
            id INTEGER PRIMARY KEY,
            userId INTEGER,
            title TEXT,
            completed INTEGER DEFAULT 0,
            isSynced INTEGER DEFAULT 0,
            isDeleted INTEGER DEFAULT 0
          )
        ''');
      },
    );
  }
}
