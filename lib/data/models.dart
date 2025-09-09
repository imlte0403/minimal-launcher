class TodoItem {
  final int? id;
  final String title;
  final bool completed;
  final String? notes;

  TodoItem({this.id, required this.title, this.completed = false, this.notes});

  Map<String, Object?> toMap() => {
    'id': id,
    'title': title,
    'completed': completed ? 1 : 0,
    'notes': notes,
  };

  static TodoItem fromMap(Map<String, Object?> map) => TodoItem(
    id: map['id'] as int?,
    title: map['title'] as String,
    completed: (map['completed'] as int) == 1,
    notes: map['notes'] as String?,
  );
}

class FavoriteApp {
  final int? id;
  final String packageName;
  final String displayName;
  final String? iconPath;

  FavoriteApp({
    this.id,
    required this.packageName,
    required this.displayName,
    this.iconPath,
  });

  Map<String, Object?> toMap() => {
    'id': id,
    'package_name': packageName,
    'display_name': displayName,
    'icon_path': iconPath,
  };

  static FavoriteApp fromMap(Map<String, Object?> map) => FavoriteApp(
    id: map['id'] as int?,
    packageName: map['package_name'] as String,
    displayName: map['display_name'] as String,
    iconPath: map['icon_path'] as String?,
  );
}

class NotificationCard {
  final int? id;
  final String app;
  final String title;
  final String body;
  final String category; // e.g., work/life/news
  final int timestampMs;

  NotificationCard({
    this.id,
    required this.app,
    required this.title,
    required this.body,
    required this.category,
    required this.timestampMs,
  });

  Map<String, Object?> toMap() => {
    'id': id,
    'app': app,
    'title': title,
    'body': body,
    'category': category,
    'timestamp_ms': timestampMs,
  };

  static NotificationCard fromMap(Map<String, Object?> map) => NotificationCard(
    id: map['id'] as int?,
    app: map['app'] as String,
    title: map['title'] as String,
    body: map['body'] as String,
    category: map['category'] as String,
    timestampMs: map['timestamp_ms'] as int,
  );
}
