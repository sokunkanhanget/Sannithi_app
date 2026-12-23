import 'package:objectbox/objectbox.dart';
import 'package:sannithi_app/model/stock_threshold_record.dart';

class StockThresholdDatabase {
  StockThresholdDatabase(Store store)
    : _box = store.box<StockThresholdRecord>();

  static const defaultThreshold = 5;

  final Box<StockThresholdRecord> _box;

  int getThreshold() {
    final record = _box.get(1);
    if (record == null) {
      return defaultThreshold;
    }
    return record.threshold;
  }

  void saveThreshold(int threshold) {
    _box.put(StockThresholdRecord(threshold: threshold));
  }
}
