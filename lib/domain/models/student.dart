import 'package:cloud_firestore/cloud_firestore.dart';

class Student {
  final String id;
  final String schoolId;
  final String admissionNumber;
  final String name;
  final String classId;
  final String sectionId;
  final String parentId; // Links to Parent UID
  final String gender;
  final DateTime dob;
  final String bloodGroup;
  final Map<String, dynamic> medicalInfo; // Allergies, chronic illnesses, medications
  final List<Map<String, dynamic>> documents; // List of { 'title': String, 'url': String }
  final List<Map<String, dynamic>> timeline; // List of { 'title': String, 'description': String, 'timestamp': Timestamp }
  final bool isActive;

  Student({
    required this.id,
    required this.schoolId,
    required this.admissionNumber,
    required this.name,
    required this.classId,
    required this.sectionId,
    required this.parentId,
    required this.gender,
    required this.dob,
    required this.bloodGroup,
    required this.medicalInfo,
    required this.documents,
    required this.timeline,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'admissionNumber': admissionNumber,
      'name': name,
      'classId': classId,
      'sectionId': sectionId,
      'parentId': parentId,
      'gender': gender,
      'dob': Timestamp.fromDate(dob),
      'bloodGroup': bloodGroup,
      'medicalInfo': medicalInfo,
      'documents': documents,
      'timeline': timeline,
      'isActive': isActive,
    };
  }

  factory Student.fromMap(Map<String, dynamic> map, String docId) {
    return Student(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      admissionNumber: map['admissionNumber'] ?? '',
      name: map['name'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      parentId: map['parentId'] ?? '',
      gender: map['gender'] ?? '',
      dob: (map['dob'] as Timestamp?)?.toDate() ?? DateTime.now(),
      bloodGroup: map['bloodGroup'] ?? '',
      medicalInfo: Map<String, dynamic>.from(map['medicalInfo'] ?? {}),
      documents: List<Map<String, dynamic>>.from(
        (map['documents'] as List?)?.map((e) => Map<String, dynamic>.from(e)) ?? [],
      ),
      timeline: List<Map<String, dynamic>>.from(
        (map['timeline'] as List?)?.map((e) => Map<String, dynamic>.from(e)) ?? [],
      ),
      isActive: map['isActive'] ?? true,
    );
  }
}
