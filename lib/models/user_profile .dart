class UserProfile {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String thumbnail;
  final String image;
  final String city;
  final String country;

  UserProfile({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.thumbnail,
    required this.image,
    required this.city,
    required this.country,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      firstName: json['name']['first'],
      lastName: json['name']['last'],
      email: json['email'],
      phone: json['phone'],
      thumbnail: json['picture']['thumbnail'],
      image: json['picture']['large'],
      city: json['location']['city'],
      country: json['location']['country'],
    );
  }

  String get fullName => '$firstName $lastName';
  String get shortDescription => '$city, $country';
}
