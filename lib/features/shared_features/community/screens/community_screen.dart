import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/shared_features/community/data/community_sample_data.dart';
import 'package:ovulla/features/shared_features/community/models/community_post.dart';
import 'package:ovulla/features/shared_features/community/widgets/community_post_card.dart';
import 'package:ovulla/features/shared_features/community/widgets/create_post_sheet.dart';
import 'package:ovulla/features/shared_features/community/widgets/post_comments_sheet.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  static const Color _pink = Color(0xFFD74782);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);

  static const List<String> _tabs = [
    'Untukmu',
    'Terbaru',
    'Menstruasi',
    'Promil',
    'Pencegahan',
  ];

  int _selectedTab = 0;
  final List<CommunityPost> _posts = CommunitySampleData.initialPosts();

  List<CommunityPost> get _displayedPosts {
    switch (_selectedTab) {
      case 1:
        return _posts.reversed.toList();
      case 2:
        return _posts.where((p) => p.category == 'Menstruasi').toList();
      case 3:
        return _posts.where((p) => p.category == 'Promil').toList();
      case 4:
        return _posts.where((p) => p.category == 'Pencegahan').toList();
      case 0:
      default:
        return _posts;
    }
  }

  void _openCreatePost() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => CreatePostSheet(
        onSubmitPost: (newPost) {
          setState(() {
            _posts.insert(0, newPost);
            _selectedTab = 0;
          });
        },
      ),
    );
  }

  void _openComments(CommunityPost post) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) =>
          PostCommentsSheet(post: post, onCommentAdded: () => setState(() {})),
    );
  }

  @override
  Widget build(BuildContext context) {
    final postsToShow = _displayedPosts;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // HEADER + TAB IKUT TER-SCROLL BERSAMA HALAMAN
            SliverAppBar(
              pinned: false,
              floating: true,
              snap: true,
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: Colors.white,
              toolbarHeight: 54,
              automaticallyImplyLeading: false,
              titleSpacing: 20,
              title: Text(
                'Berbagi Cerita',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: _titleBlack,
                ),
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(47),
                child: Column(
                  children: [
                    SizedBox(
                      height: 46,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        itemCount: _tabs.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 22),
                        itemBuilder: (context, index) =>
                            _buildTab(_tabs[index], index),
                      ),
                    ),
                    const Divider(height: 1, color: Color(0xFFEEEEEE)),
                  ],
                ),
              ),
            ),

            // DAFTAR POSTINGAN DALAM SATU ALIRAN SCROLL HALAMAN
            if (postsToShow.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 64),
                    child: Text(
                      'Belum ada cerita di kategori ini.',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13,
                        color: _bodyGrey,
                      ),
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.only(bottom: 96),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final post = postsToShow[index];
                    return CommunityPostCard(
                      post: post,
                      onToggleLike: () {
                        setState(() {
                          post.liked = !post.liked;
                          post.likes += post.liked ? 1 : -1;
                        });
                      },
                      onOpenComments: () => _openComments(post),
                    );
                  }, childCount: postsToShow.length),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(
          bottom: 10 + MediaQuery.of(context).padding.bottom,
        ),
        child: FloatingActionButton(
          onPressed: _openCreatePost,
          backgroundColor: _pink,
          foregroundColor: Colors.white,
          elevation: 3,
          child: const Icon(Icons.edit_rounded),
        ),
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    final selected = _selectedTab == index;

    return InkWell(
      onTap: () => setState(() => _selectedTab = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
              color: selected ? _pink : _bodyGrey,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 36,
            height: 3,
            decoration: BoxDecoration(
              color: selected ? _pink : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ],
      ),
    );
  }
}
