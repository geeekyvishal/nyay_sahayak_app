import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/case_model.dart';
import '../models/grievance_model.dart';
import '../models/e_courts_case_model.dart';
import '../models/report_summary_model.dart';

class ApiService {
  final String _baseUrl = 'http://10.0.2.2:3001/api';

  Future<Case> fetchCaseByFirNumber(String firNumber) async {
    final response = await http.get(Uri.parse('$_baseUrl/cases?firNumber=$firNumber'));
    if (response.statusCode == 200) {
      // Assuming the response body is a single case object
      return Case.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load case');
    }
  }

  Future<void> submitGrievance(Grievance grievance) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/grievances'),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(grievance.toJson()),
    );
    if (response.statusCode != 201) {
      throw Exception('Failed to submit grievance.');
    }
  }

  Future<ECourtsCase> fetchECourtsCase(String cnrNumber) async {
    await Future.delayed(const Duration(seconds: 1));
    if (cnrNumber == 'MPSK030012342025') {
      return ECourtsCase.fromJson(_mockECourtsCaseDetails);
    } else {
      throw Exception('Case with CNR Number $cnrNumber not found.');
    }
  }

  Future<bool> sendAadhaarOtp(String aadhaarNumber) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  Future<bool> verifyAadhaarOtp(String otp) async {
    await Future.delayed(const Duration(seconds: 1));
    return otp == '123456';
  }

  // New method to get all cases for the admin dashboard
  Future<List<Case>> fetchAllCases() async {
    // In a real app, this would be: final response = await http.get(Uri.parse('$_baseUrl/cases'));
    // For now, we return mock data that represents a list of cases.
    await Future.delayed(const Duration(seconds: 1));
    // The actual API might return a list directly, so we map over our mock list.
    return _mockCases.map((c) => Case.fromJson(c)).toList();
  }
  
  // New method to get the report summary
  Future<ReportSummary> fetchReportSummary() async {
     // In a real app, this would be: final response = await http.get(Uri.parse('$_baseUrl/reports/summary'));
    await Future.delayed(const Duration(seconds: 1));
    return ReportSummary.fromJson(_mockReportSummary);
  }
}

// Mock data for new API calls
const List<Map<String, dynamic>> _mockCases = [
  {
    "id": "1", "firNumber": "FIR-MP-SAT-00123", "victimName": "Ramesh Kumar", "incidentDate": "2025-10-10", "district": "Satna", "sectionsApplied": "PoA Act, Sec 3(1)(r)", "status": "Disbursed", "amount": "₹ 4,00,000",
    "timeline": [{"event": "FIR Lodged", "date": "2025-10-10", "user": "Satna Police"}, {"event": "Payment Sanctioned", "date": "2025-10-12", "user": "District Admin"}, {"event": "Amount Disbursed", "date": "2025-10-15", "user": "Treasury Office"}]
  },
  {
    "id": "2", "firNumber": "FIR-MP-REWA-00456", "victimName": "Sita Devi", "incidentDate": "2025-09-22", "district": "Rewa", "sectionsApplied": "PoA Act, Sec 3(1)(w)", "status": "Sanctioned", "amount": "₹ 2,00,000",
    "timeline": [{"event": "FIR Lodged", "date": "2025-09-22", "user": "Rewa Police"}, {"event": "Payment Sanctioned", "date": "2025-10-05", "user": "District Admin"}]
  },
   {
    "id": "3", "firNumber": "FIR-MP-BHOPAL-00789", "victimName": "Arjun Singh", "incidentDate": "2025-10-01", "district": "Bhopal", "sectionsApplied": "PCR Act, Sec 5", "status": "Pending Verification", "amount": "N/A",
    "timeline": [{"event": "FIR Lodged", "date": "2025-10-01", "user": "Bhopal Police"}]
  }
];

const Map<String, dynamic> _mockReportSummary = {
  "totalCases": 152,
  "totalDisbursed": "₹ 2,45,00,000",
  "statusSummary": {
    "Pending": 42, "Sanctioned": 25, "Disbursed": 80, "Rejected": 5
  },
  "monthlySummary": {
    "Jan": 12, "Feb": 15, "Mar": 10, "Apr": 18, "May": 22, "Jun": 14
  }
};

const Map<String, dynamic> _mockECourtsCaseDetails = {
    "cnrNumber": "MPSK030012342025","caseType": "Criminal Case (Special)","filingDate": "2025-10-15","registrationDate": "2025-10-16","caseStatus": "Pending","petitioner": "State of Madhya Pradesh & Ramesh Kumar","respondent": "Arjun Kumar","courtName": "District & Sessions Court, Satna","judge": "Hon'ble Shri A.K. Singh","nextHearingDate": "2025-11-20","purposeOfHearing": "Evidence Examination",
    "history": [{"date": "2025-11-05", "business": "First hearing conducted."}, {"date": "2025-10-16", "business": "Case registered."}],
    "documents": [{"name": "FIR Copy.pdf", "date": "2025-10-15", "size": "1.2 MB"}]
};

