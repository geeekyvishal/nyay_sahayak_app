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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailCard(
              'Victim Information',
              children: [
                _buildDetailRow('Name:', caseItem.victimName),
                _buildDetailRow('District:', caseItem.district),
              ],
            ),
            const SizedBox(height: 16),
            _buildDetailCard(
              'Incident Details',
              children: [
                _buildDetailRow('Incident Date:', caseItem.incidentDate),
                _buildDetailRow('Sections Applied:', caseItem.sectionsApplied),
              ],
            ),
             const SizedBox(height: 16),
            _buildDetailCard(
              'Case Timeline',
              children: [
                ...caseItem.timeline.map((item) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.check_circle, color: Colors.green),
                  title: Text(item.event),
                   subtitle: Text('${item.date} by ${item.user}'),
                )),
              ]
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard(String title, {required List<Widget> children}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Flexible(child: Text(value, style: const TextStyle(fontWeight: FontWeight.bold), textAlign: TextAlign.end,)),
        ],
      ),
    );
  }
}
