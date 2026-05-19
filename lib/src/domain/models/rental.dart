class Rental {
  final int id;
  final int userId;
  final DateTime rentalDate;
  final DateTime? returnDate;
  final double totalPrice;
  final String status;

  Rental({
    required this.id,
    required this.userId,
    DateTime? rentalDate,
    this.returnDate,
    this.totalPrice = 0,
    this.status = 'active',
  }) : rentalDate = rentalDate ?? DateTime.now();

  Map<String, dynamic> toMap() => {
        'id': id,
        'user_id': userId,
        'rental_date': rentalDate.toIso8601String(),
        'return_date': returnDate?.toIso8601String(),
        'total_price': totalPrice,
        'status': status,
      };

  factory Rental.fromMap(Map<String, dynamic> map) {
    return Rental(
      id: _asInt(map['id']),
      userId: _asInt(map['user_id']),
      rentalDate: _parseDateTime(map['rental_date']),
      returnDate: _parseDateTimeOrNull(map['return_date']),
      totalPrice: _asDouble(map['total_price']),
      status: _asString(map['status']),
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    throw FormatException('Ожидали целое число', value);
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    if (value == null) return 0.0;
    throw FormatException('Ожидали число', value);
  }

  static String _asString(Object? value) {
    if (value is String) return value;
    return value?.toString() ?? 'active';
  }

  static DateTime _parseDateTime(Object? value) {
    if (value is DateTime) return value;
    if (value is String) return DateTime.parse(value);
    return DateTime.now();
  }

  static DateTime? _parseDateTimeOrNull(Object? value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) return DateTime.parse(value);
    return null;
  }

  @override
  String toString() => 'Аренда #$id от $rentalDate - $totalPrice₽ [$status]';
}
