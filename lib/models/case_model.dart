class Case {
  final String id;
  final String firNumber;
  final String victimName;
  final String incidentDate;
  final String district; // Added this field
  final String sectionsApplied; // Added this field
  final String status;
  final String amount;
  final List<TimelineEvent> timeline;

  Case({
    required this.id,
    required this.firNumber,
    required this.victimName,
    required this.incidentDate,
    required this.district, // Added this field
    required this.sectionsApplied, // Added this field
    required this.status,
    required this.amount,
    required this.timeline,
  });

  factory Case.fromJson(Map<String, dynamic> json) {
    var timelineFromJson = json['timeline'] as List;
    List<TimelineEvent> timelineList =
        timelineFromJson.map((i) => TimelineEvent.fromJson(i)).toList();

    return Case(
      id: json['id'],
      firNumber: json['firNumber'],
      victimName: json['victimName'],
      incidentDate: json['incidentDate'],
      district: json['district'] ?? 'N/A', // Handle if data is missing
      sectionsApplied: json['sectionsApplied'] ?? 'N/A', // Handle if data is missing
      status: json['status'],
      amount: json['amount'],
      timeline: timelineList,
    );
  }
}

class TimelineEvent {
  final String event;
  final String date;
  final String user;

  TimelineEvent({
    required this.event,
    required this.date,
    required this.user,
  });

  factory TimelineEvent.fromJson(Map<String, dynamic> json) {
    return TimelineEvent(
      event: json['event'],
      date: json['date'],
      user: json['user'],
    );
  }
}

