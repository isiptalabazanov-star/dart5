class BikeType {
  final int id;
  final String typeName;
  final String description;

  const BikeType({
    required this.id,
    required this.typeName,
    required this.description,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'type_name': typeName,
        'description': description,
      };

  factory BikeType.fromMap(Map<String, dynamic> map) {
    return BikeType(
      id: _asInt(map['id']),
      typeName: _asString(map['type_name']),
      description: _asString(map['description']),
    );
  }

  static int _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    throw FormatException('Ожидали целое число для id', value);
  }

  static String _asString(Object? value) {
    if (value is String) return value;
    return value?.toString() ?? '';
  }

  @override
  String toString() => '$typeName ($description)';
}
