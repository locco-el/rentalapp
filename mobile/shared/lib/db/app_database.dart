import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Database? _db;

  Future<Database> _open() async {
    if (_db != null) return _db!;
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, 'rentwise_cache.db');
    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) => db.execute(
        'CREATE TABLE cache (key TEXT PRIMARY KEY, json TEXT NOT NULL, cached_at INTEGER NOT NULL)',
      ),
    );
    return _db!;
  }

  Future<void> put(String key, String json) async {
    final db = await _open();
    await db.insert(
      'cache',
      {'key': key, 'json': json, 'cached_at': DateTime.now().millisecondsSinceEpoch},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<String?> get(String key) async {
    final db = await _open();
    final rows = await db.query('cache', where: 'key = ?', whereArgs: [key], limit: 1);
    if (rows.isEmpty) return null;
    return rows.first['json'] as String;
  }

  Future<void> clear() async {
    final db = await _open();
    await db.delete('cache');
  }
}