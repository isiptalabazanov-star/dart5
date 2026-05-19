import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

class BikeRentalDatabase {
  final Database _sqlite;

  BikeRentalDatabase(String filePath) : _sqlite = sqlite3.open(filePath) {
    _createTables();
  }

  BikeRentalDatabase.withSeed(String filePath) : _sqlite = sqlite3.open(filePath) {
    _createTables();
    _seedData();
  }

  factory BikeRentalDatabase.inApp() {
    final filePath = p.join(Directory.current.path, 'bike_rental.db');
    return BikeRentalDatabase.withSeed(filePath);
  }

  void _createTables() {
    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS bike_types (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type_name VARCHAR(100) NOT NULL,
        description TEXT
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS bicycles (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        bike_name VARCHAR(100) NOT NULL,
        type_id INTEGER NOT NULL,
        price_per_hour DECIMAL(10,2) NOT NULL,
        status VARCHAR(50) DEFAULT 'available',
        FOREIGN KEY (type_id) REFERENCES bike_types(id)
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        first_name VARCHAR(100) NOT NULL,
        last_name VARCHAR(100) NOT NULL,
        phone VARCHAR(20) UNIQUE NOT NULL,
        email VARCHAR(100) UNIQUE,
        registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS rentals (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL,
        rental_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        return_date TIMESTAMP,
        total_price DECIMAL(10,2) DEFAULT 0,
        status VARCHAR(50) DEFAULT 'active',
        FOREIGN KEY (user_id) REFERENCES users(id)
      );
    ''');

    _sqlite.execute('''
      CREATE TABLE IF NOT EXISTS rental_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        rental_id INTEGER NOT NULL,
        bicycle_id INTEGER NOT NULL,
        hours_count INTEGER NOT NULL,
        item_price DECIMAL(10,2) NOT NULL,
        FOREIGN KEY (rental_id) REFERENCES rentals(id),
        FOREIGN KEY (bicycle_id) REFERENCES bicycles(id)
      );
    ''');
  }

  void _seedData() {
    final count = _sqlite.select('SELECT COUNT(*) as count FROM bike_types');
    if ((count.first['count'] as int) > 0) return;

    _sqlite.execute('''
      INSERT INTO bike_types (type_name, description) VALUES 
      ('Горный', 'Для езды по пересеченной местности'),
      ('Шоссейный', 'Для быстрой езды по дорогам'),
      ('Городской', 'Для поездок по городу');
    ''');

    _sqlite.execute('''
      INSERT INTO bicycles (bike_name, type_id, price_per_hour, status) VALUES 
      ('Trek X100', 1, 15.00, 'available'),
      ('SpeedRoad 300', 2, 20.00, 'available'),
      ('CityBike Classic', 3, 10.00, 'available');
    ''');

    _sqlite.execute('''
      INSERT INTO users (first_name, last_name, phone, email) VALUES 
      ('Иван', 'Петров', '+79991112233', 'ivan@mail.com'),
      ('Анна', 'Смирнова', '+79994445566', 'anna@mail.com');
    ''');
  }

  Database get sqlite => _sqlite;

  void close() {
    _sqlite.dispose();
  }
}
