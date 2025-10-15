import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/track_application_screen.dart';
import 'screens/file_grievance_screen.dart';
import 'screens/e_courts_integration_screen.dart';
import 'screens/link_aadhaar_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nyay Sahayak',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/track-application': (context) => const TrackApplicationScreen(),
        '/file-grievance': (context) => const FileGrievanceScreen(),
        '/ecourts-search':(context) => const ECourtsIntegrationScreen(),
        '/link-aadhaar': (context) => const LinkAadhaarScreen(),
      },
    );
  }
}

