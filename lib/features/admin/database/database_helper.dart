import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('gaku.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        role TEXT NOT NULL,
        aktif INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE tentors(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        bidang TEXT NOT NULL,
        status_verifikasi TEXT NOT NULL
      )
    ''');
  }

  // ======================
  // CRUD USERS
  // ======================

  Future<int> insertUser(Map<String, dynamic> user) async {
    final db = await instance.database;
    return await db.insert('users', user);
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    final db = await instance.database;
    return await db.query('users');
  }

  Future<int> updateUser(Map<String, dynamic> user) async {
    final db = await instance.database;

    return await db.update(
      'users',
      user,
      where: 'id = ?',
      whereArgs: [user['id']],
    );
  }

  Future<int> deleteUser(int id) async {
    final db = await instance.database;

    return await db.delete(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ======================
  // CRUD TENTOR
  // ======================

  Future<int> insertTentor(Map<String, dynamic> tentor) async {
    final db = await instance.database;
    return await db.insert('tentors', tentor);
  }

  Future<List<Map<String, dynamic>>> getTentors() async {
    final db = await instance.database;
    return await db.query('tentors');
  }

  Future<int> updateTentor(Map<String, dynamic> tentor) async {
    final db = await instance.database;

    return await db.update(
      'tentors',
      tentor,
      where: 'id = ?',
      whereArgs: [tentor['id']],
    );
  }

  Future<int> deleteTentor(int id) async {
    final db = await instance.database;

    return await db.delete(
      'tentors',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}