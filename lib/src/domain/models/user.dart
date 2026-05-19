class User {
  final int id;
  final String firstName;
  final String lastName;
  final String phone;
  final String? email;
  final DateTime registrationDate;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.phone,
    this.email,
    DateTime? registrationDate,
  }) : registrationDate = registrationDate ?? DateTime.now();

  Map<String, dynamic> toMap() => {
        'id': id,
        'first_name': firstName,
        'last_name': lastName,
        'phone': phone,
        'email': email,
        'registration_date': registrationDate.toIso8601String(),
      };

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: _asInt(map['id']),
      firstName: _asString(map['first_name']),
      lastName: _asString(map['last_name']),
      phone: _asString(map['phone']),
      email: _asStringOrNull(map['email']),
      registrationDate: _parseDateTime(map['registration_date']),
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    throw FormatException('Ожидали целое число', value);
  }

  static String _asString(Object? value) {
    if (value is String) return value;
    return value?.toString() ?? '';
  }

  static String? _asStringOrNull(Object? value) {
    if (value == null) return null;
    if (value is String) return value.isEmpty ? null : value;
    return value.toString();
  }

  static DateTime _parseDateTime(Object? value) {
    if (value is DateTime) return value;
    if (value is String) return DateTime.parse(value);
    return DateTime.now();
  }

  @override
  String toString() => '$firstName $lastName ($phone)';
}
