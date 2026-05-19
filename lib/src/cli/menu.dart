import 'dart:io';

import '../data/database.dart';
import '../data/repositories/bike_type_repository.dart';
import '../data/repositories/bicycle_repository.dart';
import '../data/repositories/user_repository.dart';
import '../data/repositories/rental_repository.dart';
import '../data/repositories/rental_item_repository.dart';
import '../domain/models/bike_type.dart';
import '../domain/models/bicycle.dart';
import '../domain/models/user.dart';
import '../domain/models/rental.dart';
import '../domain/models/rental_item.dart';
import 'input_helper.dart';

class Menu {
  final BikeRentalDatabase _db;
  late final BikeTypeRepository _bikeTypeRepo;
  late final BicycleRepository _bicycleRepo;
  late final UserRepository _userRepo;
  late final RentalRepository _rentalRepo;
  late final RentalItemRepository _rentalItemRepo;

  Menu(this._db) {
    _bikeTypeRepo = BikeTypeRepository(_db);
    _bicycleRepo = BicycleRepository(_db);
    _userRepo = UserRepository(_db);
    _rentalRepo = RentalRepository(_db);
    _rentalItemRepo = RentalItemRepository(_db);
  }

  void run() {
    while (true) {
      stdout.writeln('''
╔══════════════════════════════════════════╗
║      СИСТЕМА ПРОКАТА ВЕЛОСИПЕДОВ         ║
╠══════════════════════════════════════════╣
║  1  — Типы велосипедов                   ║
║  2  — Велосипеды                         ║
║  3  — Пользователи                       ║
║  4  — Аренды                             ║
║  5  — Показать всё из базы               ║
║  0  — Выход                              ║
╚══════════════════════════════════════════╝
Выберите пункт:''');

      final choice = stdin.readLineSync()?.trim() ?? '';
      stdout.writeln();

      switch (choice) {
        case '1':
          _bikeTypesSubmenu();
          break;
        case '2':
          _bicyclesSubmenu();
          break;
        case '3':
          _usersSubmenu();
          break;
        case '4':
          _rentalsSubmenu();
          break;
        case '5':
          _showAllFromDb();
          break;
        case '0':
          stdout.writeln('До свидания!');
          return;
        default:
          stdout.writeln('Неизвестная команда.');
      }
      stdout.writeln();
    }
  }

  void _bikeTypesSubmenu() {
    while (true) {
      stdout.writeln('''
--- Типы велосипедов ---
1 — Показать все
2 — Добавить
3 — Редактировать
4 — Удалить
0 — Назад''');
      final choice = stdin.readLineSync()?.trim() ?? '';
      stdout.writeln();

      switch (choice) {
        case '1':
          _printBikeTypes();
          break;
        case '2':
          _addBikeType();
          break;
        case '3':
          _editBikeType();
          break;
        case '4':
          _deleteBikeType();
          break;
        case '0':
          return;
        default:
          stdout.writeln('Неизвестная команда.');
      }
      stdout.writeln();
    }
  }

  void _printBikeTypes() {
    final list = _bikeTypeRepo.readAll();
    if (list.isEmpty) {
      stdout.writeln('Типы велосипедов не найдены.');
      return;
    }
    _printTable(
      ['ID', 'Название', 'Описание'],
      list.map((t) => [t.id.toString(), t.typeName, t.description]).toList(),
    );
  }

  void _addBikeType() {
    final typeName = InputHelper.askRequiredString('Название типа: ', 'тип');
    final description = InputHelper.askRequiredString('Описание: ', 'описание');

    final id = _bikeTypeRepo.create(BikeType(
      id: 0,
      typeName: typeName,
      description: description,
    ));
    stdout.writeln('✅ Тип велосипеда добавлен (ID: $id).');
  }

