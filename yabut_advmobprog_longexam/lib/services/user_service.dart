import 'dart:convert';
import 'package:http/http.dart';

import '../constants.dart';
import '../models/user.dart';

class UserService {
  Future<List<User>> getUsers({int limit = 30, int skip = 0}) async {
    final uri = Uri.parse('$host/users?limit=$limit&skip=$skip');
    final response = await get(uri, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List usersJson = data['users'] ?? [];
      return usersJson.map((u) => User.fromJson(u)).toList();
    } else {
      throw Exception('Failed to load users: ${response.statusCode}');
    }
  }

  Future<User> getUserById(int id) async {
    final uri = Uri.parse('$host/users/$id');
    final response = await get(uri, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return User.fromJson(data);
    } else {
      throw Exception('Failed to load user $id: ${response.statusCode}');
    }
  }
}