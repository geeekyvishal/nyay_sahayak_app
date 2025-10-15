import 'package:flutter/material.dart';
import '../api/api_service.dart';
import '../models/case_model.dart';
import 'case_details_screen.dart';

class ManageCasesScreen extends StatefulWidget {
  const ManageCasesScreen({super.key});

  @override
  State<ManageCasesScreen> createState() => _ManageCasesScreenState();
}

class _ManageCasesScreenState extends State<ManageCasesScreen> {
  late Future<List<Case>> _casesFuture;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _casesFuture = _apiService.fetchAllCases();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Cases'),
      ),
      body: FutureBuilder<List<Case>>(
        future: _casesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No cases found.'));
          }

          final cases = snapshot.data!;
          return ListView.builder(
            itemCount: cases.length,
            itemBuilder: (context, index) {
              final caseItem = cases[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(caseItem.victimName),
                  subtitle: Text('FIR: ${caseItem.firNumber}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CaseDetailsScreen(caseItem: caseItem),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
