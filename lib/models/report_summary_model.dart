class ReportSummary {
  final int totalCases;
  final String totalDisbursed;
  final Map<String, int> statusSummary;
  final Map<String, int> monthlySummary;

  ReportSummary({
    required this.totalCases,
    required this.totalDisbursed,
    required this.statusSummary,
    required this.monthlySummary,
  });

  factory ReportSummary.fromJson(Map<String, dynamic> json) {
    return ReportSummary(
      totalCases: json['totalCases'],
      totalDisbursed: json['totalDisbursed'],
      statusSummary: Map<String, int>.from(json['statusSummary']),
      monthlySummary: Map<String, int>.from(json['monthlySummary']),
    );
  }
}
