import '../database.dart';
import '../../domain/models/user.dart';

class UserRepository {
  final BikeRentalDatabase _db;

  UserRepository(this._db);

  int create(User user) {
    _db.sqlite.execute(
      'INSERT INTO users (first_name, last_name, phone, email) VALUES (?, ?, ?, ?)',
      [user.firstName, user.lastName, user.phone, user.email],
    );
    return _db.sqlite.select('SELECT last_insert_rowid()').first.values.first as int;
  }

  List<User> readAll() {
    final rows = _db.sqlite.select('SELECT * FROM users');
    return rows.map((row) => User.fromMap(row)).toList();
  }

  User? readById(int id) {
    final rows = _db.sqlite.select(
      'SELECT * FROM users WHERE id = ?',
      [id],
    );
    return rows.isNotEmpty ? User.fromMap(rows.first) : null;
  }

  User? readByPhone(String phone) {
    final rows = _db.sqlite.select(
      'SELECT * FROM users WHERE phone = ?',
      [phone],
    );
    return rows.isNotEmpty ? User.fromMap(rows.first) : null;
  }

  void update(User user) {
    _db.sqlite.execute(
      'UPDATE users SET first_name = ?, last_name = ?, phone = ?, email = ? WHERE id = ?',
      [user.firstName, user.lastName, user.phone, user.email, user.id],
    );
  }

  void delete(int id) {
    _db.sqlite.execute('DELETE FROM users WHERE id = ?', [id]);
  }
}
