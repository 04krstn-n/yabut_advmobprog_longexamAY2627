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
}