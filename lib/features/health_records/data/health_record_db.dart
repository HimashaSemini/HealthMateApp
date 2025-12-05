import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'health_record_model.dart';

class HealthRecordDB {
  static final HealthRecordDB instance = HealthRecordDB._init();
  static Database? _database;

  HealthRecordDB._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('health_records.db');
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

  // Create table and insert dummy records
  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';

    // Create table
    await db.execute('''
      CREATE TABLE health_records (
        id $idType,
        date $textType,
        steps $intType,
        calories $intType,
        water $intType
      )
    ''');

    // Insert dummy records for initial testing
    await db.insert('health_records', {
      'date': DateTime.now().toString(),
      'steps': 5000,
      'calories': 200,
      'water': 1500,
    });

    await db.insert('health_records', {
      'date': DateTime.now().subtract(const Duration(days: 1)).toString(),
      'steps': 7000,
      'calories': 250,
      'water': 1800,
    });

    await db.insert('health_records', {
      'date': DateTime.now().subtract(const Duration(days: 2)).toString(),
      'steps': 6000,
      'calories': 220,
      'water': 1600,
    });
  }

  // Insert a record
  Future<HealthRecord> insertRecord(HealthRecord record) async {
    final db = await instance.database;
    final id = await db.insert('health_records', record.toMap());
    return record.copyWith(id: id);
  }

  // Get all records (ordered by date descending)
  Future<List<HealthRecord>> getRecords() async {
    final db = await instance.database;
    final result = await db.query('health_records', orderBy: 'date DESC');
    return result.map((json) => HealthRecord.fromMap(json)).toList();
  }

  // Update a record
  Future<int> updateRecord(HealthRecord record) async {
    final db = await instance.database;
    return db.update(
      'health_records',
      record.toMap(),
      where: 'id = ?',
      whereArgs: [record.id],
    );
  }

  // Delete a record by id
  Future<int> deleteRecord(int id) async {
    final db = await instance.database;
    return await db.delete('health_records', where: 'id = ?', whereArgs: [id]);
  }

  //Fetch records for a specific date range
  Future<List<HealthRecord>> getRecordsBetween(DateTime start, DateTime end) async {
    final db = await instance.database;
    final result = await db.query(
      'health_records',
      where: 'date BETWEEN ? AND ?',
      whereArgs: [start.toIso8601String(), end.toIso8601String()],
      orderBy: 'date DESC',
    );
    return result.map((json) => HealthRecord.fromMap(json)).toList();
  }

  //Fetch only today’s records
  Future<List<HealthRecord>> getTodayRecords() async {
  final today = DateTime.now().toIso8601String().split('T')[0];
  final db = await instance.database;
  final result = await db.query(
    'health_records',
    where: 'date LIKE ?',
    whereArgs: ['$today%'],
  );
  return result.map((json) => HealthRecord.fromMap(json)).toList();
}


  // Close the database
  Future close() async {
    final db = await instance.database;
    db.close();
  }
}

