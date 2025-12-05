import 'package:flutter/material.dart';
import '../data/health_record_model.dart';
import '../data/health_record_db.dart';

class HealthRecordProvider extends ChangeNotifier {
  List<HealthRecord> records = [];
  bool isLoading = false;

  // Load records from database
  Future<void> loadRecords() async {
    isLoading = true;
    notifyListeners();

    records = await HealthRecordDB.instance.getRecords();

    isLoading = false;
    notifyListeners();
  }

  // Add a new record (DB + in-memory list)
  Future<void> addRecord(HealthRecord record) async {
    await HealthRecordDB.instance.insertRecord(record);
    await loadRecords();
  }

  // Update a record
  Future<void> updateRecord(HealthRecord record) async {
    if (record.id != null) {
      await HealthRecordDB.instance.updateRecord(record);
      await loadRecords();
    }
  }

  // Delete a record 
  Future<void> deleteRecord(int id) async {
    await HealthRecordDB.instance.deleteRecord(id);
    await loadRecords();
  }

  // Search by exact date or partial (yyyy-mm-dd)
  List<HealthRecord> searchByDate(String date) {
    return records.where((r) => r.date.startsWith(date)).toList();
  }

  // Filter records between two dates
  Future<List<HealthRecord>> getRecordsBetween(DateTime start, DateTime end) async {
    return await HealthRecordDB.instance.getRecordsBetween(start, end);
  }

  bool _isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
  
  // Summary getters for today
  int get todaySteps {
    final today = DateTime.now();
    return records
        .where((r) => _isSameDate(DateTime.parse(r.date), today))
        .fold(0, (sum, r) => sum + r.steps);
  }

  int get todayCalories {
    final today = DateTime.now();
    return records
        .where((r) => _isSameDate(DateTime.parse(r.date), today))
        .fold(0, (sum, r) => sum + r.calories);
  }

  int get todayWater {
    final today = DateTime.now();
    return records
        .where((r) => _isSameDate(DateTime.parse(r.date), today))
        .fold(0, (sum, r) => sum + r.water);
  }
}

