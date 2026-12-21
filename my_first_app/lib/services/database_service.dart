import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../models/user_model.dart';

/// Dịch vụ SQLite dùng mẫu Singleton: toàn ứng dụng chỉ có một kết nối.
class DatabaseService {
  DatabaseService._internal();

  static final DatabaseService _instance = DatabaseService._internal();

  factory DatabaseService() => _instance;

  Database? _db;

  /// Mở (hoặc tạo) users.db trong thư mục riêng của ứng dụng.
  /// [path] chỉ dùng cho test để trỏ tới CSDL khác.
  Future<Database> initDatabase({String? path}) async {
    final existing = _db;
    if (existing != null) return existing;
    final dbPath =
        path ??
        p.join((await getApplicationDocumentsDirectory()).path, 'users.db');
    return _db = await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) => db.execute(
        'CREATE TABLE Users('
        'id TEXT PRIMARY KEY, name TEXT, email TEXT, age INTEGER)',
      ),
    );
  }

  Future<void> close() async {
    await _db?.close();
    _db = null;
  }

  Future<void> insertUser(UserModel user) async {
    final db = await initDatabase();
    await db.insert('Users', user.toMap());
  }

  Future<List<UserModel>> getUsers() async {
    final db = await initDatabase();
    final rows = await db.query('Users', orderBy: 'name COLLATE NOCASE');
    return rows.map(UserModel.fromJson).toList();
  }

  Future<void> editUser(UserModel user) async {
    final db = await initDatabase();
    await db.update(
      'Users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<void> deleteUser(String id) async {
    final db = await initDatabase();
    await db.delete('Users', where: 'id = ?', whereArgs: [id]);
  }
}
