import 'package:cloud_firestore/cloud_firestore.dart';

class Homework {
  final String id;
  final String schoolId;
  final String classId;
  final String sectionId;
  final String subjectId;
  final String teacherId;
  final String title;
  final String description;
  final List<Map<String, dynamic>> attachments; // e.g., { 'type': 'pdf' | 'image', 'url': '...' }
  final DateTime dueDate;
  final DateTime createdAt;

  Homework({
    required this.id,
    required this.schoolId,
    required this.classId,
    required this.sectionId,
    required this.subjectId,
    required this.teacherId,
    required this.title,
    required this.description,
    required this.attachments,
    required this.dueDate,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'classId': classId,
      'sectionId': sectionId,
      'subjectId': subjectId,
      'teacherId': teacherId,
      'title': title,
      'description': description,
      'attachments': attachments,
      'dueDate': Timestamp.fromDate(dueDate),
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory Homework.fromMap(Map<String, dynamic> map, String docId) {
    return Homework(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      subjectId: map['subjectId'] ?? '',
      teacherId: map['teacherId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      attachments: List<Map<String, dynamic>>.from(
        (map['attachments'] as List?)?.map((e) => Map<String, dynamic>.from(e)) ?? [],
      ),
      dueDate: (map['dueDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
