import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/shared_features/community/data/community_sample_data.dart';
import 'package:ovulla/features/shared_features/community/models/community_post.dart';

class CreatePostSheet extends StatefulWidget {
  final ValueChanged<CommunityPost> onSubmitPost;

  const CreatePostSheet({
    super.key,
    required this.onSubmitPost,
  });

  @override
  State<CreatePostSheet> createState() => _CreatePostSheetState();
}

class _CreatePostSheetState extends State<CreatePostSheet> {
  static const Color _pink = Color(0xFFD74782);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);

  final TextEditingController _postController = TextEditingController();
  String _selectedCategory = CommunitySampleData.categories.first;
  bool _isAnonymous = false;

  @override
  void dispose() {
    _postController.dispose();
    super.dispose();
  }

  void _handlePost() {
    final text = _postController.text.trim();
    if (text.isEmpty) return;

    final newPost = CommunityPost(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _isAnonymous ? 'Anonymous' : 'Andira',
      category: _selectedCategory,
      time: 'Baru saja',
      content: text,
      likes: 0,
      liked: false,
    );

    widget.onSubmitPost(newPost);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 22,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Buat Cerita',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: _titleBlack,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded, color: _titleBlack),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _postController,
              maxLines: 5,
              maxLength: 500,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13.5,
                color: _titleBlack,
              ),
              decoration: InputDecoration(
                hintText: 'Apa yang ingin kamu ceritakan?',
                hintStyle: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  color: _bodyGrey,
                ),
                filled: true,
                fillColor: const Color(0xFFF8F5F6),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Kategori cerita',
              style: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.w700,
                fontSize: 13.5,
                color: _titleBlack,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: CommunitySampleData.categories.map((category) {
                final selected = _selectedCategory == category;
                return ChoiceChip(
                  label: Text(category),
                  selected: selected,
                  selectedColor: _pink.withValues(alpha: 0.15),
                  labelStyle: GoogleFonts.plusJakartaSans(
                    color: selected ? _pink : _bodyGrey,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: 12,
                  ),
                  side: BorderSide(
                    color: selected ? _pink : Colors.grey.shade300,
                  ),
                  onSelected: (_) {
                    setState(() => _selectedCategory = category);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: _pink,
              value: _isAnonymous,
              title: Text(
                'Posting sebagai Anonymous',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: _titleBlack,
                ),
              ),
              onChanged: (value) {
                setState(() => _isAnonymous = value ?? false);
              },
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _handlePost,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _pink,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Posting',
                  style: GoogleFonts.plusJakartaSans(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}