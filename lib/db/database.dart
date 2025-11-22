import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// Import conditionnel pour le web
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

class AppDatabase {
  static Database? _database;
  static bool _initialized = false;

  /// Initialise la factory de base de données selon la plateforme
  static Future<void> initDatabase() async {
    if (_initialized) return;
    
    if (kIsWeb) {
      // Pour le web, utiliser sqflite_common_ffi_web
      databaseFactory = databaseFactoryFfiWeb;
    }
    // Pour mobile/desktop, sqflite utilise sa factory par défaut
    
    _initialized = true;
  }

  static Future<Database> get database async {
    if (!_initialized) {
      await initDatabase();
    }
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    String path;
    
    if (kIsWeb) {
      // Pour le web, utiliser un nom simple
      path = 'contacts.db';
    } else {
      // Pour mobile/desktop, utiliser le chemin complet
      path = join(await getDatabasesPath(), 'contacts.db');
    }
    
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            email TEXT UNIQUE NOT NULL,
            password TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE contacts(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            phone TEXT NOT NULL,
            email TEXT,
            note TEXT,
            photo TEXT
          )
        ''');
      },
    );
  }
  
  static Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }
  
  static Future<void> resetDatabase() async {
    await close();
    
    String path;
    if (kIsWeb) {
      path = 'contacts.db';
    } else {
      path = join(await getDatabasesPath(), 'contacts.db');
    }
    
    await deleteDatabase(path);
    _database = await _initDatabase();
  }
}