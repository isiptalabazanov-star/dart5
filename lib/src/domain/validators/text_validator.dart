class TextValidator {
  static bool isNotEmpty(String? value) {
    return value != null && value.trim().isNotEmpty;
  }

  static TextValidationResult validateRequired(String? value, String fieldName) {
    if (!isNotEmpty(value)) {
      return TextValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    return const TextValidationResult(isValid: true);
  }

  static TextValidationResult validateMinLength(
    String? value,
    String fieldName,
    int minLength,
  ) {
    final requiredResult = validateRequired(value, fieldName);
    if (!requiredResult.isValid) return requiredResult;
    if (value!.trim().length < minLength) {
      return TextValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" должно содержать минимум $minLength символов',
      );
    }
    return const TextValidationResult(isValid: true);
  }

  static TextValidationResult validateEmail(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return const TextValidationResult(isValid: true);
    }
    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return TextValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" содержит некорректный email',
      );
    }
    return const TextValidationResult(isValid: true);
  }

  static TextValidationResult validatePhone(String? value, String fieldName) {
    if (!isNotEmpty(value)) {
      return TextValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    final phoneRegex = RegExp(r'^[\d\s\+\-\(\)]{10,}$');
    if (!phoneRegex.hasMatch(value!.trim())) {
      return TextValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" содержит некорректный телефон',
      );
    }
    return const TextValidationResult(isValid: true);
  }
}

class TextValidationResult {
  final bool isValid;
  final String? error;

  const TextValidationResult({required this.isValid, this.error});
}

  /// Проверка с сообщением об ошибке
  static TextValidationResult validateRequired(String? value, String fieldName) {
    if (!isNotEmpty(value)) {
      return TextValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    return const TextValidationResult(isValid: true);
  }

  /// Проверка минимальной длины
  static TextValidationResult validateMinLength(
    String? value,
    int minLength,
    String fieldName,
  ) {
    if (value == null || value.trim().length < minLength) {
      return TextValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" должно содержать минимум $minLength символов',
      );
    }
    return const TextValidationResult(isValid: true);
  }

  /// Проверка формата email
  static TextValidationResult validateEmail(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return const TextValidationResult(isValid: true); // email опционален
    }
    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return TextValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" должно содержать корректный email',
      );
    }
    return const TextValidationResult(isValid: true);
  }

  /// Проверка формата телефона (базовая)
  static TextValidationResult validatePhone(String? value, String fieldName) {
    if (!isNotEmpty(value)) {
      return TextValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    // Разрешаем цифры, +, -, пробелы, скобки
    final phoneRegex = RegExp(r'^[\d\s\+\-\(\)]{10,}$');
    if (!phoneRegex.hasMatch(value!.trim())) {
      return TextValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" должно содержать корректный номер телефона',
      );
    }
    return const TextValidationResult(isValid: true);
  }
}

/// Результат валидации
class TextValidationResult {
  final bool isValid;
  final String? error;

  const TextValidationResult({required this.isValid, this.error});
}
