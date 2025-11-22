import '../db/database.dart';
import '../models/contact.dart';

class ContactService {
  static Future<List<Contact>> getContacts() async {
    final db = await AppDatabase.database;
    final res = await db.query('contacts', orderBy: 'isFavorite DESC, name ASC');
    return res.map((map) => Contact.fromMap(map)).toList();
  }

  static Future<int> addContact(Contact contact) async {
    final db = await AppDatabase.database;
    return db.insert('contacts', contact.toMap());
  }

  static Future<int> updateContact(Contact contact) async {
    final db = await AppDatabase.database;
    return db.update(
      'contacts',
      contact.toMap(),
      where: 'id = ?',
      whereArgs: [contact.id],
    );
  }

  static Future<int> deleteContact(int id) async {
    final db = await AppDatabase.database;
    return db.delete(
      'contacts',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<Contact?> getContactById(int id) async {
    final db = await AppDatabase.database;
    final res = await db.query(
      'contacts',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (res.isNotEmpty) {
      return Contact.fromMap(res.first);
    }
    return null;
  }

  static Future<List<Contact>> searchContacts(String query) async {
    final db = await AppDatabase.database;
    final res = await db.query(
      'contacts',
      where: 'name LIKE ? OR phone LIKE ? OR email LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
      orderBy: 'isFavorite DESC, name ASC',
    );
    return res.map((map) => Contact.fromMap(map)).toList();
  }

  static Future<void> updateContactFavorite(int id, bool newStatus) async {
    final db = await AppDatabase.database;
    await db.update(
      'contacts',
      {'isFavorite': newStatus ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  static Future<List<Contact>> getFavorites() async {
    final db = await AppDatabase.database;
    final res = await db.query(
      'contacts',
      where: 'isFavorite = 1',
      orderBy: 'name ASC',
    );
    return res.map((map) => Contact.fromMap(map)).toList();
  }
}
