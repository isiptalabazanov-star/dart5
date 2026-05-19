class DateValidator {
  static bool isValidDateTime(String? value) {
    if (value == null || value.trim().isEmpty) return false;
    try {
      DateTime.parse(value.trim());
      return true;
    } catch (_) {
      return false;
    }
  }

  static DateValidationResult validateDateTime(
    String? value,
    String fieldName,
  ) {
    if (value == null || value.trim().isEmpty) {
      return DateValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    if (!isValidDateTime(value)) {
      return DateValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" содержит некорректную дату',
      );
    }
    return const DateValidationResult(isValid: true);
  }

  static DateValidationResult validateNotInPast(
    DateTime? value,
    String fieldName,
  ) {
    if (value == null) {
      return DateValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    if (value.isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
      return DateValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть в прошлом',
      );
    }
    return const DateValidationResult(isValid: true);
  }

  static DateTime? tryParse(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    try {
      return DateTime.parse(value.trim());
    } catch (_) {
      return null;
    }
  }
}

class DateValidationResult {
  final bool isValid;
  final String? error;

  const DateValidationResult({required this.isValid, this.error});
}
  }

  /// Валидация даты с сообщением
  static DateValidationResult validateDateTime(
    String? value,
    String fieldName,
  ) {
    if (value == null || value.trim().isEmpty) {
      return DateValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    try {
      DateTime.parse(value.trim());
      return const DateValidationResult(isValid: true);
    } catch (e) {
      return DateValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" должно содержать корректную дату (например: 2026-05-07 14:30)',
      );
    }
  }

  /// Проверка что дата не в прошлом
  static DateValidationResult validateNotInPast(
    DateTime? value,
    String fieldName,
  ) {
    if (value == null) {
      return DateValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    if (value.isBefore(DateTime.now())) {
      return DateValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть в прошлом',
      );
    }
    return const DateValidationResult(isValid: true);
  }

  /// Парсинг даты с обработкой ошибок
  static DateTime? tryParse(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    try {
      return DateTime.parse(value.trim());
    } catch (e) {
      return null;
    }
  }
}

/// Результат валидации
class DateValidationResult {
  final bool isValid;
  final String? error;

  const DateValidationResult({required this.isValid, this.error});
}
