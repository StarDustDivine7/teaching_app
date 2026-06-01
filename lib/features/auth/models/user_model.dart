class UserModel {
  final String id;
  final String name;
  final String email;
  final String? bio;
  final String? avatarUrl;
  final int contentCount;
  final int followerCount;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.bio,
    this.avatarUrl,
    this.contentCount = 0,
    this.followerCount = 0,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? bio,
    String? avatarUrl,
    int? contentCount,
    int? followerCount,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      contentCount: contentCount ?? this.contentCount,
      followerCount: followerCount ?? this.followerCount,
    );
  }
}
