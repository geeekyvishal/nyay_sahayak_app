import 'package:flutter/material.dart';
import '../api/api_service.dart';
import '../models/e_courts_case_model.dart';

class ECourtsIntegrationScreen extends StatefulWidget {
  const ECourtsIntegrationScreen({super.key});

  @override
  _ECourtsIntegrationScreenState createState() => _ECourtsIntegrationScreenState();
}

class _ECourtsIntegrationScreenState extends State<ECourtsIntegrationScreen> {
  final _cnrController = TextEditingController(text: 'MPSK030012342025');
  final ApiService _apiService = ApiService();

  ECourtsCase? _caseDetails;
  bool _isLoading = false;
  String? _error;

  Future<void> _searchCase() async {
    if (_cnrController.text.isEmpty) return;
    setState(() {
      _isLoading = true;
      _error = null;
      _caseDetails = null;
    });

    try {
      final result = await _apiService.fetchECourtsCase(_cnrController.text);
      setState(() {
        _caseDetails = result;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
       if(mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('eCourts Case Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cnrController,
              decoration: const InputDecoration(
                labelText: 'Enter 16-digit CNR Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _searchCase,
              child: _isLoading ? const CircularProgressIndicator() : const Text('Search Case'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _buildResultArea(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultArea() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(child: Text('Error: $_error', style: const TextStyle(color: Colors.red)));
    }
    if (_caseDetails != null) {
      return _buildCaseDetailsTabs(_caseDetails!);
    }
    return const Center(child: Text('Enter a CNR number to search.'));
  }

  Widget _buildCaseDetailsTabs(ECourtsCase caseData) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          TabBar(
            tabs: const [
              Tab(text: 'Details'),
              Tab(text: 'History'),
              Tab(text: 'Documents'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildDetailsView(caseData),
                _buildHistoryView(caseData.history),
                _buildDocumentsView(caseData.documents),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsView(ECourtsCase data) {
    return ListView(
      children: [
        ListTile(title: Text('CNR Number: ${data.cnrNumber}')),
        ListTile(title: Text('Court: ${data.courtName}')),
         ListTile(title: Text('Judge: ${data.judge}')),
        ListTile(title: Text('Petitioner: ${data.petitioner}')),
        ListTile(title: Text('Respondent: ${data.respondent}')),
        ListTile(title: Text('Next Hearing: ${data.nextHearingDate}')),
      ],
    );
  }

  Widget _buildHistoryView(List<CaseHistoryItem> history) {
    return ListView.builder(
      itemCount: history.length,
      itemBuilder: (context, index) {
        final item = history[index];
        return ListTile(
          title: Text(item.business),
          subtitle: Text(item.date),
        );
      },
    );
  }

  Widget _buildDocumentsView(List<CaseDocument> documents) {
    return ListView.builder(
      itemCount: documents.length,
      itemBuilder: (context, index) {
        final doc = documents[index];
        return ListTile(
          leading: const Icon(Icons.description),
          title: Text(doc.name),
          subtitle: Text('${doc.date} - ${doc.size}'),
          trailing: const Icon(Icons.download),
        );
      },
    );
  }
}
