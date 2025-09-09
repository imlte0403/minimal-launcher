import 'package:minimal_launcher/data/database_provider.dart';

Future<void> main() async {
  final db = await DatabaseProvider.instance.database;
  // Simple sanity query to ensure tables exist
  await db.rawQuery('SELECT name FROM sqlite_master WHERE type = "table"');
}
