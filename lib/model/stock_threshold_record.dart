import 'package:objectbox/objectbox.dart';

@Entity()
class StockThresholdRecord {
  // Reusing this ID keeps one saved threshold record.
  @Id(assignable: true)
  int id = 1;

  int threshold;

  StockThresholdRecord({required this.threshold});
}
