import 'package:flutter/material.dart';
import '../api/api_service.dart';
import '../models/case_model.dart';

class TrackApplicationScreen extends StatefulWidget {
  const TrackApplicationScreen({super.key});

  @override
  State<TrackApplicationScreen> createState() => _TrackApplicationScreenState();
}

class _TrackApplicationScreenState extends State<TrackApplicationScreen> {
  final _firController = TextEditingController();
  final ApiService _apiService = ApiService();

  // State variables to manage the UI
  Case? _caseResult;
  bool _isLoading = false;
  String? _error;

  // Function to handle the "Track" button press
  Future<void> _trackCase() async {
    if (_firController.text.isEmpty) return;

    setState(() {
      _isLoading = true;
      _error = null;
      _caseResult = null;
    });

    try {
      final result = await _apiService.fetchCaseByFirNumber(_firController.text);
      setState(() {
        _caseResult = result;
      });
    } catch (e) {
      setState(() {
        _error = 'Case not found. Please check the FIR Number and try again.';
      });
    } finally {
      // Ensure the loading indicator is turned off
       if(mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _firController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Application Status'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Enter your FIR Number to check the real-time status of your relief application.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 24),
            // Search Input and Button
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _firController,
                    decoration: const InputDecoration(
                      labelText: 'e.g., FIR-MP-SAT-00123',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _isLoading ? null : _trackCase,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.search),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Display Area for results, loading, or error
            _buildResultArea(),
          ],
        ),
      ),
    );
  }

  // Helper widget to decide what to show in the result area
  Widget _buildResultArea() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Card(
        color: Colors.red[50],
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            _error!,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.red[700], fontSize: 16),
          ),
        ),
      );
    }
    if (_caseResult != null) {
      return _buildCaseDetails(_caseResult!);
    }
    // Show nothing if there's no action yet
    return const SizedBox.shrink();
  }

  // Helper widget to display the fetched case details
  Widget _buildCaseDetails(Case caseData) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Status for FIR: ${caseData.firNumber}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 24),
            _buildDetailRow('Victim Name:', caseData.victimName),
            _buildDetailRow('Current Status:', caseData.status),
            const SizedBox(height: 16),
            const Text(
              'Timeline',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...caseData.timeline.map((item) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.check_circle_outline, color: Colors.green),
              title: Text(item.event),
              subtitle: Text('${item.date} by ${item.user}'),
            )),
          ],
        ),
      ),
    );
  }

  // Helper for consistent styling of detail rows
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

