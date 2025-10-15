import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/track_application_screen.dart';
import 'screens/file_grievance_screen.dart';
import 'screens/e_courts_integration_screen.dart';
import 'screens/link_aadhaar_screen.dart';
import 'screens/manage_cases_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/case_details_screen.dart'; // Import the new screen
import 'models/case_model.dart'; // Import the Case model

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nyay Sahayak',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
      ),
      // The initial route is what the app will show on startup.
      initialRoute: '/',
      // The routes table defines the available pages in the app.
      routes: {
        '/': (context) => const HomeScreen(),
        '/track-application': (context) => const TrackApplicationScreen(),
        '/file-grievance': (context) => const FileGrievanceScreen(),
        '/ecourts-integration': (context) => const ECourtsIntegrationScreen(),
        '/link-aadhaar': (context) => const LinkAadhaarScreen(),
        // Add the new routes for the admin dashboard
        '/manage-cases': (context) => const ManageCasesScreen(),
        '/reports': (context) => const ReportsScreen(),
      },
      // onGenerateRoute is used for handling dynamic routes,
      // like when we need to pass an argument (e.g., a Case object) to the next screen.
      onGenerateRoute: (settings) {
        if (settings.name == '/case-details') {
          // Extract the Case object from the arguments passed during navigation.
          final Case caseItem = settings.arguments as Case;
          return MaterialPageRoute(
            builder: (context) {
              // Pass the extracted Case object to the CaseDetailsScreen.
              return CaseDetailsScreen(caseItem: caseItem);
            },
          );
        }
        // If the route is not '/case-details', return null to let other routing mechanisms handle it.
        return null;
      },
    );
  }
}