  void _editBikeType() {
    _printBikeTypes();
    final id = InputHelper.askInt('ID типа для редактирования: ');
    final existing = _bikeTypeRepo.readById(id);
    if (existing == null) {
      stdout.writeln('❌ Тип не найден.');
      return;
    }
    final typeName = InputHelper.askRequiredString('Новое название [${existing.typeName}]: ', 'тип');
    final description = InputHelper.askRequiredString('Новое описание [${existing.description}]: ', 'описание');

    _bikeTypeRepo.update(BikeType(
      id: id,
      typeName: typeName,
      description: description,
    ));
    stdout.writeln('✅ Тип обновлён.');
  }

  void _deleteBikeType() {
    _printBikeTypes();
    final id = InputHelper.askInt('ID типа для удаления: ');
    _bikeTypeRepo.delete(id);
    stdout.writeln('✅ Тип удалён (если существовал).');
  }

  void _bicyclesSubmenu() {
    while (true) {
      stdout.writeln('''
--- Велосипеды ---
1 — Показать все
2 — Показать доступные
3 — Добавить
4 — Редактировать
5 — Удалить
0 — Назад''');
      final choice = stdin.readLineSync()?.trim() ?? '';
      stdout.writeln();

      switch (choice) {
        case '1':
          _printBicycles();
          break;
        case '2':
          _printAvailableBicycles();
          break;
        case '3':
          _addBicycle();
          break;
        case '4':
          _editBicycle();
          break;
        case '5':
          _deleteBicycle();
          break;
        case '0':
          return;
        default:
          stdout.writeln('Неизвестная команда.');
      }
      stdout.writeln();
    }
  }

  void _printBicycles() {
    final list = _bicycleRepo.readAll();
    if (list.isEmpty) {
      stdout.writeln('Велосипеды не найдены.');
      return;
    }
    _printTable(
      ['ID', 'Название', 'Тип ID', 'Цена/час', 'Статус'],
      list.map((b) => [
        b.id.toString(),
        b.bikeName,
        b.typeId.toString(),
        '${b.pricePerHour.toStringAsFixed(2)} ₽',
        b.status,
      ]).toList(),
    );
  }

  void _printAvailableBicycles() {
    final list = _bicycleRepo.readAvailable();
    if (list.isEmpty) {
      stdout.writeln('Доступных велосипедов нет.');
      return;
    }
    _printTable(
      ['ID', 'Название', 'Тип ID', 'Цена/час'],
      list.map((b) => [
        b.id.toString(),
        b.bikeName,
        b.typeId.toString(),
        '${b.pricePerHour.toStringAsFixed(2)} ₽',
      ]).toList(),
    );
  }

  void _addBicycle() {
    _printBikeTypes();
    final typeId = InputHelper.askInt('ID типа: ', positive: true);
    final bikeName = InputHelper.askRequiredString('Название велосипеда: ', 'название');
    final price = InputHelper.askNumber('Цена за час: ', positive: true).toDouble();

    final id = _bicycleRepo.create(Bicycle(
      id: 0,
      bikeName: bikeName,
      typeId: typeId,
      pricePerHour: price,
      status: 'available',
    ));
    stdout.writeln('✅ Велосипед добавлен (ID: $id).');
  }

  void _editBicycle() {
    _printBicycles();
    final id = InputHelper.askInt('ID велосипеда для редактирования: ');
    final existing = _bicycleRepo.readById(id);
    if (existing == null) {
      stdout.writeln('❌ Велосипед не найден.');
      return;
    }

    stdout.writeln('Оставьте поле пустым, чтобы не менять значение');
    stdout.write('Новое название [${existing.bikeName}]: ');
    final nameInput = stdin.readLineSync()?.trim() ?? '';
    final bikeName = nameInput.isNotEmpty ? nameInput : existing.bikeName;

    final priceInput = stdin.readLineSync()?.trim() ?? '';
    final price = priceInput.isNotEmpty
        ? double.parse(priceInput.replaceAll(',', '.'))
        : existing.pricePerHour;

    stdout.write('Новый статус [${existing.status}] (available/rented/maintenance): ');
    final statusInput = stdin.readLineSync()?.trim() ?? '';
    final status = statusInput.isNotEmpty ? statusInput : existing.status;

    _bicycleRepo.update(Bicycle(
      id: id,
      bikeName: bikeName,
      typeId: existing.typeId,
      pricePerHour: price,
      status: status,
    ));
    stdout.writeln('✅ Велосипед обновлён.');
  }

