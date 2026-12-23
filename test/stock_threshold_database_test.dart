import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sannithi_app/database/stock_threshold_database.dart';
import 'package:sannithi_app/objectbox.g.dart';

void main() {
  test('loads the default threshold and saves a changed value', () async {
    final directory = await Directory.systemTemp.createTemp('threshold-');
    final store = await openStore(directory: directory.path);

    try {
      final database = StockThresholdDatabase(store);
      expect(database.getThreshold(), 5);

      database.saveThreshold(12);
      expect(StockThresholdDatabase(store).getThreshold(), 12);
    } finally {
      store.close();
      await directory.delete(recursive: true);
    }
  });
}
