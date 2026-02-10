import 'dart:convert';
import 'package:dashly/models/user_profile%20.dart';
import 'package:http/http.dart' as http;

class UserService {
  // List of local asset images
  final List<String> assetImages = [
    'assets/girl1.jpg',
    'assets/girl2.jpg',
    'assets/girl3.jpg',
    'assets/girl4.jpg',
    'assets/girl5.jpg',
    'assets/girl6.jpg',
    'assets/girl7.jpg',
    'assets/girl8.jpg',
    'assets/girl9.jpg',
    'assets/girl10.jpg',
  ];

  Future<List<UserProfile>> fetchUsers() async {
    print('FETCH USERS CALLED');

    final response = await http.get(
      Uri.parse('https://fakerapi.it/api/v1/users?_quantity=20'),
    );

    print('STATUS CODE: ${response.statusCode}');
    print(response.body);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['data'] ?? [];

      return results.asMap().entries.map((entry) {
        final index = entry.key;
        final e = entry.value;

        // Cycle through asset images if more than 10 users
        final imageAsset = assetImages[index % assetImages.length];

        return UserProfile(
          firstName: e['firstname'] ?? 'First',
          lastName: e['lastname'] ?? 'Last',
          email: e['email'] ?? 'example@mail.com',
          phone: e['phone'] ?? '000-000-0000',
          thumbnail: imageAsset,
          image: imageAsset,
          city: e['address']?['city'] ?? 'Unknown City',
          country: e['address']?['country'] ?? 'Unknown Country',
        );
      }).toList();
    } else {
      throw Exception('Failed to fetch users');
    }
  }
}
