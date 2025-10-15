import 'dart:convert';

// Data model for the main eCourts case details
class ECourtsCase {
  final String cnrNumber;
  final String caseType;
  final String filingDate;
  final String registrationDate;
  final String caseStatus;
  final String petitioner;
  final String respondent;
  final String courtName;
  final String judge;
  final String nextHearingDate;
  final String purposeOfHearing;
  final List<CaseHistoryItem> history;
  final List<CaseDocument> documents;

  ECourtsCase({
    required this.cnrNumber,
    required this.caseType,
    required this.filingDate,
    required this.registrationDate,
    required this.caseStatus,
    required this.petitioner,
    required this.respondent,
    required this.courtName,
    required this.judge,
    required this.nextHearingDate,
    required this.purposeOfHearing,
    required this.history,
    required this.documents,
  });

  factory ECourtsCase.fromJson(Map<String, dynamic> json) {
    return ECourtsCase(
      cnrNumber: json['cnrNumber'],
      caseType: json['caseType'],
      filingDate: json['filingDate'],
      registrationDate: json['registrationDate'],
      caseStatus: json['caseStatus'],
      petitioner: json['petitioner'],
      respondent: json['respondent'],
      courtName: json['courtName'],
      judge: json['judge'],
      nextHearingDate: json['nextHearingDate'],
      purposeOfHearing: json['purposeOfHearing'],
      history: (json['history'] as List)
          .map((item) => CaseHistoryItem.fromJson(item))
          .toList(),
      documents: (json['documents'] as List)
          .map((item) => CaseDocument.fromJson(item))
          .toList(),
    );
  }
}

// Data model for a single history event
class CaseHistoryItem {
  final String date;
  final String business;

  CaseHistoryItem({required this.date, required this.business});

  factory CaseHistoryItem.fromJson(Map<String, dynamic> json) {
    return CaseHistoryItem(
      date: json['date'],
      business: json['business'],
    );
  }
}

// Data model for a case document
class CaseDocument {
  final String name;
  final String date;
  final String size;

  CaseDocument({required this.name, required this.date, required this.size});

  factory CaseDocument.fromJson(Map<String, dynamic> json) {
    return CaseDocument(
      name: json['name'],
      date: json['date'],
      size: json['size'],
    );
  }
}
