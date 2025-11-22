import 'package:flutter/foundation.dart';
import '../db/database.dart';
import '../models/user.dart';

class AuthService {
  static Future<int> register(User user) async {
    try {
      final db = await AppDatabase.database;
      debugPrint('📝 Tentative inscription pour: ${user.email}');
      
      final result = await db.insert('users', user.toMap());
      
      debugPrint('✅ Inscription réussie, ID: $result');
      return result;
    } catch (e) {
      debugPrint('❌ Erreur inscription: $e');
      rethrow;
    }
  }

  static Future<User?> login(String email, String password) async {
    try {
      final db = await AppDatabase.database;
      debugPrint('🔐 Tentative connexion pour: $email');
      
      final res = await db.query(
        'users',
        where: 'email = ? AND password = ?',
        whereArgs: [email, password],
      );

      if (res.isNotEmpty) {
        debugPrint('✅ Connexion réussie pour: $email');
        return User.fromMap(res.first);
      } else {
        debugPrint('❌ Échec connexion pour: $email');
        return null;
      }
    } catch (e) {
      debugPrint('❌ Erreur connexion: $e');
      rethrow;
    }
  }

  static Future<bool> emailExists(String email) async {
    try {
      final db = await AppDatabase.database;
      final res = await db.query(
        'users',
        where: 'email = ?',
        whereArgs: [email],
      );
      
      final exists = res.isNotEmpty;
      debugPrint('📧 Email $email: ${exists ? "existe" : "nouveau"}');
      return exists;
    } catch (e) {
      debugPrint('❌ Erreur vérification email: $e');
      rethrow;
    }
  }
}