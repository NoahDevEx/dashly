import 'dart:convert';
import 'package:dashly/models/user_profile%20.dart';
import 'package:http/http.dart' as http;

class UserService {
  Future<List<UserProfile>> fetchUsers() async {
    final response = await http.get(
      Uri.parse('https://randomuser.me/api/?results=20'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List results = data['results'];
      return results.map((e) => UserProfile.fromJson(e)).toList();
    } else {
      throw Exception('Failed to fetch users');
    }
  }
}
