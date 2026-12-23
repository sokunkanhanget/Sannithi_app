import 'package:objectbox/objectbox.dart';

@Entity()
class SaleRecord {
  @Id()
  int objectBoxId = 0;

  final String id;
  @Property(type: PropertyType.date)
  final DateTime date;
  final String itemsJson;

  SaleRecord({required this.id, required this.date, required this.itemsJson});
}