  void _deleteBicycle() {
    _printBicycles();
    final id = InputHelper.askInt('ID велосипеда для удаления: ');
    _bicycleRepo.delete(id);
    stdout.writeln('✅ Велосипед удалён (если существовал).');
  }

  void _usersSubmenu() {
    while (true) {
      stdout.writeln('''
--- Пользователи ---
1 — Показать всех
2 — Добавить
3 — Редактировать
4 — Удалить
0 — Назад''');
      final choice = stdin.readLineSync()?.trim() ?? '';
      stdout.writeln();

      switch (choice) {
        case '1':
          _printUsers();
          break;
        case '2':
          _addUser();
          break;
        case '3':
          _editUser();
          break;
        case '4':
          _deleteUser();
          break;
        case '0':
          return;
        default:
          stdout.writeln('Неизвестная команда.');
      }
      stdout.writeln();
    }
  }

  void _printUsers() {
    final list = _userRepo.readAll();
    if (list.isEmpty) {
      stdout.writeln('Пользователи не найдены.');
      return;
    }
    _printTable(
      ['ID', 'Имя', 'Фамилия', 'Телефон', 'Email'],
      list.map((u) => [
        u.id.toString(),
        u.firstName,
        u.lastName,
        u.phone,
        u.email ?? '-',
      ]).toList(),
    );
  }

  void _addUser() {
    final firstName = InputHelper.askRequiredString('Имя: ', 'имя');
    final lastName = InputHelper.askRequiredString('Фамилия: ', 'фамилия');
    final phone = InputHelper.askPhone('Телефон: ');
    final email = InputHelper.askEmail('Email: ');

    final id = _userRepo.create(User(
      id: 0,
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      email: email,
    ));
    stdout.writeln('✅ Пользователь добавлен (ID: $id).');
  }

  void _editUser() {
    _printUsers();
    final id = InputHelper.askInt('ID пользователя для редактирования: ');
    final existing = _userRepo.readById(id);
    if (existing == null) {
      stdout.writeln('❌ Пользователь не найден.');
      return;
    }

    stdout.writeln('Оставьте поле пустым, чтобы не менять значение');
    stdout.write('Новое имя [${existing.firstName}]: ');
    final firstName = stdin.readLineSync()?.trim() ?? existing.firstName;

    stdout.write('Новая фамилия [${existing.lastName}]: ');
    final lastName = stdin.readLineSync()?.trim() ?? existing.lastName;

    stdout.write('Новый телефон [${existing.phone}]: ');
    final phoneInput = stdin.readLineSync()?.trim() ?? '';
    final phone = phoneInput.isNotEmpty ? phoneInput : existing.phone;

    stdout.write('Новый email [${existing.email ?? ''}]: ');
    final emailInput = stdin.readLineSync()?.trim() ?? '';
    final email = emailInput.isNotEmpty ? emailInput : existing.email;

    _userRepo.update(User(
      id: id,
      firstName: firstName,
      lastName: lastName,
      phone: phone,
      email: email,
      registrationDate: existing.registrationDate,
    ));
    stdout.writeln('✅ Пользователь обновлён.');
  }

  void _deleteUser() {
    _printUsers();
    final id = InputHelper.askInt('ID пользователя для удаления: ');
    _userRepo.delete(id);
    stdout.writeln('✅ Пользователь удалён (если существовал).');
  }

  void _rentalsSubmenu() {
    while (true) {
      stdout.writeln('''
--- Аренды ---
1 — Показать все
2 — Показать активные
3 — Создать аренду
4 — Завершить аренду
5 — Удалить
0 — Назад''');
      final choice = stdin.readLineSync()?.trim() ?? '';
      stdout.writeln();

      switch (choice) {
        case '1':
          _printRentals();
          break;
        case '2':
          _printActiveRentals();
          break;
        case '3':
          _createRental();
          break;
        case '4':
          _completeRental();
          break;
        case '5':
          _deleteRental();
          break;
        case '0':
          return;
        default:
          stdout.writeln('Неизвестная команда.');
      }
      stdout.writeln();
    }
  }

