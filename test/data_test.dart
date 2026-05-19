import 'dart:io';

import 'package:test/test.dart';
import 'package:path/path.dart' as p;
import 'package:bike_rental/src/data/database.dart';
import 'package:bike_rental/src/data/repositories/bike_type_repository.dart';
import 'package:bike_rental/src/data/repositories/bicycle_repository.dart';
import 'package:bike_rental/src/data/repositories/user_repository.dart';
import 'package:bike_rental/src/data/repositories/rental_repository.dart';
import 'package:bike_rental/src/domain/models/bike_type.dart';
import 'package:bike_rental/src/domain/models/bicycle.dart';
import 'package:bike_rental/src/domain/models/user.dart';
import 'package:bike_rental/src/domain/models/rental.dart';

void main() {
  late BikeRentalDatabase db;
  late String testDbPath;

  setUp(() {
    testDbPath = p.join(Directory.current.path, 'test_rental.db');
    final file = File(testDbPath);
    if (file.existsSync()) {
      file.deleteSync();
    }
    db = BikeRentalDatabase(testDbPath);
  });

  tearDown(() {
    db.close();
    final file = File(testDbPath);
    if (file.existsSync()) {
      file.deleteSync();
    }
  });

  group('BikeTypeRepository CRUD', () {
    late BikeTypeRepository repo;

    setUp(() {
      repo = BikeTypeRepository(db);
    });

    test('create adds bike type and returns id', () {
      final id = repo.create(BikeType(id: 0, typeName: 'Тестовый', description: 'Тест'));
      expect(id, isPositive);
    });

    test('readAll returns all bike types', () {
      repo.create(BikeType(id: 0, typeName: 'Тип 1', description: 'Описание 1'));
      repo.create(BikeType(id: 0, typeName: 'Тип 2', description: 'Описание 2'));
      final list = repo.readAll();
      expect(list.length, equals(2));
    });

    test('readById returns correct bike type', () {
      final id = repo.create(BikeType(id: 0, typeName: 'Тип', description: 'Описание'));
      final found = repo.readById(id);
      expect(found, isNotNull);
      expect(found!.typeName, equals('Тип'));
    });

    test('readById returns null for non-existent id', () {
      final found = repo.readById(9999);
      expect(found, isNull);
    });

    test('update modifies bike type', () {
      final id = repo.create(BikeType(id: 0, typeName: 'Старое', description: 'Старое описание'));
      repo.update(BikeType(id: id, typeName: 'Новое', description: 'Новое описание'));
      final updated = repo.readById(id);
      expect(updated!.typeName, equals('Новое'));
    });

    test('delete removes bike type', () {
      final id = repo.create(BikeType(id: 0, typeName: 'Удаляемый', description: 'Тест'));
      repo.delete(id);
      final found = repo.readById(id);
      expect(found, isNull);
    });
  });

  group('BicycleRepository CRUD', () {
    late BicycleRepository repo;
    late BikeTypeRepository typeRepo;

    setUp(() {
      typeRepo = BikeTypeRepository(db);
      repo = BicycleRepository(db);
    });

    test('create adds bicycle and returns id', () {
      final typeId = typeRepo.create(BikeType(id: 0, typeName: 'Горный', description: 'Тест'));
      final id = repo.create(Bicycle(
        id: 0,
        bikeName: 'Trek',
        typeId: typeId,
        pricePerHour: 15.0,
      ));
      expect(id, isPositive);
    });

    test('readAvailable returns only available bicycles', () {
      final typeId = typeRepo.create(BikeType(id: 0, typeName: 'Горный', description: 'Тест'));
      repo.create(Bicycle(id: 0, bikeName: 'Bike1', typeId: typeId, pricePerHour: 10.0, status: 'available'));
      repo.create(Bicycle(id: 0, bikeName: 'Bike2', typeId: typeId, pricePerHour: 10.0, status: 'rented'));
      
      final available = repo.readAvailable();
      expect(available.length, equals(1));
      expect(available.first.bikeName, equals('Bike1'));
    });

    test('updateStatus changes bicycle status', () {
      final typeId = typeRepo.create(BikeType(id: 0, typeName: 'Горный', description: 'Тест'));
      final id = repo.create(Bicycle(id: 0, bikeName: 'Bike', typeId: typeId, pricePerHour: 10.0, status: 'available'));
      
      repo.updateStatus(id, 'rented');
      final updated = repo.readById(id);
      expect(updated!.status, equals('rented'));
    });
  });

  group('UserRepository CRUD', () {
    late UserRepository repo;

    setUp(() {
      repo = UserRepository(db);
    });

    test('create adds user and returns id', () {
      final id = repo.create(User(
        id: 0,
        firstName: 'Иван',
        lastName: 'Петров',
        phone: '+79991112233',
      ));
      expect(id, isPositive);
    });

    test('readByPhone finds user by phone', () {
      repo.create(User(id: 0, firstName: 'Иван', lastName: 'Петров', phone: '+79991112233'));
      final found = repo.readByPhone('+79991112233');
      expect(found, isNotNull);
      expect(found!.firstName, equals('Иван'));
    });

    test('readByPhone returns null for unknown phone', () {
      final found = repo.readByPhone('+70000000000');
      expect(found, isNull);
    });
  });

  group('RentalRepository CRUD', () {
    late RentalRepository repo;
    late UserRepository userRepo;

    setUp(() {
      userRepo = UserRepository(db);
      repo = RentalRepository(db);
    });

    test('create adds rental and returns id', () {
      final userId = userRepo.create(User(id: 0, firstName: 'Иван', lastName: 'Петров', phone: '+79991112233'));
      final id = repo.create(Rental(id: 0, userId: userId, totalPrice: 30.0));
      expect(id, isPositive);
    });

    test('readActive returns only active rentals', () {
      final userId = userRepo.create(User(id: 0, firstName: 'Иван', lastName: 'Петров', phone: '+79991112233'));
      repo.create(Rental(id: 0, userId: userId, status: 'active'));
      repo.create(Rental(id: 0, userId: userId, status: 'completed'));
      
      final active = repo.readActive();
      expect(active.length, equals(1));
      expect(active.first.status, equals('active'));
    });

    test('complete updates rental status and return date', () {
      final userId = userRepo.create(User(id: 0, firstName: 'Иван', lastName: 'Петров', phone: '+79991112233'));
      final id = repo.create(Rental(id: 0, userId: userId, status: 'active'));
      
      final returnDate = DateTime(2026, 5, 10, 14, 0);
      repo.complete(id, returnDate, 50.0);
      
      final completed = repo.readById(id);
      expect(completed!.status, equals('completed'));
      expect(completed.returnDate, isNotNull);
      expect(completed.totalPrice, equals(50.0));
    });
  });

  group('Database seed data', () {
    late BikeRentalDatabase seededDb;
    late String seededDbPath;

    setUp(() {
      seededDbPath = p.join(Directory.current.path, 'test_seed.db');
      final file = File(seededDbPath);
      if (file.existsSync()) {
        file.deleteSync();
      }
      seededDb = BikeRentalDatabase.withSeed(seededDbPath);
    });

    tearDown(() {
      seededDb.close();
      final file = File(seededDbPath);
      if (file.existsSync()) {
        file.deleteSync();
      }
    });

    test('seed data creates default bike types', () {
      final repo = BikeTypeRepository(seededDb);
      final types = repo.readAll();
      expect(types.length, equals(3));
    });

    test('seed data creates default bicycles', () {
      final repo = BicycleRepository(seededDb);
      final bikes = repo.readAll();
      expect(bikes.length, equals(3));
    });

    test('seed data creates default users', () {
      final repo = UserRepository(seededDb);
      final users = repo.readAll();
      expect(users.length, equals(2));
    });
  });
}
