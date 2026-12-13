import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/shared_features/community/models/community_post.dart';

class PostCommentsSheet extends StatefulWidget {
  final CommunityPost post;
  final VoidCallback onCommentAdded;

  const PostCommentsSheet({
    super.key,
    required this.post,
    required this.onCommentAdded,
  });

  @override
  State<PostCommentsSheet> createState() => _PostCommentsSheetState();
}

class _PostCommentsSheetState extends State<PostCommentsSheet> {
  static const Color _pink = Color(0xFFD74782);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);

  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _sendComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      widget.post.comments.add(
        CommunityComment(
          author: 'Andira',
          time: 'Baru saja',
          text: text,
        ),
      );
    });
    widget.onCommentAdded();
    _commentController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final comments = widget.post.comments;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              'Komentar',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: _titleBlack,
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (comments.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Center(
                child: Text(
                  'Belum ada komentar. Jadilah yang pertama!',
                  style: GoogleFonts.plusJakartaSans(
                    color: _bodyGrey,
                    fontSize: 13,
                  ),
                ),
              ),
            )
          else
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 240),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: comments.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = comments[index];
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F5F6),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item.author,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                                color: _titleBlack,
                              ),
                            ),
                            Text(
                              item.time,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: _bodyGrey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.text,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12.5,
                            height: 1.4,
                            color: _bodyGrey,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _commentController,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    color: _titleBlack,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Tulis komentar...',
                    hintStyle: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      color: _bodyGrey,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                onPressed: _sendComment,
                icon: const Icon(Icons.send_rounded, color: _pink),
              ),
            ],
          ),
        ],
      ),
    );
  }
}