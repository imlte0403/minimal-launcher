import 'package:sqflite/sqflite.dart';
import 'database_provider.dart';
import 'models.dart';

class AppDao {
  AppDao._();
  static final AppDao instance = AppDao._();

  Future<Database> _db() => DatabaseProvider.instance.database;

  // Todos
  Future<int> insertTodo(TodoItem item) async {
    final db = await _db();
    return db.insert(
      'todos',
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<TodoItem>> getTodos() async {
    final db = await _db();
    final rows = await db.query('todos', orderBy: 'id DESC');
    return rows.map((e) => TodoItem.fromMap(e)).toList();
  }

  Future<int> updateTodo(TodoItem item) async {
    final db = await _db();
    return db.update(
      'todos',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  Future<int> deleteTodo(int id) async {
    final db = await _db();
    return db.delete('todos', where: 'id = ?', whereArgs: [id]);
  }

  // Favorite Apps
  Future<int> upsertFavoriteApp(FavoriteApp app) async {
    final db = await _db();
    return db.insert(
      'favorite_apps',
      app.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<FavoriteApp>> getFavoriteApps() async {
    final db = await _db();
    final rows = await db.query('favorite_apps', orderBy: 'display_name ASC');
    return rows.map((e) => FavoriteApp.fromMap(e)).toList();
  }

  Future<int> removeFavoriteAppByPackage(String packageName) async {
    final db = await _db();
    return db.delete(
      'favorite_apps',
      where: 'package_name = ?',
      whereArgs: [packageName],
    );
  }

  // Notification Cards
  Future<int> insertNotification(NotificationCard card) async {
    final db = await _db();
    return db.insert(
      'notification_cards',
      card.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<List<NotificationCard>> getNotifications({int? limit}) async {
    final db = await _db();
    final rows = await db.query(
      'notification_cards',
      orderBy: 'timestamp_ms DESC',
      limit: limit,
    );
    return rows.map((e) => NotificationCard.fromMap(e)).toList();
  }

  Future<int> clearNotifications() async {
    final db = await _db();
    return db.delete('notification_cards');
  }
}
