class TeacherAssignment {
  final String id;
  final String schoolId;
  final String teacherId; // Reference to teachers.id
  final String classId; // Reference to classes.id
  final String sectionId; // Reference to sections.id
  final String subjectId; // Reference to subjects.id

  TeacherAssignment({
    required this.id,
    required this.schoolId,
    required this.teacherId,
    required this.classId,
    required this.sectionId,
    required this.subjectId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'teacherId': teacherId,
      'classId': classId,
      'sectionId': sectionId,
      'subjectId': subjectId,
    };
  }

  factory TeacherAssignment.fromMap(Map<String, dynamic> map, String docId) {
    return TeacherAssignment(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      teacherId: map['teacherId'] ?? '',
      classId: map['classId'] ?? '',
      sectionId: map['sectionId'] ?? '',
      subjectId: map['subjectId'] ?? '',
    );
  }
}
