import 'dart:convert';
import 'package:http/http.dart';

import '../constants.dart';
import '../models/post.dart';

class PostService {
  Future<List<Post>> getPosts({int limit = 30, int skip = 0}) async {
    final uri = Uri.parse('$host/posts?limit=$limit&skip=$skip');
    final response = await get(uri, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List postsJson = data['posts'] ?? [];
      return postsJson.map((p) => Post.fromJson(p)).toList();
    } else {
      throw Exception('Failed to load posts: ${response.statusCode}');
    }
  }

  // made get /posts/user/{userId}, used by ProfileScreen to render only the logged-in user's own posts for enhancement 2
  Future<List<Post>> getPostsByUserId(
    int userId, {
    int limit = 30,
    int skip = 0,
  }) async {
    final uri = Uri.parse('$host/posts/user/$userId?limit=$limit&skip=$skip');
    final response = await get(uri, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List postsJson = data['posts'] ?? [];
      return postsJson.map((p) => Post.fromJson(p)).toList();
    } else {
      throw Exception(
        'Failed to load posts for user $userId: ${response.statusCode}',
      );
    }
  }

  Future<Post> getPostById(int id) async {
    final uri = Uri.parse('$host/posts/$id');
    final response = await get(uri, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return Post.fromJson(data);
    } else {
      throw Exception('Failed to load post $id: ${response.statusCode}');
    }
  }
}