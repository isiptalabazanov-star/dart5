import '../database.dart';
import '../../domain/models/bike_type.dart';

class BikeTypeRepository {
  final BikeRentalDatabase _db;

  BikeTypeRepository(this._db);

  int create(BikeType bikeType) {
    _db.sqlite.execute(
      'INSERT INTO bike_types (type_name, description) VALUES (?, ?)',
      [bikeType.typeName, bikeType.description],
    );
    return _db.sqlite.select('SELECT last_insert_rowid()').first.values.first as int;
  }

  List<BikeType> readAll() {
    final rows = _db.sqlite.select('SELECT * FROM bike_types');
    return rows.map((row) => BikeType.fromMap(row)).toList();
  }

  BikeType? readById(int id) {
    final rows = _db.sqlite.select(
      'SELECT * FROM bike_types WHERE id = ?',
      [id],
    );
    return rows.isNotEmpty ? BikeType.fromMap(rows.first) : null;
  }

  void update(BikeType bikeType) {
    _db.sqlite.execute(
      'UPDATE bike_types SET type_name = ?, description = ? WHERE id = ?',
      [bikeType.typeName, bikeType.description, bikeType.id],
    );
  }

  void delete(int id) {
    _db.sqlite.execute('DELETE FROM bike_types WHERE id = ?', [id]);
  }
}
