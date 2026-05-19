class Bicycle {
  final int id;
  final String bikeName;
  final int typeId;
  final double pricePerHour;
  final String status;

  const Bicycle({
    required this.id,
    required this.bikeName,
    required this.typeId,
    required this.pricePerHour,
    this.status = 'available',
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'bike_name': bikeName,
        'type_id': typeId,
        'price_per_hour': pricePerHour,
        'status': status,
      };

  factory Bicycle.fromMap(Map<String, dynamic> map) {
    return Bicycle(
      id: _asInt(map['id']),
      bikeName: _asString(map['bike_name']),
      typeId: _asInt(map['type_id']),
      pricePerHour: _asDouble(map['price_per_hour']),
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
    throw FormatException('Ожидали число', value);
  }

  static String _asString(Object? value) {
    if (value is String) return value;
    return value?.toString() ?? '';
  }

  @override
  String toString() => '$bikeName - ${pricePerHour}₽/час [$status]';
}
