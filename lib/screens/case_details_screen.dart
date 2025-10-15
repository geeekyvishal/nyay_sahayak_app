import 'package:flutter/material.dart';
import '../models/case_model.dart';

class CaseDetailsScreen extends StatelessWidget {
  final Case caseItem;

  const CaseDetailsScreen({super.key, required this.caseItem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Details: ${caseItem.firNumber}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow('Victim Name:', caseItem.victimName),
                _buildDetailRow('District:', caseItem.district),
                _buildDetailRow('Incident Date:', caseItem.incidentDate),
                _buildDetailRow('Sections Applied:', caseItem.sectionsApplied),
                _buildDetailRow('Relief Amount:', caseItem.amount),
                _buildDetailRow('Status:', caseItem.status, isStatus: true),
                const Divider(height: 32, thickness: 1),
                const Text(
                  'Case Timeline',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                // Build the timeline from the case data
                ...caseItem.timeline.map((event) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.check_circle, color: Colors.green),
                      title: Text(event.event, style: const TextStyle(fontWeight: FontWeight.w500)),
                      subtitle: Text('${event.date} by ${event.user}'),
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // A helper widget to create consistently styled rows of information.
  Widget _buildDetailRow(String label, String value, {bool isStatus = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16, color: Colors.black54)),
          if (isStatus)
            // If the detail is a status, display it in a colored Chip.
            Chip(
              label: Text(value),
              backgroundColor: _getStatusColor(value),
              labelStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              padding: const EdgeInsets.symmetric(horizontal: 8),
            )
          else
            // Otherwise, just display it as bold text.
            Flexible(
              child: Text(
                value,
                textAlign: TextAlign.end,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
        ],
      ),
    );
  }

  // A helper function to return a specific color based on the case status string.
  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending Verification':
        return Colors.orange.shade700;
      case 'Sanctioned':
        return Colors.blue.shade700;
      case 'Disbursed':
        return Colors.green.shade700;
      case 'Rejected':
        return Colors.red.shade700;
      default:
        return Colors.grey.shade700;
    }
  }
}

