import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

/// Handles SQLite database initialization and lifecycle
/// Provides database instance for query operations
class DictionaryDatabase {
  static final DictionaryDatabase instance = DictionaryDatabase._init();
  Database? _db;

  DictionaryDatabase._init();

  /// Returns the database instance
  /// Initializes database if not already initialized
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  /// Initializes the database
  /// Copies dictionary.db from assets to app documents directory if needed
  Future<Database> _initDatabase() async {
    // 1. Get database file path
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, 'dictionary.db');

    // 2. Copy from assets if database doesn't exist
    if (!await File(dbPath).exists()) {
      ByteData data = await rootBundle.load('assets/dictionary.db');
      await File(dbPath).writeAsBytes(data.buffer.asUint8List());
    }

    // 3. Open and return database
    return await openDatabase(dbPath, readOnly: true);
  }



  /// Closes the database connection
  Future<void> close() async {
    final db = _db;
    if (db != null) {
      await db.close();
      _db = null;
    }
  }
}
