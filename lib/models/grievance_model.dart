// This file defines the data structure for a grievance.
// It helps in organizing the data and converting it to JSON for the API call.
class Grievance {
  final String name;
  final String email;
  final String phone;
  final String category;
  final String details;

  Grievance({
    required this.name,
    required this.email,
    required this.phone,
    required this.category,
    required this.details,
  });

  // Converts the Grievance object into a Map, which can then be encoded to JSON.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'category': category,
      'message': details, // Matching the 'message' field from your React backend
      'firNumber': 'N/A', // Sending a default value as it exists in your backend model
    };
  }
}
