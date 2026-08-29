class Comment {
  final int id;
  final int postId;
  final String body;
  final int likes;
  final int userId;
  final String username;

  Comment({
    required this.id,
    required this.postId,
    required this.body,
    required this.likes,
    required this.userId,
    required this.username,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>?;

    return Comment(
      id: json['id'] ?? 0,
      postId: json['postId'] ?? json['post_id'] ?? 0,
      body: json['body'] ?? '',
      likes: (json['likes'] as num?)?.toInt() ?? 0,
      userId: user?['id'] ?? json['userId'] ?? json['user_id'] ?? 0,
      username: user?['username'] ?? json['username'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'postId': postId,
      'body': body,
      'likes': likes,
      'user': {
        'id': userId,
        'username': username,
      },
    };
  }

  // added a feature that lets detail screen produce an updated copy of a comment whether there is new comments or likes for enhancement 3
  Comment copyWith({int? likes}) {
    return Comment(
      id: id,
      postId: postId,
      body: body,
      likes: likes ?? this.likes,
      userId: userId,
      username: username,
    );
  }
}   