import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  final String uid;
  final String displayName;
  final int age;
  final String gender;
  final String bio;
  final List<String> photos;
  final bool online;
  final DateTime? lastSeen;

  const AppUser({
    required this.uid,
    required this.displayName,
    required this.age,
    required this.gender,
    this.bio = '',
    this.photos = const [],
    this.online = false,
    this.lastSeen,
  });

  factory AppUser.fromDoc(DocumentSnapshot<Map<String, dynamic>> d) {
    final m = d.data() ?? {};
    return AppUser(
      uid: d.id,
      displayName: m['displayName'] ?? '',
      age: (m['age'] ?? 18) as int,
      gender: m['gender'] ?? '',
      bio: m['bio'] ?? '',
      photos: List<String>.from(m['photos'] ?? const []),
      online: m['online'] ?? false,
      lastSeen: (m['lastSeen'] as Timestamp?)?.toDate(),
    );
  }
}
