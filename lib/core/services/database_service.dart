import 'package:injectable/injectable.dart';
import 'package:sqflite/sqflite.dart';

@lazySingleton
class DatabaseService {
  final Database _db;

  DatabaseService(this._db);

  /// Raw query for full control
  Future<List<Map<String, dynamic>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    return await _db.query(
      table,
      distinct: distinct,
      columns: columns,
      where: where,
      whereArgs: whereArgs,
      groupBy: groupBy,
      having: having,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
  }

  /// Single insert or update
  Future<int> insert(
    String table,
    Map<String, dynamic> values, {
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.replace,
  }) async {
    return await _db.insert(table, values, conflictAlgorithm: conflictAlgorithm);
  }

  /// Bulk insert or update
  Future<void> insertAll(
    String table,
    List<Map<String, dynamic>> valuesList, {
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.replace,
  }) async {
    final batch = _db.batch();
    for (var values in valuesList) {
      batch.insert(table, values, conflictAlgorithm: conflictAlgorithm);
    }
    await batch.commit(noResult: true);
  }

  /// Update rows
  Future<int> update(
    String table,
    Map<String, dynamic> values, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.replace,
  }) async {
    return await _db.update(
      table,
      values,
      where: where,
      whereArgs: whereArgs,
      conflictAlgorithm: conflictAlgorithm,
    );
  }

  /// Delete rows
  Future<int> delete(String table, {String? where, List<Object?>? whereArgs}) async {
    return await _db.delete(table, where: where, whereArgs: whereArgs);
  }

  /// Clear a specific table
  Future<void> clearTable(String table) async {
    await _db.delete(table);
  }

  /// Execute raw SQL for complex migrations or operations
  Future<void> execute(String sql, [List<Object?>? arguments]) async {
    await _db.execute(sql, arguments);
  }
}
