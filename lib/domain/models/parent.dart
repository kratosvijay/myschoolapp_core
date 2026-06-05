class Parent {
  final String id; // Document ID == User UID
  final String schoolId;
  final String fatherName;
  final String motherName;
  final String primaryPhone;
  final String parentCode;
  final String email;
  final List<String> studentIds;

  Parent({
    required this.id,
    required this.schoolId,
    required this.fatherName,
    required this.motherName,
    required this.primaryPhone,
    required this.parentCode,
    required this.email,
    required this.studentIds,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'fatherName': fatherName,
      'motherName': motherName,
      'primaryPhone': primaryPhone,
      'parentCode': parentCode,
      'email': email,
      'studentIds': studentIds,
    };
  }

  factory Parent.fromMap(Map<String, dynamic> map, String docId) {
    return Parent(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      fatherName: map['fatherName'] ?? '',
      motherName: map['motherName'] ?? '',
      primaryPhone: map['primaryPhone'] ?? '',
      parentCode: map['parentCode'] ?? '',
      email: map['email'] ?? '',
      studentIds: List<String>.from(map['studentIds'] ?? []),
    );
  }
}
