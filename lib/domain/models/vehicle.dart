class Vehicle {
  final String id;
  final String schoolId;
  final String vehicleNumber;
  final String driverId; // Reference to users.id (with role='driver')
  final int capacity;
  final String routeId;

  Vehicle({
    required this.id,
    required this.schoolId,
    required this.vehicleNumber,
    required this.driverId,
    required this.capacity,
    required this.routeId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'schoolId': schoolId,
      'vehicleNumber': vehicleNumber,
      'driverId': driverId,
      'capacity': capacity,
      'routeId': routeId,
    };
  }

  factory Vehicle.fromMap(Map<String, dynamic> map, String docId) {
    return Vehicle(
      id: docId,
      schoolId: map['schoolId'] ?? '',
      vehicleNumber: map['vehicleNumber'] ?? '',
      driverId: map['driverId'] ?? '',
      capacity: map['capacity'] ?? 0,
      routeId: map['routeId'] ?? '',
    );
  }
}
