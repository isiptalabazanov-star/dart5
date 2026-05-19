class NumberValidator {
  static bool isPositive(num? value) {
    return value != null && value > 0;
  }

  static bool isNonNegative(num? value) {
    return value != null && value >= 0;
  }

  static NumberValidationResult validatePositive(
    num? value,
    String fieldName,
  ) {
    if (value == null) {
      return NumberValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    if (value <= 0) {
      return NumberValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" должно быть больше 0',
      );
    }
    return const NumberValidationResult(isValid: true);
  }

  static NumberValidationResult validateNonNegative(
    num? value,
    String fieldName,
  ) {
    if (value == null) {
      return NumberValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    if (value < 0) {
      return NumberValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть отрицательным',
      );
    }
    return const NumberValidationResult(isValid: true);
  }

  static NumberValidationResult validatePositiveInt(
    int? value,
    String fieldName,
  ) {
    if (value == null) {
      return NumberValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" не может быть пустым',
      );
    }
    if (value <= 0) {
      return NumberValidationResult(
        isValid: false,
        error: 'Поле "$fieldName" должно быть больше 0',
      );
    }
    return const NumberValidationResult(isValid: true);
  }
}

class NumberValidationResult {
  final bool isValid;
  final String? error;

  const NumberValidationResult({required this.isValid, this.error});
}