  void _printRentals() {
    final list = _rentalRepo.readAll();
    if (list.isEmpty) {
      stdout.writeln('Аренды не найдены.');
      return;
    }
    _printTable(
      ['ID', 'Пользователь ID', 'Дата аренды', 'Дата возврата', 'Сумма', 'Статус'],
      list.map((r) => [
        r.id.toString(),
        r.userId.toString(),
        _formatDate(r.rentalDate),
        r.returnDate != null ? _formatDate(r.returnDate!) : '-',
        '${r.totalPrice.toStringAsFixed(2)} ₽',
        r.status,
      ]).toList(),
    );
  }

  void _printActiveRentals() {
    final list = _rentalRepo.readActive();
    if (list.isEmpty) {
      stdout.writeln('Активных аренд нет.');
      return;
    }
    _printRentals();
  }

  void _createRental() {
    _printUsers();
    final userId = InputHelper.askInt('ID пользователя: ', positive: true);
    final user = _userRepo.readById(userId);
    if (user == null) {
      stdout.writeln('❌ Пользователь не найден.');
      return;
    }

    stdout.writeln('Доступные велосипеды:');
    _printAvailableBicycles();

    final rentalId = _rentalRepo.create(Rental(
      id: 0,
      userId: userId,
      status: 'active',
    ));

    double totalPrice = 0;
    while (true) {
      stdout.writeln('\nДобавить велосипед в аренду? (y/n)');
      final answer = stdin.readLineSync()?.trim().toLowerCase() ?? 'n';
      if (answer != 'y') break;

      final bicycleId = InputHelper.askInt('ID велосипеда: ', positive: true);
      final bicycle = _bicycleRepo.readById(bicycleId);
      if (bicycle == null) {
        stdout.writeln('❌ Велосипед не найден.');
        continue;
      }
      if (bicycle.status != 'available') {
        stdout.writeln('❌ Велосипед недоступен (статус: ${bicycle.status}).');
        continue;
      }

      final hours = InputHelper.askInt('Количество часов: ', positive: true);
      final itemPrice = bicycle.pricePerHour * hours;
      totalPrice += itemPrice;

      _rentalItemRepo.create(RentalItem(
        id: 0,
        rentalId: rentalId,
        bicycleId: bicycleId,
        hoursCount: hours,
        itemPrice: itemPrice,
      ));

      _bicycleRepo.updateStatus(bicycleId, 'rented');
      stdout.writeln('✅ Велосипед добавлен в аренду: ${bicycle.bikeName} на $hours ч. = ${itemPrice.toStringAsFixed(2)} ₽');
    }

    _rentalRepo.update(Rental(
      id: rentalId,
      userId: userId,
      totalPrice: totalPrice,
      status: 'active',
    ));

    stdout.writeln('\n✅ Аренда #$rentalId создана. Итого: ${totalPrice.toStringAsFixed(2)} ₽');
  }

  void _completeRental() {
    final active = _rentalRepo.readActive();
    if (active.isEmpty) {
      stdout.writeln('Активных аренд нет.');
      return;
    }

    _printTable(
      ['ID', 'Пользователь ID', 'Дата аренды', 'Сумма'],
      active.map((r) => [
        r.id.toString(),
        r.userId.toString(),
        _formatDate(r.rentalDate),
        '${r.totalPrice.toStringAsFixed(2)} ₽',
      ]).toList(),
    );

    final rentalId = InputHelper.askInt('ID аренды для завершения: ');
    final rental = _rentalRepo.readById(rentalId);
    if (rental == null || rental.status != 'active') {
      stdout.writeln('❌ Активная аренда не найдена.');
      return;
    }

    final items = _rentalItemRepo.readByRentalId(rentalId);
    for (final item in items) {
      _bicycleRepo.updateStatus(item.bicycleId, 'available');
    }

    _rentalRepo.complete(rentalId, DateTime.now(), rental.totalPrice);
    stdout.writeln('✅ Аренда #$rentalId завершена. Велосипеды освобождены.');
  }

