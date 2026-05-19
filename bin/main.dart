import 'package:bike_rental/src/data/database.dart';
import 'package:bike_rental/src/cli/menu.dart';

void main() {
  final db = BikeRentalDatabase.inApp();
  final menu = Menu(db);
  
  try {
    menu.run();
  } finally {
    db.close();
  }
}
