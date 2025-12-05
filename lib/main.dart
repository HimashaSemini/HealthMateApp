import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'features/health_records/provider/health_record_provider.dart';
import 'features/health_records/presentation/screens/dashboard_screen.dart';
import 'features/health_records/presentation/screens/add_record_screen.dart';
import 'features/health_records/presentation/screens/health_records_list_screen.dart';
import 'features/health_records/presentation/screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => HealthRecordProvider(),
      child: const HealthMateApp(),
    ),
  );
}

class HealthMateApp extends StatelessWidget {
  const HealthMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HealthMate',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/add': (context) => const AddRecordScreen(),
        '/records': (context) => const HealthRecordsListScreen(),
      },
    );
  }
}
