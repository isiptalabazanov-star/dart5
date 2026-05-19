# Система проката велосипедов

CLI-приложение для управления прокатом велосипедов, реализованное на Dart с использованием модульной архитектуры (Domain-Data-CLI).

## Предметная область

Система управляет процессом аренды велосипедов. Пользователи могут:
- Просматривать доступные велосипеды
- Арендовать велосипеды на определённое время
- Завершать аренду
- Управлять каталогом велосипедов и типов

## Сущности (5 штук)

1. **BikeType** — тип велосипеда (горный, шоссейный, городской)
2. **Bicycle** — конкретный велосипед с ценой и статусом
3. **User** — пользователь системы
4. **Rental** — запись об аренде
5. **RentalItem** — позиция в аренде (связь велосипеда с арендой)

## Структура папок

```
bike_rental/
├── bin/
│   └── main.dart                 # Точка входа
├── lib/
│   ├── bike_rental.dart          # Публичный экспорт
│   └── src/
│       ├── domain/               # Слой домена (бизнес-логика)
│       │   ├── models/           # Модели данных
│       │   │   ├── bike_type.dart
│       │   │   ├── bicycle.dart
│       │   │   ├── user.dart
│       │   │   ├── rental.dart
│       │   │   └── rental_item.dart
│       │   └── validators/       # Валидаторы
│       │       ├── text_validator.dart
│       │       ├── number_validator.dart
│       │       └── date_validator.dart
│       ├── data/                 # Слой данных (SQLite)
│       │   ├── database.dart     # Подключение к БД
│       │   └── repositories/     # CRUD-репозитории
│       │       ├── bike_type_repository.dart
│       │       ├── bicycle_repository.dart
│       │       ├── user_repository.dart
│       │       ├── rental_repository.dart
│       │       └── rental_item_repository.dart
│       └── cli/                  # Слой представления (консоль)
│           ├── input_helper.dart # Вспомогательный ввод
│           └── menu.dart         # Главное меню
├── test/
│   ├── domain_test.dart          # Тесты моделей
│   ├── data_test.dart            # Тесты БД и репозиториев
│   └── validation_test.dart      # Тесты валидации
└── pubspec.yaml
```

## Что вынесено в каждый слой и почему

### Domain (`lib/src/domain/`)
**Что:** модели данных и валидаторы.
**Почему:**
- Модели описывают структуру данных независимо от БД и UI
- Валидаторы — чистые функции, которые можно тестировать изолированно
- Слой domain ничего не знает о SQLite и консоли

### Data (`lib/src/data/`)
**Что:** подключение к SQLite и репозитории с CRUD-операциями.
**Почему:**
- Вся работа с БД сосредоточена в одном месте
- Репозитории скрывают SQL-запросы от остального кода
- При замене SQLite на другую БД изменится только этот слой

### CLI (`lib/src/cli/`)
**Что:** меню, ввод/вывод, взаимодействие с пользователем.
**Почему:**
- Консольный интерфейс изолирован от бизнес-логики
- Можно заменить CLI на веб-интерфейс, не трогая domain и data
- Валидация ввода происходит здесь с помощью валидаторов из domain

## Валидации

### 1. Обязательное текстовое поле
- `TextValidator.validateRequired()` — проверяет, что строка не пустая после `trim()`
- Используется для: названий, имён, описаний, телефонов

### 2. Числовое поле > 0
- `NumberValidator.validatePositive()` — проверяет, что число больше 0
- `NumberValidator.validatePositiveInt()` — то же для целых чисел
- Используется для: цены за час, количества часов, ID

### Дополнительные валидации:
- **Телефон** — проверка формата (минимум 10 символов, только цифры, +, -, пробелы)
- **Email** — проверка формата email (опциональное поле)
- **Дата/время** — проверка корректности парсинга в `DateTime`

## Запуск

```bash
# Установка зависимостей
dart pub get

# Запуск приложения
dart run bin/main.dart

# Или через pubspec executable
dart run bike_rental
```

## Тесты

```bash
# Запуск всех тестов
dart test

# Запуск конкретного файла
dart test test/domain_test.dart
dart test test/data_test.dart
dart test test/validation_test.dart
```

### Перечень тестов

#### `domain_test.dart` — Тесты сущностей
- `BikeType`: `toMap()`, `fromMap()`
- `Bicycle`: `toMap()`, `fromMap()`
- `User`: `toMap()`, `fromMap()`
- `Rental`: `toMap()`, `fromMap()` (включая `null` return_date)
- `RentalItem`: `toMap()`, `fromMap()`

#### `data_test.dart` — Тесты базы данных
- `BikeTypeRepository`: create, readAll, readById, update, delete
- `BicycleRepository`: create, readAvailable, updateStatus
- `UserRepository`: create, readByPhone
- `RentalRepository`: create, readActive, complete
- `Database seed`: проверка начальных данных

#### `validation_test.dart` — Тесты валидации
- `TextValidator`: пустые строки, обязательные поля, телефон, email
- `NumberValidator`: положительные числа, ноль, отрицательные
- `DateValidator`: корректные/некорректные даты, парсинг
