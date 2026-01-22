import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rentrack/providers/api/avg_duration_provider.dart';
import 'package:rentrack/providers/api/detail_rental_provider.dart';
import 'package:rentrack/providers/api/notification_provider.dart';
import 'package:rentrack/providers/api/rental_provider.dart';
import 'package:rentrack/providers/user_provider.dart';
import 'package:rentrack/providers/api/vehicle_active_provider.dart';
import 'package:rentrack/providers/api/vehicle_rent_provider.dart';
import 'package:rentrack/routes/router.dart';
import 'package:rentrack/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => RentalProvider()),
        ChangeNotifierProvider(create: (_) => VehicleActiveProvider()),
        ChangeNotifierProvider(create: (_) => VehicleRentProvider()),
        ChangeNotifierProvider(create: (_) => AvgDurationProvider()),
        ChangeNotifierProvider(create: (_) => DetailRentalProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: AppLifecycleReactor(child: const MyApp()),
    ),
  );
  await NotificationService.init();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      title: 'Rentrack',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.indigo),
        disabledColor: Colors.grey.shade700,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
      ),
    );
  }
}

class AppLifecycleReactor extends StatefulWidget {
  final Widget child;
  const AppLifecycleReactor({super.key, required this.child});

  @override
  State<AppLifecycleReactor> createState() => _AppLifecycleReactorState();
}

class _AppLifecycleReactorState extends State<AppLifecycleReactor>
    with WidgetsBindingObserver {
  bool _wasPaused = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _wasPaused = true;
    }

    if (state == AppLifecycleState.resumed) {
      if (_wasPaused) {
        context.read<NotificationProvider>().fetchData();
      }
      _wasPaused = false;
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
