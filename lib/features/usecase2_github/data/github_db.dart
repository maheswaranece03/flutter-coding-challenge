import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class GithubDb {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    final dbPath = await getDatabasesPath();

    final path = join(dbPath, 'github.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE repos(
          name TEXT,
          description TEXT,
          stars INTEGER,
          ownerName TEXT,
          ownerAvatar TEXT
        )
        ''');
      },
    );

    return _database!;
  }

  static Future<void> insertRepo(Map<String, dynamic> repo) async {
    final db = await database;

    await db.insert('repos', repo);
  }
}
