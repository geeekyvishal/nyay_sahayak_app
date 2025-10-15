import 'package:flutter/material.dart';

// A simple data model for our navigation items to keep the code clean.
class NavItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;

  NavItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
  });
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lists of navigation items for different sections.
    final List<NavItem> publicServices = [
      NavItem(title: 'Track Application', subtitle: 'Check the status of your case', icon: Icons.search, route: '/track-application'),
      NavItem(title: 'File Grievance', subtitle: 'Report an issue or feedback', icon: Icons.edit_note, route: '/file-grievance'),
      NavItem(title: 'eCourts Search', subtitle: 'Find case data by CNR number', icon: Icons.gavel, route: '/ecourts-integration'),
      NavItem(title: 'Link Aadhaar', subtitle: 'For Direct Benefit Transfer', icon: Icons.fingerprint, route: '/link-aadhaar'),
    ];

    final List<NavItem> officialServices = [
      NavItem(title: 'Manage Cases', subtitle: 'View and update all cases', icon: Icons.cases, route: '/manage-cases'),
      NavItem(title: 'View Reports', subtitle: 'Check scheme performance', icon: Icons.bar_chart, route: '/reports'),
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Nyay Sahayak', style: TextStyle(fontWeight: FontWeight.bold)),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/scales_of_justice.png',
                    fit: BoxFit.cover,
                  ),
                  // Add a gradient overlay for better text visibility and modern look
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // A SliverList allows us to have scrolling content below the app bar.
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Public Services',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo),
                    ),
                    const SizedBox(height: 16),
                    _buildNavGrid(context, publicServices),
                    const SizedBox(height: 32),
                    const Text(
                      'For Officials',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.indigo),
                    ),
                    const SizedBox(height: 16),
                    _buildNavGrid(context, officialServices),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  // Helper widget to build the grid of navigation cards.
  Widget _buildNavGrid(BuildContext context, List<NavItem> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // The outer list scrolls, not the grid.
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 cards per row
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.1, // Adjust card shape
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildNavCard(
          context,
          title: item.title,
          subtitle: item.subtitle,
          icon: item.icon,
          onTap: () => Navigator.pushNamed(context, item.route),
        );
      },
    );
  }

  // Helper widget for creating a single, styled navigation card.
  Widget _buildNavCard(BuildContext context, {required String title, required String subtitle, required IconData icon, required VoidCallback onTap}) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 40, color: Colors.indigo),
              const SizedBox(height: 16),
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
            ],
          ),
        ),
      ),
    );
  }
}

