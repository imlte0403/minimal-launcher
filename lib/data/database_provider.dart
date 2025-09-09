import 'dart:async';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseProvider {
  DatabaseProvider._();
  static final DatabaseProvider instance = DatabaseProvider._();

  static const int _dbVersion = 1;
  static const String _dbName = 'minimal_launcher.db';

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = p.join(dir.path, _dbName);
    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE todos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            completed INTEGER NOT NULL DEFAULT 0,
            notes TEXT
          );
        ''');
        await db.execute('''
          CREATE TABLE favorite_apps (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            package_name TEXT NOT NULL UNIQUE,
            display_name TEXT NOT NULL,
            icon_path TEXT
          );
        ''');
        await db.execute('''
          CREATE TABLE notification_cards (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            app TEXT NOT NULL,
            title TEXT NOT NULL,
            body TEXT NOT NULL,
            category TEXT NOT NULL,
            timestamp_ms INTEGER NOT NULL
          );
        ''');
        await db.execute(
          'CREATE INDEX IF NOT EXISTS idx_notification_cards_time ON notification_cards(timestamp_ms DESC);',
        );
      },
    );
  }
}
