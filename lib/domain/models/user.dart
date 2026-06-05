import 'package:cloud_firestore/cloud_firestore.dart';

enum UserRole {
  superAdmin,
  admin,
  principal,
  vicePrincipal,
  officeStaff,
  teacher,
  driver,
  gateKeeper,
  parent;

  String get value {
    switch (this) {
      case UserRole.superAdmin: return 'super_admin';
      case UserRole.admin: return 'admin';
      case UserRole.principal: return 'principal';
      case UserRole.vicePrincipal: return 'vice_principal';
      case UserRole.officeStaff: return 'office_staff';
      case UserRole.teacher: return 'teacher';
      case UserRole.driver: return 'driver';
      case UserRole.gateKeeper: return 'gate_keeper';
      case UserRole.parent: return 'parent';
    }
  }

  static UserRole fromValue(String val) {
    return UserRole.values.firstWhere(
      (e) => e.value == val,
      orElse: () => UserRole.parent,
    );
  }
}

class UserModel {
  final String id;
  final String schoolId;
  final String email;
  final String name;
  final UserRole role;
  final String phone;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.schoolId,
    required this.email,
    required this.name,
    required this.role,
    required this.phone,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'email': email,
      'name': name,
      'role': role.value,
      'phone': phone,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map, String docId) {
    return UserModel(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      role: UserRole.fromValue(map['role'] ?? ''),
      phone: map['phone'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
