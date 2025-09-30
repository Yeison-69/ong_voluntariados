class Volunteer {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String skills;
  final String availability;
  final DateTime registrationDate;
  final String? imageUrl;

  Volunteer({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.skills,
    required this.availability,
    required this.registrationDate,
    this.imageUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'skills': skills,
      'availability': availability,
      'registrationDate': registrationDate.toIso8601String(),
      'imageUrl': imageUrl,
    };
  }

  factory Volunteer.fromJson(Map<String, dynamic> json) {
    return Volunteer(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      skills: json['skills'],
      availability: json['availability'],
      registrationDate: DateTime.parse(json['registrationDate']),
      imageUrl: json['imageUrl'],
    );
  }
}