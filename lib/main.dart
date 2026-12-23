import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sannithi_app/app_service.dart';
import 'package:sannithi_app/database/product_database.dart';
import 'package:sannithi_app/database/sale_database.dart';
import 'package:sannithi_app/database/stock_threshold_database.dart';
import 'package:sannithi_app/objectbox.g.dart';
import 'package:sannithi_app/ui/screens/welcome_screen.dart';
import 'package:sannithi_app/ui/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final store = await openStore(directory: documentsDirectory.path);
    configureAppServices(
      ProductDatabase(store),
      SaleDatabase(store),
      StockThresholdDatabase(store),
    );

    runApp(const SannithiApp());
  } catch (error, stackTrace) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'ObjectBox initialization',
        context: ErrorDescription('while opening the local app database'),
      ),
    );
    runApp(DatabaseStartupErrorApp(error: error));
  }
}

class SannithiApp extends StatelessWidget {
  const SannithiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const WelcomeScreen(),
    );
  }
}

class DatabaseStartupErrorApp extends StatelessWidget {
  const DatabaseStartupErrorApp({super.key, required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Unable to open the local app database.\n$error'),
          ),
        ),
      ),
    );
  }
}
