class Employee {
  final int? id;
  final String name;
  final String address;
  final String contactNumber;
  final String landmark;
  final String? otherDetails;

  Employee({
    this.id,
    required this.name,
    required this.address,
    required this.contactNumber,
    required this.landmark,
    this.otherDetails,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'address': address,
      'contactNumber': contactNumber,
      'landmark': landmark,
      'otherDetails': otherDetails,
    };
  }

  factory Employee.fromMap(Map<String, dynamic> map) {
    return Employee(
      id: map['id'],
      name: map['name'],
      address: map['address'],
      contactNumber: map['contactNumber'],
      landmark: map['landmark'],
      otherDetails: map['otherDetails'],
    );
  }
}
