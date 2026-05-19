class RentalItem {
  final int id;
  final int rentalId;
  final int bicycleId;
  final int hoursCount;
  final double itemPrice;

  const RentalItem({
    required this.id,
    required this.rentalId,
    required this.bicycleId,
    required this.hoursCount,
    required this.itemPrice,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'rental_id': rentalId,
        'bicycle_id': bicycleId,
        'hours_count': hoursCount,
        'item_price': itemPrice,
      };

  factory RentalItem.fromMap(Map<String, dynamic> map) {
    return RentalItem(
      id: _asInt(map['id']),
      rentalId: _asInt(map['rental_id']),
      bicycleId: _asInt(map['bicycle_id']),
      hoursCount: _asInt(map['hours_count']),
      itemPrice: _asDouble(map['item_price']),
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

  @override
  String toString() => 'Велосипед #$bicycleId - $hoursCount ч. = $itemPrice₽';
}
