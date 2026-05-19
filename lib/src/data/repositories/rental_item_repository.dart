import '../database.dart';
import '../../domain/models/rental_item.dart';

class RentalItemRepository {
  final BikeRentalDatabase _db;

  RentalItemRepository(this._db);

  int create(RentalItem item) {
    _db.sqlite.execute(
      'INSERT INTO rental_items (rental_id, bicycle_id, hours_count, item_price) VALUES (?, ?, ?, ?)',
      [item.rentalId, item.bicycleId, item.hoursCount, item.itemPrice],
    );
    return _db.sqlite.select('SELECT last_insert_rowid()').first.values.first as int;
  }

  List<RentalItem> readAll() {
    final rows = _db.sqlite.select('SELECT * FROM rental_items');
    return rows.map((row) => RentalItem.fromMap(row)).toList();
  }

  RentalItem? readById(int id) {
    final rows = _db.sqlite.select(
      'SELECT * FROM rental_items WHERE id = ?',
      [id],
    );
    return rows.isNotEmpty ? RentalItem.fromMap(rows.first) : null;
  }

  List<RentalItem> readByRentalId(int rentalId) {
    final rows = _db.sqlite.select(
      'SELECT * FROM rental_items WHERE rental_id = ?',
      [rentalId],
    );
    return rows.map((row) => RentalItem.fromMap(row)).toList();
  }

  void update(RentalItem item) {
    _db.sqlite.execute(
      'UPDATE rental_items SET rental_id = ?, bicycle_id = ?, hours_count = ?, item_price = ? WHERE id = ?',
      [item.rentalId, item.bicycleId, item.hoursCount, item.itemPrice, item.id],
    );
  }

  void delete(int id) {
    _db.sqlite.execute('DELETE FROM rental_items WHERE id = ?', [id]);
  }

  void deleteByRentalId(int rentalId) {
    _db.sqlite.execute('DELETE FROM rental_items WHERE rental_id = ?', [rentalId]);
  }
}
