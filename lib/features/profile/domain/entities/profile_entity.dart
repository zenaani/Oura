class AddressEntity {
  final String city;
  final String country;

  const AddressEntity({required this.city, required this.country});
  
  String get displayLocation => '$city, $country';
}

class ProfileEntity {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String image;
  final int age;
  final String gender;
  final AddressEntity address;

  const ProfileEntity({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.image,
    required this.age,
    required this.gender,
    required this.address,
  });
  
  String get fullName => '$firstName $lastName';
}