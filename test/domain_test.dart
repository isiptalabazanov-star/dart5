import 'package:test/test.dart';
import 'package:bike_rental/src/domain/models/bike_type.dart';
import 'package:bike_rental/src/domain/models/bicycle.dart';
import 'package:bike_rental/src/domain/models/user.dart';
import 'package:bike_rental/src/domain/models/rental.dart';
import 'package:bike_rental/src/domain/models/rental_item.dart';

void main() {
  group('BikeType model', () {
    test('toMap converts BikeType to Map', () {
      final bikeType = BikeType(id: 1, typeName: 'Горный', description: 'Для гор');
      final map = bikeType.toMap();
      expect(map['id'], equals(1));
      expect(map['type_name'], equals('Горный'));
      expect(map['description'], equals('Для гор'));
    });

    test('fromMap creates BikeType from Map', () {
      final map = {'id': 1, 'type_name': 'Горный', 'description': 'Для гор'};
      final bikeType = BikeType.fromMap(map);
      expect(bikeType.id, equals(1));
      expect(bikeType.typeName, equals('Горный'));
      expect(bikeType.description, equals('Для гор'));
    });
  });

  group('Bicycle model', () {
    test('toMap converts Bicycle to Map', () {
      final bicycle = Bicycle(
        id: 1,
        bikeName: 'Trek X100',
        typeId: 1,
        pricePerHour: 15.0,
        status: 'available',
      );
      final map = bicycle.toMap();
      expect(map['bike_name'], equals('Trek X100'));
      expect(map['price_per_hour'], equals(15.0));
      expect(map['status'], equals('available'));
    });

    test('fromMap creates Bicycle from Map', () {
      final map = {
        'id': 1,
        'bike_name': 'Trek X100',
        'type_id': 1,
        'price_per_hour': 15.0,
        'status': 'available',
      };
      final bicycle = Bicycle.fromMap(map);
      expect(bicycle.bikeName, equals('Trek X100'));
      expect(bicycle.pricePerHour, equals(15.0));
    });
  });

  group('User model', () {
    test('toMap converts User to Map', () {
      final user = User(
        id: 1,
        firstName: 'Иван',
        lastName: 'Петров',
        phone: '+79991112233',
        email: 'ivan@mail.com',
      );
      final map = user.toMap();
      expect(map['first_name'], equals('Иван'));
      expect(map['phone'], equals('+79991112233'));
      expect(map['email'], equals('ivan@mail.com'));
    });

    test('fromMap creates User from Map', () {
      final map = {
        'id': 1,
        'first_name': 'Иван',
        'last_name': 'Петров',
        'phone': '+79991112233',
        'email': 'ivan@mail.com',
        'registration_date': '2026-05-07T12:00:00.000',
      };
      final user = User.fromMap(map);
      expect(user.firstName, equals('Иван'));
      expect(user.email, equals('ivan@mail.com'));
    });
  });

  group('Rental model', () {
    test('toMap converts Rental to Map', () {
      final rental = Rental(
        id: 1,
        userId: 1,
        totalPrice: 30.0,
        status: 'active',
      );
      final map = rental.toMap();
      expect(map['user_id'], equals(1));
      expect(map['total_price'], equals(30.0));
      expect(map['status'], equals('active'));
    });

    test('fromMap creates Rental from Map with null return_date', () {
      final map = {
        'id': 1,
        'user_id': 1,
        'rental_date': '2026-05-07T12:00:00.000',
        'return_date': null,
        'total_price': 30.0,
        'status': 'active',
      };
      final rental = Rental.fromMap(map);
      expect(rental.userId, equals(1));
      expect(rental.returnDate, isNull);
    });
  });

  group('RentalItem model', () {
    test('toMap converts RentalItem to Map', () {
      final item = RentalItem(
        id: 1,
        rentalId: 1,
        bicycleId: 1,
        hoursCount: 2,
        itemPrice: 30.0,
      );
      final map = item.toMap();
      expect(map['hours_count'], equals(2));
      expect(map['item_price'], equals(30.0));
    });

    test('fromMap creates RentalItem from Map', () {
      final map = {
        'id': 1,
        'rental_id': 1,
        'bicycle_id': 1,
        'hours_count': 2,
        'item_price': 30.0,
      };
      final item = RentalItem.fromMap(map);
      expect(item.hoursCount, equals(2));
      expect(item.itemPrice, equals(30.0));
    });
  });
}