  void _deleteRental() {
    _printRentals();
    final id = InputHelper.askInt('ID аренды для удаления: ');
    _rentalItemRepo.deleteByRentalId(id);
    _rentalRepo.delete(id);
    stdout.writeln('✅ Аренда удалена (если существовала).');
  }

  void _showAllFromDb() {
    stdout.writeln('══════════════════════════════════════════');
    stdout.writeln('            ТИПЫ ВЕЛОСИПЕДОВ              ');
    stdout.writeln('══════════════════════════════════════════');
    _printBikeTypes();

    stdout.writeln('\n══════════════════════════════════════════');
    stdout.writeln('              ВЕЛОСИПЕДЫ                  ');
    stdout.writeln('══════════════════════════════════════════');
    _printBicycles();

    stdout.writeln('\n══════════════════════════════════════════');
    stdout.writeln('             ПОЛЬЗОВАТЕЛИ                ');
    stdout.writeln('══════════════════════════════════════════');
    _printUsers();

    stdout.writeln('\n══════════════════════════════════════════');
    stdout.writeln('               АРЕНДЫ                     ');
    stdout.writeln('══════════════════════════════════════════');
    _printRentals();

    stdout.writeln('\n══════════════════════════════════════════');
    stdout.writeln('           ПОЗИЦИИ АРЕНДЫ                 ');
    stdout.writeln('══════════════════════════════════════════');
    final items = _rentalItemRepo.readAll();
    if (items.isEmpty) {
      stdout.writeln('Позиции аренды не найдены.');
    } else {
      _printTable(
        ['ID', 'Аренда ID', 'Велосипед ID', 'Часов', 'Сумма'],
        items.map((i) => [
          i.id.toString(),
          i.rentalId.toString(),
          i.bicycleId.toString(),
          i.hoursCount.toString(),
          '${i.itemPrice.toStringAsFixed(2)} ₽',
        ]).toList(),
      );
    }
  }

  // ────────────────────────────────────────────
  // ВСПОМОГАТЕЛЬНЫЕ МЕТОДЫ
  // ────────────────────────────────────────────
  String _formatDate(DateTime dt) {
    return '${dt.year.toString().padLeft(4, '0')}-'
        '${dt.month.toString().padLeft(2, '0')}-'
        '${dt.day.toString().padLeft(2, '0')} '
        '${dt.hour.toString().padLeft(2, '0')}:'
        '${dt.minute.toString().padLeft(2, '0')}';
  }

  void _printTable(List<String> headers, List<List<String>> rows) {
    if (rows.isEmpty) {
      stdout.writeln('Нет данных.');
      return;
    }

    // Вычисляем ширину колонок
    final colCount = headers.length;
    final colWidths = List<int>.filled(colCount, 0);

    for (int i = 0; i < colCount; i++) {
      colWidths[i] = headers[i].length;
      for (final row in rows) {
        if (i < row.length && row[i].length > colWidths[i]) {
          colWidths[i] = row[i].length;
        }
      }
      colWidths[i] += 2;
    }

    final separator = '+' + colWidths.map((w) => '-' * w).join('+') + '+';

    stdout.writeln(separator);
    stdout.write('|');
    for (int i = 0; i < colCount; i++) {
      stdout.write(' ${headers[i].padRight(colWidths[i] - 1)}|');
    }
    stdout.writeln();
    stdout.writeln(separator);

    for (final row in rows) {
      stdout.write('|');
      for (int i = 0; i < colCount; i++) {
        final cell = i < row.length ? row[i] : '';
        stdout.write(' ${cell.padRight(colWidths[i] - 1)}|');
      }
      stdout.writeln();
    }
    stdout.writeln(separator);
  }
}
