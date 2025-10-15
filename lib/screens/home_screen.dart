import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nyay Sahayak'),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Full-width banner image
          Image.asset(
            'assets/scales_of_justice.png',
            fit: BoxFit.cover, // Ensures the image covers the width
            height: 180,
          ),
          // Scrollable area for the rest of the content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Welcome to Nyay Sahayak',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your digital assistant for the PCR & PoA Acts.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  const SizedBox(height: 24),

                  // --- Public Services Section ---
                  const Text(
                    'Public Services',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
                  ),
                  const Divider(),
                  const SizedBox(height: 8),
                  _buildNavButton(
                    context,
                    icon: Icons.search,
                    label: 'Track Application Status',
                    route: '/track-application',
                  ),
                  _buildNavButton(
                    context,
                    icon: Icons.edit_note,
                    label: 'File a Grievance',
                    route: '/file-grievance',
                  ),
                   _buildNavButton(
                    context,
                    icon: Icons.gavel,
                    label: 'eCourts Integration',
                    route: '/ecourts-integration',
                  ),
                  _buildNavButton(
                    context,
                    icon: Icons.fingerprint,
                    label: 'Link Aadhaar for DBT',
                    route: '/link-aadhaar',
                  ),

                  const SizedBox(height: 32),

                  // --- Official Dashboard Section ---
                  const Text(
                    'For Officials',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo),
                  ),
                   const Divider(),
                  const SizedBox(height: 8),
                   _buildNavButton(
                    context,
                    icon: Icons.cases, // Corrected from Icons.folder_managed
                    label: 'Manage Cases',
                    route: '/manage-cases',
                  ),
                   _buildNavButton(
                    context,
                    icon: Icons.bar_chart,
                    label: 'View Reports',
                    route: '/reports',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget to create consistently styled navigation buttons
  Widget _buildNavButton(BuildContext context, {required IconData icon, required String label, required String route}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(label),
        onPressed: () {
          Navigator.pushNamed(context, route);
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          textStyle: const TextStyle(fontSize: 18),
          foregroundColor: Colors.white,
          backgroundColor: Colors.indigo,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

