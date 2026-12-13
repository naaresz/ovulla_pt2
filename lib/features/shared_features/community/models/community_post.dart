class CommunityComment {
  final String author;
  final String time;
  final String text;

  const CommunityComment({
    required this.author,
    required this.time,
    required this.text,
  });
}

class CommunityPost {
  final String id;
  final String name;
  final String category;
  final String time;
  final String content;
  int likes;
  bool liked;
  final List<CommunityComment> comments;

  CommunityPost({
    required this.id,
    required this.name,
    required this.category,
    required this.time,
    required this.content,
    this.likes = 0,
    this.liked = false,
    List<CommunityComment>? comments,
  }) : comments = comments ?? [];
}