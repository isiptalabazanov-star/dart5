import '../database.dart';
import '../../domain/models/bicycle.dart';

class BicycleRepository {
  final BikeRentalDatabase _db;

  BicycleRepository(this._db);

  int create(Bicycle bicycle) {
    _db.sqlite.execute(
      'INSERT INTO bicycles (bike_name, type_id, price_per_hour, status) VALUES (?, ?, ?, ?)',
      [bicycle.bikeName, bicycle.typeId, bicycle.pricePerHour, bicycle.status],
    );
    return _db.sqlite.select('SELECT last_insert_rowid()').first.values.first as int;
  }

  List<Bicycle> readAll() {
    final rows = _db.sqlite.select('SELECT * FROM bicycles');
    return rows.map((row) => Bicycle.fromMap(row)).toList();
  }

  List<Bicycle> readAvailable() {
    final rows = _db.sqlite.select(
      "SELECT * FROM bicycles WHERE status = 'available'",
    );
    return rows.map((row) => Bicycle.fromMap(row)).toList();
  }

  Bicycle? readById(int id) {
    final rows = _db.sqlite.select(
      'SELECT * FROM bicycles WHERE id = ?',
      [id],
    );
    return rows.isNotEmpty ? Bicycle.fromMap(rows.first) : null;
  }

  void update(Bicycle bicycle) {
    _db.sqlite.execute(
      'UPDATE bicycles SET bike_name = ?, type_id = ?, price_per_hour = ?, status = ? WHERE id = ?',
      [bicycle.bikeName, bicycle.typeId, bicycle.pricePerHour, bicycle.status, bicycle.id],
    );
  }

  void updateStatus(int id, String status) {
    _db.sqlite.execute(
      'UPDATE bicycles SET status = ? WHERE id = ?',
      [status, id],
    );
  }

  void delete(int id) {
    _db.sqlite.execute('DELETE FROM bicycles WHERE id = ?', [id]);
  }
}

  /// Получить все велосипеды
  List<Bicycle> readAll() {
    final rows = _db.sqlite.select('SELECT * FROM bicycles');
    return rows.map((row) => Bicycle.fromMap(row)).toList();
  }

  /// Получить доступные велосипеды
  List<Bicycle> readAvailable() {
    final rows = _db.sqlite.select(
      "SELECT * FROM bicycles WHERE status = 'available'",
    );
    return rows.map((row) => Bicycle.fromMap(row)).toList();
  }

  /// Получить велосипед по ID
  Bicycle? readById(int id) {
    final rows = _db.sqlite.select(
      'SELECT * FROM bicycles WHERE id = ?',
      [id],
    );
    return rows.isNotEmpty ? Bicycle.fromMap(rows.first) : null;
  }

  /// Обновить велосипед
  void update(Bicycle bicycle) {
    _db.sqlite.execute(
      'UPDATE bicycles SET bike_name = ?, type_id = ?, price_per_hour = ?, status = ? WHERE id = ?',
      [
        bicycle.bikeName,
        bicycle.typeId,
        bicycle.pricePerHour,
        bicycle.status,
        bicycle.id,
      ],
    );
  }

  /// Обновить статус велосипеда
  void updateStatus(int id, String status) {
    _db.sqlite.execute(
      'UPDATE bicycles SET status = ? WHERE id = ?',
      [status, id],
    );
  }

  /// Удалить велосипед
  void delete(int id) {
    _db.sqlite.execute('DELETE FROM bicycles WHERE id = ?', [id]);
  }
}
