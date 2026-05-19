import 'package:test/test.dart';
import 'package:bike_rental/src/domain/validators/text_validator.dart';
import 'package:bike_rental/src/domain/validators/number_validator.dart';
import 'package:bike_rental/src/domain/validators/date_validator.dart';

void main() {
  group('TextValidator', () {
    test('isNotEmpty returns true for non-empty string', () {
      expect(TextValidator.isNotEmpty('hello'), isTrue);
    });

    test('isNotEmpty returns false for empty string', () {
      expect(TextValidator.isNotEmpty(''), isFalse);
    });

    test('isNotEmpty returns false for null', () {
      expect(TextValidator.isNotEmpty(null), isFalse);
    });

    test('isNotEmpty returns false for whitespace-only string', () {
      expect(TextValidator.isNotEmpty('   '), isFalse);
    });

    test('validateRequired returns valid for non-empty string', () {
      final result = TextValidator.validateRequired('hello', 'name');
      expect(result.isValid, isTrue);
    });

    test('validateRequired returns error for empty string', () {
      final result = TextValidator.validateRequired('', 'name');
      expect(result.isValid, isFalse);
      expect(result.error, contains('не может быть пустым'));
    });

    test('validateRequired returns error for whitespace-only string', () {
      final result = TextValidator.validateRequired('   ', 'name');
      expect(result.isValid, isFalse);
    });

    test('validatePhone returns valid for correct phone', () {
      final result = TextValidator.validatePhone('+79991112233', 'phone');
      expect(result.isValid, isTrue);
    });

    test('validatePhone returns error for empty phone', () {
      final result = TextValidator.validatePhone('', 'phone');
      expect(result.isValid, isFalse);
    });

    test('validateEmail returns valid for correct email', () {
      final result = TextValidator.validateEmail('test@mail.com', 'email');
      expect(result.isValid, isTrue);
    });

    test('validateEmail returns error for invalid email', () {
      final result = TextValidator.validateEmail('invalid-email', 'email');
      expect(result.isValid, isFalse);
    });

    test('validateEmail returns valid for null/empty email', () {
      final result = TextValidator.validateEmail(null, 'email');
      expect(result.isValid, isTrue);
    });
  });

  group('NumberValidator', () {
    test('isPositive returns true for positive number', () {
      expect(NumberValidator.isPositive(5), isTrue);
    });

    test('isPositive returns false for zero', () {
      expect(NumberValidator.isPositive(0), isFalse);
    });

    test('isPositive returns false for negative number', () {
      expect(NumberValidator.isPositive(-5), isFalse);
    });

    test('validatePositive returns valid for positive number', () {
      final result = NumberValidator.validatePositive(10, 'price');
      expect(result.isValid, isTrue);
    });

    test('validatePositive returns error for zero', () {
      final result = NumberValidator.validatePositive(0, 'price');
      expect(result.isValid, isFalse);
      expect(result.error, contains('больше 0'));
    });

    test('validatePositive returns error for negative number', () {
      final result = NumberValidator.validatePositive(-5, 'price');
      expect(result.isValid, isFalse);
    });

    test('validatePositive returns error for null', () {
      final result = NumberValidator.validatePositive(null, 'price');
      expect(result.isValid, isFalse);
    });

    test('validatePositiveInt returns valid for positive int', () {
      final result = NumberValidator.validatePositiveInt(5, 'hours');
      expect(result.isValid, isTrue);
    });

    test('validatePositiveInt returns error for zero', () {
      final result = NumberValidator.validatePositiveInt(0, 'hours');
      expect(result.isValid, isFalse);
    });
  });

  group('DateValidator', () {
    test('isValidDateTime returns true for valid date string', () {
      expect(DateValidator.isValidDateTime('2026-05-07T14:30:00'), isTrue);
    });

    test('isValidDateTime returns false for invalid date string', () {
      expect(DateValidator.isValidDateTime('not-a-date'), isFalse);
    });

    test('isValidDateTime returns false for null', () {
      expect(DateValidator.isValidDateTime(null), isFalse);
    });

    test('validateDateTime returns valid for correct date', () {
      final result = DateValidator.validateDateTime('2026-05-07 14:30', 'date');
      expect(result.isValid, isTrue);
    });

    test('validateDateTime returns error for empty string', () {
      final result = DateValidator.validateDateTime('', 'date');
      expect(result.isValid, isFalse);
      expect(result.error, contains('не может быть пустым'));
    });

    test('validateDateTime returns error for invalid format', () {
      final result = DateValidator.validateDateTime('invalid', 'date');
      expect(result.isValid, isFalse);
      expect(result.error, contains('корректную дату'));
    });

    test('tryParse returns DateTime for valid string', () {
      final result = DateValidator.tryParse('2026-05-07T14:30:00');
      expect(result, isA<DateTime>());
      expect(result!.year, equals(2026));
    });

    test('tryParse returns null for invalid string', () {
      final result = DateValidator.tryParse('invalid');
      expect(result, isNull);
    });
  });
}
