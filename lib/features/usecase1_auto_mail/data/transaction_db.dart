import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class TransactionDatabase {
  static final TransactionDatabase instance = TransactionDatabase._internal();

  factory TransactionDatabase() => instance;

  TransactionDatabase._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();

    final path = join(dbPath, 'transactions.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE transactions(
            TransID INTEGER PRIMARY KEY,
            TransDesc TEXT,
            TransStatus TEXT,
            TransDateTime TEXT
          )
        ''');
      },
    );
  }

  Future<void> insertTransaction(Map<String, dynamic> data) async {
    final db = await database;

    await db.insert(
      'transactions',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getErrorTransactions() async {
    final db = await database;

    return await db.query(
      'transactions',
      where: 'TransStatus = ?',
      whereArgs: ['Error'],
    );
  }

  Future<List<Map<String, dynamic>>> getAllTransactions() async {
    final db = await database;

    return await db.query('transactions');
  }
}
