class ContentModel {
  final String id;
  final String title;
  final String description;
  final String authorId;
  final String authorName;
  final String? authorAvatar;
  final DateTime createdAt;
  final String? imageUrl;
  final List<String> tags;
  final bool isBookmarked;

  const ContentModel({
    required this.id,
    required this.title,
    required this.description,
    required this.authorId,
    required this.authorName,
    this.authorAvatar,
    required this.createdAt,
    this.imageUrl,
    this.tags = const [],
    this.isBookmarked = false,
  });

  ContentModel copyWith({bool? isBookmarked}) {
    return ContentModel(
      id: id,
      title: title,
      description: description,
      authorId: authorId,
      authorName: authorName,
      authorAvatar: authorAvatar,
      createdAt: createdAt,
      imageUrl: imageUrl,
      tags: tags,
      isBookmarked: isBookmarked ?? this.isBookmarked,
    );
  }
}
