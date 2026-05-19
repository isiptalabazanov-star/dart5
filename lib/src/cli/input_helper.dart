import 'dart:io';

import '../domain/validators/text_validator.dart';
import '../domain/validators/date_validator.dart';

class InputHelper {
  static String askString(String prompt, {String? Function(String?)? validator}) {
    while (true) {
      stdout.write(prompt);
      final input = stdin.readLineSync()?.trim() ?? '';
      
      if (validator != null) {
        final error = validator(input);
        if (error != null) {
          stdout.writeln('Ошибка: $error');
          continue;
        }
      }
      return input;
    }
  }

  static String askRequiredString(String prompt, String fieldName) {
    return askString(prompt, validator: (value) {
      final result = TextValidator.validateRequired(value, fieldName);
      return result.isValid ? null : result.error;
    });
  }

  static num askNumber(String prompt, {bool positive = false}) {
    while (true) {
      stdout.write(prompt);
      final input = stdin.readLineSync()?.trim() ?? '';
      
      try {
        final value = double.parse(input.replaceAll(',', '.'));
        if (positive && value <= 0) {
          stdout.writeln('Ошибка: число должно быть больше 0');
          continue;
        }
        return value;
      } catch (e) {
        stdout.writeln('Ошибка: введите корректное число');
      }
    }
  }

  static int askInt(String prompt, {bool positive = false}) {
    while (true) {
      stdout.write(prompt);
      final input = stdin.readLineSync()?.trim() ?? '';
      
      try {
        final value = int.parse(input);
        if (positive && value <= 0) {
          stdout.writeln('Ошибка: число должно быть больше 0');
          continue;
        }
        return value;
      } catch (e) {
        stdout.writeln('Ошибка: введите корректное целое число');
      }
    }
  }

  static DateTime askDateTime(String prompt) {
    while (true) {
      stdout.write(prompt);
      final input = stdin.readLineSync()?.trim() ?? '';
      
      final result = DateValidator.validateDateTime(input, 'дата');
      if (!result.isValid) {
        stdout.writeln('Ошибка: ${result.error}');
        continue;
      }
      
      return DateTime.parse(input);
    }
  }

  static String? askEmail(String prompt) {
    stdout.write(prompt);
    stdout.writeln('(оставьте пустым, чтобы пропустить)');
    final input = stdin.readLineSync()?.trim() ?? '';
    
    if (input.isEmpty) return null;
    
    final result = TextValidator.validateEmail(input, 'email');
    if (!result.isValid) {
      stdout.writeln('Ошибка: ${result.error}');
      return askEmail(prompt);
    }
    
    return input;
  }

  static String askPhone(String prompt) {
    return askString(prompt, validator: (value) {
      final result = TextValidator.validatePhone(value, 'телефон');
      return result.isValid ? null : result.error;
    });
  }
}