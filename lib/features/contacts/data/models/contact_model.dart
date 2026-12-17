class ContactModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String image;

  ContactModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.image,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) {

    return ContactModel(
      id: json['id'] ?? 0,
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      image: json['image'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phone': phone,
      'image': image,
    };
  }

  String get fullName => '$firstName $lastName';
}