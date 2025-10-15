import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../api/api_service.dart';
import '../models/report_summary_model.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  late Future<ReportSummary> _summaryFuture;
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _summaryFuture = _apiService.fetchReportSummary();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Performance Reports'),
      ),
      body: FutureBuilder<ReportSummary>(
        future: _summaryFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error loading reports: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: Text('No report data available.'));
          }

          final summary = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildKpiCard('Total Cases', summary.totalCases.toString(), Icons.folder_copy, Colors.blue),
                const SizedBox(height: 16),
                _buildKpiCard('Total Disbursed', summary.totalDisbursed, Icons.currency_rupee, Colors.green),
                const SizedBox(height: 24),
                _buildChartCard('Cases by Status', _buildPieChart(summary.statusSummary)),
                const SizedBox(height: 16),
                _buildChartCard('Monthly Registrations', _buildBarChart(summary.monthlySummary)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildKpiCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.black54, fontSize: 16)),
                Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartCard(String title, Widget chart) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            SizedBox(height: 200, child: chart),
          ],
        ),
      ),
    );
  }

  Widget _buildPieChart(Map<String, int> data) {
    final colors = [Colors.amber, Colors.lightBlue, Colors.green, Colors.red];
    int i = 0;
    final sections = data.entries.map((entry) {
      final color = colors[i++ % colors.length];
      return PieChartSectionData(
        color: color,
        value: entry.value.toDouble(),
        title: '${entry.value}',
        radius: 80,
        titleStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
      );
    }).toList();

    return PieChart(PieChartData(sections: sections, centerSpaceRadius: 0));
  }

  // This entire method has been rewritten for fl_chart v0.68.0
  Widget _buildBarChart(Map<String, int> data) {
    final barGroups = data.entries.map((entry) {
      final index = data.keys.toList().indexOf(entry.key);
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: entry.value.toDouble(), // Correct parameter name is 'toY'
            color: Colors.indigo,
            width: 20,
            borderRadius: BorderRadius.zero,
          ),
        ],
      );
    }).toList();

    // Corrected function for bottom titles widget
    Widget getBottomTitles(double value, TitleMeta meta) {
      const style = TextStyle(fontSize: 10);
      String text;
      try {
        text = data.keys.toList()[value.toInt()].substring(0, 3);
      } catch (e) {
        text = '';
      }
      return SideTitleWidget(
        axisSide: meta.axisSide,
        space: 4,
        child: Text(text, style: style),
      );
    }

    return BarChart(
      BarChartData(
        barGroups: barGroups,
        // Corrected TitlesData structure
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles( // Titles must be wrapped in AxisTitles
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: getBottomTitles, // Correct parameter name
            ),
          ),
          // Correct structure for other titles
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        gridData: const FlGridData(show: false),
      ),
    );
  }
}

