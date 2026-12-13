import 'package:ovulla/features/shared_features/community/models/community_post.dart';

class CommunitySampleData {
  static const List<String> categories = [
    'Menstruasi',
    'Promil',
    'Pencegahan',
  ];

  static List<CommunityPost> initialPosts() {
    return [
      CommunityPost(
        id: '1',
        name: 'Anonymous',
        category: 'Menstruasi',
        time: '2 jam lalu',
        content:
            'Ada yang pernah mengalami siklus menstruasi tidak teratur? '
            'Bulan ini aku telat beberapa hari dari jadwal biasanya. '
            'Pengen sharing nih.',
        likes: 24,
        liked: false,
        comments: [
          const CommunityComment(
            author: 'Nadia',
            time: '1 jam lalu',
            text: 'Pernah banget, biasanya kalau lagi capek atau kurang tidur siklusnya agak bergeser.',
          ),
        ],
      ),
      CommunityPost(
        id: '2',
        name: 'Anonymous',
        category: 'Promil',
        time: '5 jam lalu',
        content:
            'Akhirnya aku mulai berani menjalani program hamil! '
            'Perjalanan masih panjang, tapi semoga kali ini diberikan '
            'kelancaran. Semangat juga untuk teman-teman yang sedang promil!',
        likes: 56,
        liked: false,
      ),
      CommunityPost(
        id: '3',
        name: 'Andira',
        category: 'Pencegahan',
        time: '1 hari lalu',
        content:
            'Lagi belajar lebih memahami siklus menstruasi dan '
            'masa subur. Ternyata banyak hal yang sebelumnya belum aku tahu.',
        likes: 18,
        liked: false,
      ),
    ];
  }
}