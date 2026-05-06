import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'providers/event_provider.dart';
import 'screens/event_setup_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/check_in_screen.dart';
import 'screens/logs_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('eventBox');
  await Hive.openBox('participantsBox');
  
  runApp(const SmartEventApp());
}

class SmartEventApp extends StatelessWidget {
  const SmartEventApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EventProvider()),
      ],
      child: MaterialApp(
        title: 'Smart Event Check-in',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const EventSetupScreen(),
          '/dashboard': (context) => const DashboardScreen(),
          '/checkin': (context) => const CheckInScreen(),
          '/logs': (context) => const LogsScreen(),
        },
      ),
    );
  }
}
