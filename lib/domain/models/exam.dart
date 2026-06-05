import 'package:cloud_firestore/cloud_firestore.dart';

class Exam {
  final String id;
  final String schoolId;
  final String name; // e.g. "Quarterly", "Half Yearly", "Annual"
  final DateTime startDate;
  final DateTime endDate;

  Exam({
    required this.id,
    required this.schoolId,
    required this.name,
    required this.startDate,
    required this.endDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'name': name,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
    };
  }

  factory Exam.fromMap(Map<String, dynamic> map, String docId) {
    return Exam(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      name: map['name'] ?? '',
      startDate: (map['startDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endDate: (map['endDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
