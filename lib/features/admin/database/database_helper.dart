import 'package:path/path.dart';
import 'package:sqflite_common/sqflite.dart';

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
      version: 2,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        role TEXT NOT NULL,
        aktif INTEGER NOT NULL,
        email TEXT UNIQUE,
        password TEXT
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

    await db.execute('''
      CREATE TABLE enrollments(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        student_id INTEGER NOT NULL,
        course_name TEXT NOT NULL,
        notes TEXT,
        progress REAL NOT NULL DEFAULT 0.0,
        enrollment_date TEXT NOT NULL,
        FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE testimonials(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        student_id INTEGER NOT NULL,
        student_name TEXT NOT NULL,
        comment TEXT NOT NULL,
        rating INTEGER NOT NULL,
        status TEXT NOT NULL,
        FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE
      )
    ''');
  }

  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      try {
        await db.execute('ALTER TABLE users ADD COLUMN email TEXT');
        await db.execute('ALTER TABLE users ADD COLUMN password TEXT');
      } catch (_) {}

      await db.execute('''
        CREATE TABLE IF NOT EXISTS enrollments(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          student_id INTEGER NOT NULL,
          course_name TEXT NOT NULL,
          notes TEXT,
          progress REAL NOT NULL DEFAULT 0.0,
          enrollment_date TEXT NOT NULL,
          FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE
        )
      ''');

      await db.execute('''
        CREATE TABLE IF NOT EXISTS testimonials(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          student_id INTEGER NOT NULL,
          student_name TEXT NOT NULL,
          comment TEXT NOT NULL,
          rating INTEGER NOT NULL,
          status TEXT NOT NULL,
          FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE
        )
      ''');
    }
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

  // ======================
  // STUDENT AUTHENTICATION
  // ======================

  Future<Map<String, dynamic>?> getUserByEmailAndPassword(String email, String password) async {
    final db = await instance.database;
    final results = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (results.isNotEmpty) {
      return results.first;
    }
    return null;
  }

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    final db = await instance.database;
    final results = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );

    if (results.isNotEmpty) {
      return results.first;
    }
    return null;
  }

  // ======================
  // CRUD ENROLLMENTS
  // ======================

  Future<int> insertEnrollment(Map<String, dynamic> enrollment) async {
    final db = await instance.database;
    return await db.insert('enrollments', enrollment);
  }

  Future<List<Map<String, dynamic>>> getEnrollmentsByStudent(int studentId) async {
    final db = await instance.database;
    return await db.query(
      'enrollments',
      where: 'student_id = ?',
      whereArgs: [studentId],
    );
  }

  Future<int> updateEnrollment(Map<String, dynamic> enrollment) async {
    final db = await instance.database;
    return await db.update(
      'enrollments',
      enrollment,
      where: 'id = ?',
      whereArgs: [enrollment['id']],
    );
  }

  Future<int> deleteEnrollment(int id) async {
    final db = await instance.database;
    return await db.delete(
      'enrollments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ======================
  // CRUD TESTIMONIALS
  // ======================

  Future<int> insertTestimonial(Map<String, dynamic> testimonial) async {
    final db = await instance.database;
    return await db.insert('testimonials', testimonial);
  }

  Future<List<Map<String, dynamic>>> getTestimonialsByStudent(int studentId) async {
    final db = await instance.database;
    return await db.query(
      'testimonials',
      where: 'student_id = ?',
      whereArgs: [studentId],
    );
  }

  Future<List<Map<String, dynamic>>> getAllTestimonials() async {
    final db = await instance.database;
    return await db.query('testimonials');
  }

  Future<int> updateTestimonial(Map<String, dynamic> testimonial) async {
    final db = await instance.database;
    return await db.update(
      'testimonials',
      testimonial,
      where: 'id = ?',
      whereArgs: [testimonial['id']],
    );
  }

  Future<int> deleteTestimonial(int id) async {
    final db = await instance.database;
    return await db.delete(
      'testimonials',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
} 