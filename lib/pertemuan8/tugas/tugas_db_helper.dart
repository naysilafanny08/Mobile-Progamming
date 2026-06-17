import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// ============================================================
// DATABASE HELPER KHUSUS TUGAS - DATABASE AKADEMIK
// Mengelola tabel mahasiswa di database akademik
// Menggunakan Singleton Pattern
// ============================================================
class TugasDbHelper {
  static final TugasDbHelper _instance = TugasDbHelper._internal();
  static Database? _database;

  factory TugasDbHelper() => _instance;
  TugasDbHelper._internal();

  // Getter database - lazy initialization
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Inisialisasi database akademik
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'akademik.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDb,
    );
  }

  // Buat semua tabel saat database pertama kali dibuat
  Future<void> _createDb(Database db, int version) async {
    // Tabel MAHASISWA
    await db.execute('''
      CREATE TABLE mahasiswa(
        id          INTEGER PRIMARY KEY AUTOINCREMENT,
        nim         TEXT NOT NULL UNIQUE,
        nama        TEXT NOT NULL,
        jurusan     TEXT NOT NULL,
        semester    INTEGER NOT NULL,
        ipk         REAL NOT NULL,
        no_hp       TEXT,
        email       TEXT
      )
    ''');
  }

  // ============================================================
  // CRUD MAHASISWA
  // ============================================================

  // CREATE - Tambah mahasiswa baru
  // Mengembalikan ID baris yang baru diinsert
  Future<int> insertMahasiswa(Map<String, dynamic> data) async {
    Database db = await database;
    return await db.insert(
      'mahasiswa',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ - Ambil semua mahasiswa, diurutkan berdasarkan nama A-Z
  Future<List<Map<String, dynamic>>> getAllMahasiswa() async {
    Database db = await database;
    return await db.query('mahasiswa', orderBy: 'nama ASC');
  }

  // READ - Ambil mahasiswa berdasarkan ID
  Future<Map<String, dynamic>?> getMahasiswaById(int id) async {
    Database db = await database;
    List<Map<String, dynamic>> result = await db.query(
      'mahasiswa',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return result.isNotEmpty ? result.first : null;
  }

  // READ - Cari mahasiswa berdasarkan nama / NIM / jurusan
  Future<List<Map<String, dynamic>>> searchMahasiswa(String keyword) async {
    Database db = await database;
    return await db.query(
      'mahasiswa',
      where: 'nama LIKE ? OR nim LIKE ? OR jurusan LIKE ?',
      whereArgs: ['%$keyword%', '%$keyword%', '%$keyword%'],
      orderBy: 'nama ASC',
    );
  }

  // UPDATE - Perbarui data mahasiswa berdasarkan ID
  Future<int> updateMahasiswa(Map<String, dynamic> data) async {
    Database db = await database;
    return await db.update(
      'mahasiswa',
      data,
      where: 'id = ?',
      whereArgs: [data['id']],
    );
  }

  // DELETE - Hapus mahasiswa berdasarkan ID
  Future<int> deleteMahasiswa(int id) async {
    Database db = await database;
    return await db.delete(
      'mahasiswa',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // READ - Hitung total jumlah mahasiswa
  Future<int> countMahasiswa() async {
    Database db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) as total FROM mahasiswa');
    return Sqflite.firstIntValue(result) ?? 0;
  }
}