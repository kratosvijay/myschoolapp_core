class Teacher {
  final String id; // Document ID == User UID
  final String schoolId;
  final String employeeId;
  final String qualification;
  final List<String> specialization;
  final bool isActive;

  Teacher({
    required this.id,
    required this.schoolId,
    required this.employeeId,
    required this.qualification,
    required this.specialization,
    this.isActive = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'employeeId': employeeId,
      'qualification': qualification,
      'specialization': specialization,
      'isActive': isActive,
    };
  }

  factory Teacher.fromMap(Map<String, dynamic> map, String docId) {
    return Teacher(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      employeeId: map['employeeId'] ?? '',
      qualification: map['qualification'] ?? '',
      specialization: List<String>.from(map['specialization'] ?? []),
      isActive: map['isActive'] ?? true,
    );
  }
}
