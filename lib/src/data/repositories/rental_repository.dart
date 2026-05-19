import '../database.dart';
import '../../domain/models/rental.dart';

class RentalRepository {
  final BikeRentalDatabase _db;

  RentalRepository(this._db);

  int create(Rental rental) {
    _db.sqlite.execute(
      'INSERT INTO rentals (user_id, rental_date, return_date, total_price, status) VALUES (?, ?, ?, ?, ?)',
      [
        rental.userId,
        rental.rentalDate.toIso8601String(),
        rental.returnDate?.toIso8601String(),
        rental.totalPrice,
        rental.status,
      ],
    );
    return _db.sqlite.select('SELECT last_insert_rowid()').first.values.first as int;
  }

  List<Rental> readAll() {
    final rows = _db.sqlite.select('SELECT * FROM rentals ORDER BY rental_date DESC');
    return rows.map((row) => Rental.fromMap(row)).toList();
  }

  Rental? readById(int id) {
    final rows = _db.sqlite.select(
      'SELECT * FROM rentals WHERE id = ?',
      [id],
    );
    return rows.isNotEmpty ? Rental.fromMap(rows.first) : null;
  }

  List<Rental> readActive() {
    final rows = _db.sqlite.select(
      "SELECT * FROM rentals WHERE status = 'active'",
    );
    return rows.map((row) => Rental.fromMap(row)).toList();
  }

  List<Rental> readByUserId(int userId) {
    final rows = _db.sqlite.select(
      'SELECT * FROM rentals WHERE user_id = ? ORDER BY rental_date DESC',
      [userId],
    );
    return rows.map((row) => Rental.fromMap(row)).toList();
  }

  void update(Rental rental) {
    _db.sqlite.execute(
      'UPDATE rentals SET user_id = ?, rental_date = ?, return_date = ?, total_price = ?, status = ? WHERE id = ?',
      [
        rental.userId,
        rental.rentalDate.toIso8601String(),
        rental.returnDate?.toIso8601String(),
        rental.totalPrice,
        rental.status,
        rental.id,
      ],
    );
  }

  void complete(int id, DateTime returnDate, double totalPrice) {
    _db.sqlite.execute(
      'UPDATE rentals SET return_date = ?, total_price = ?, status = ? WHERE id = ?',
      [returnDate.toIso8601String(), totalPrice, 'completed', id],
    );
  }

  void delete(int id) {
    _db.sqlite.execute('DELETE FROM rentals WHERE id = ?', [id]);
  }
}
