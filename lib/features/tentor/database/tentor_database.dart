import 'package:path/path.dart';
import 'package:sqflite_common/sqflite.dart';

class TentorDatabase {
  TentorDatabase._privateConstructor();

  static final TentorDatabase instance = TentorDatabase._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'tentor_app.db');

    return openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE tugas(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              title TEXT NOT NULL,
              deadline TEXT,
              matakuliah TEXT NOT NULL,
              status TEXT NOT NULL
            )
          ''');
          await db.execute('''
            CREATE TABLE absensi(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              date TEXT NOT NULL,
              status TEXT NOT NULL,
              siswa_id INTEGER
            )
          ''');
        }
      },
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE matakuliah(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        code TEXT NOT NULL,
        students INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE modul(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        matakuliah TEXT NOT NULL,
        lessons INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE jadwal(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        hari TEXT NOT NULL,
        jam TEXT NOT NULL,
        matakuliah TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE siswa(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        nim TEXT NOT NULL,
        status TEXT NOT NULL,
        matakuliah TEXT NOT NULL
      )
    ''');
    
    await db.execute('''
      CREATE TABLE tugas(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        deadline TEXT,
        matakuliah TEXT NOT NULL,
        status TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE absensi(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT NOT NULL,
        status TEXT NOT NULL,
        siswa_id INTEGER
      )
    ''');
  }

  // Matakuliah CRUD
  Future<List<Map<String, dynamic>>> getMatakuliah() async {
    final db = await database;
    return db.query('matakuliah', orderBy: 'name ASC');
  }

  Future<int> insertMatakuliah(Map<String, dynamic> matakuliah) async {
    final db = await database;
    return db.insert('matakuliah', matakuliah);
  }

  Future<int> updateMatakuliah(Map<String, dynamic> matakuliah) async {
    final db = await database;
    return db.update(
      'matakuliah',
      matakuliah,
      where: 'id = ?',
      whereArgs: [matakuliah['id']],
    );
  }

  Future<int> deleteMatakuliah(int id) async {
    final db = await database;
    return db.delete('matakuliah', where: 'id = ?', whereArgs: [id]);
  }

  // Modul CRUD
  Future<List<Map<String, dynamic>>> getModul() async {
    final db = await database;
    return db.query('modul', orderBy: 'title ASC');
  }

  Future<int> insertModul(Map<String, dynamic> modul) async {
    final db = await database;
    return db.insert('modul', modul);
  }

  Future<int> updateModul(Map<String, dynamic> modul) async {
    final db = await database;
    return db.update('modul', modul, where: 'id = ?', whereArgs: [modul['id']]);
  }

  Future<int> deleteModul(int id) async {
    final db = await database;
    return db.delete('modul', where: 'id = ?', whereArgs: [id]);
  }

  // Jadwal CRUD
  Future<List<Map<String, dynamic>>> getJadwal() async {
    final db = await database;
    return db.query('jadwal', orderBy: 'hari ASC');
  }

  Future<int> insertJadwal(Map<String, dynamic> jadwal) async {
    final db = await database;
    return db.insert('jadwal', jadwal);
  }

  Future<int> updateJadwal(Map<String, dynamic> jadwal) async {
    final db = await database;
    return db.update('jadwal', jadwal, where: 'id = ?', whereArgs: [jadwal['id']]);
  }

  Future<int> deleteJadwal(int id) async {
    final db = await database;
    return db.delete('jadwal', where: 'id = ?', whereArgs: [id]);
  }

  // Siswa CRUD
  Future<List<Map<String, dynamic>>> getSiswa() async {
    final db = await database;
    return db.query('siswa', orderBy: 'name ASC');
  }

  Future<int> insertSiswa(Map<String, dynamic> siswa) async {
    final db = await database;
    return db.insert('siswa', siswa);
  }

  Future<int> updateSiswa(Map<String, dynamic> siswa) async {
    final db = await database;
    return db.update('siswa', siswa, where: 'id = ?', whereArgs: [siswa['id']]);
  }

  Future<int> deleteSiswa(int id) async {
    final db = await database;
    return db.delete('siswa', where: 'id = ?', whereArgs: [id]);
  }

  // Tugas CRUD
  Future<List<Map<String, dynamic>>> getTugas() async {
    final db = await database;
    return db.query('tugas', orderBy: 'deadline ASC');
  }

  Future<int> insertTugas(Map<String, dynamic> tugas) async {
    final db = await database;
    return db.insert('tugas', tugas);
  }

  Future<int> updateTugas(Map<String, dynamic> tugas) async {
    final db = await database;
    return db.update('tugas', tugas, where: 'id = ?', whereArgs: [tugas['id']]);
  }

  Future<int> deleteTugas(int id) async {
    final db = await database;
    return db.delete('tugas', where: 'id = ?', whereArgs: [id]);
  }

  // Absensi CRUD
  Future<List<Map<String, dynamic>>> getAbsensi() async {
    final db = await database;
    return db.query('absensi', orderBy: 'date DESC');
  }

  Future<int> insertAbsensi(Map<String, dynamic> absensi) async {
    final db = await database;
    return db.insert('absensi', absensi);
  }

  Future<int> updateAbsensi(Map<String, dynamic> absensi) async {
    final db = await database;
    return db.update('absensi', absensi, where: 'id = ?', whereArgs: [absensi['id']]);
  }

  Future<int> deleteAbsensi(int id) async {
    final db = await database;
    return db.delete('absensi', where: 'id = ?', whereArgs: [id]);
  }
}
