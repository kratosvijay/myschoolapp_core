import 'package:flutter_test/flutter_test.dart';
import 'package:school_core/school_core.dart';

void main() {
  test('School model serialization and deserialization test', () {
    final now = DateTime.now();
    final school = School(
      id: 'test_school_123',
      name: 'St. Mary School',
      address: '123 Main St, New York',
      phone: '555-0199',
      email: 'stmary@example.com',
      isActive: true,
      createdAt: now,
    );

    final map = school.toMap();
    expect(map['id'], 'test_school_123');
    expect(map['name'], 'St. Mary School');
    expect(map['isActive'], true);

    // Reconstruct
    final parsed = School.fromMap(map, 'test_school_123');
    expect(parsed.id, 'test_school_123');
    expect(parsed.name, 'St. Mary School');
    expect(parsed.address, '123 Main St, New York');
  });
}
