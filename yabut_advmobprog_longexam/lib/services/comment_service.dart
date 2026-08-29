import 'dart:convert';
import 'package:http/http.dart';

import '../constants.dart';
import '../models/comment.dart';

class CommentService {
  Future<List<Comment>> getComments({int limit = 30, int skip = 0}) async {
    final uri = Uri.parse('$host/comments?limit=$limit&skip=$skip');
    final response = await get(uri, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List commentsJson = data['comments'] ?? [];
      return commentsJson.map((c) => Comment.fromJson(c)).toList();
    } else {
      throw Exception('Failed to load comments: ${response.statusCode}');
    }
  }

  Future<List<Comment>> getCommentsByPostId(
    int postId, {
    int limit = 30,
    int skip = 0,
  }) async {
    final uri = Uri.parse('$host/posts/$postId/comments?limit=$limit&skip=$skip');
    final response = await get(uri, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final List commentsJson = data['comments'] ?? [];
      return commentsJson.map((c) => Comment.fromJson(c)).toList();
    } else {
      throw Exception(
        'Failed to load comments for post $postId: ${response.statusCode}',
      );
    }
  }

  // added a feature where users can add comments to each post enhancement 3
  Future<Comment> addComment({
    required int postId,
    required String body,
    required int userId,
  }) async {
    final uri = Uri.parse('$host/comments/add');
    final response = await post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'body': body,
        'postId': postId,
        'userId': userId,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return Comment.fromJson(data);
    } else {
      throw Exception('Failed to add comment: ${response.statusCode}');
    }
  }

  // added a feature where the like button is clickable and triggers an update of the likes count for enhancement 3
  Future<Comment> updateCommentLikes(int commentId, int likes) async {
    final uri = Uri.parse('$host/comments/$commentId');
    final response = await put(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'likes': likes}),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return Comment.fromJson(data);
    } else {
      throw Exception('Failed to update comment $commentId: ${response.statusCode}');
    }
  }
}