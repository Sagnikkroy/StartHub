enum PostType { discussion, opportunity }

enum PostCategory { 
  coFounder, 
  hiring, 
  collaboration, 
  mentorship, 
  funding, 
  other 
}

class PostModel {
  final String id;
  final String authorId;
  final String authorName;
  final String authorHandle;
  final String? authorProfileImageUrl;
  final PostType type;
  final PostCategory? category;
  final String title;
  final String content;
  final List<String> skills;
  final String? location;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int likes;
  final int replies;
  final int amplifies;
  final List<String> likedBy;
  final List<String> amplifiedBy;
  final bool isActive;
  final String? university;

  const PostModel({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorHandle,
    this.authorProfileImageUrl,
    required this.type,
    this.category,
    required this.title,
    required this.content,
    required this.skills,
    this.location,
    required this.createdAt,
    required this.updatedAt,
    this.likes = 0,
    this.replies = 0,
    this.amplifies = 0,
    this.likedBy = const [],
    this.amplifiedBy = const [],
    this.isActive = true,
    this.university,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] ?? '',
      authorId: json['authorId'] ?? '',
      authorName: json['authorName'] ?? '',
      authorHandle: json['authorHandle'] ?? '',
      authorProfileImageUrl: json['authorProfileImageUrl'],
      type: PostType.values.firstWhere(
        (e) => e.toString() == 'PostType.${json['type']}',
        orElse: () => PostType.discussion,
      ),
      category: json['category'] != null 
          ? PostCategory.values.firstWhere(
              (e) => e.toString() == 'PostCategory.${json['category']}',
              orElse: () => PostCategory.other,
            )
          : null,
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      location: json['location'],
      createdAt: json['createdAt']?.toDate() ?? DateTime.now(),
      updatedAt: json['updatedAt']?.toDate() ?? DateTime.now(),
      likes: json['likes'] ?? 0,
      replies: json['replies'] ?? 0,
      amplifies: json['amplifies'] ?? 0,
      likedBy: List<String>.from(json['likedBy'] ?? []),
      amplifiedBy: List<String>.from(json['amplifiedBy'] ?? []),
      isActive: json['isActive'] ?? true,
      university: json['university'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'authorId': authorId,
      'authorName': authorName,
      'authorHandle': authorHandle,
      'authorProfileImageUrl': authorProfileImageUrl,
      'type': type.toString().split('.').last,
      'category': category?.toString().split('.').last,
      'title': title,
      'content': content,
      'skills': skills,
      'location': location,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'likes': likes,
      'replies': replies,
      'amplifies': amplifies,
      'likedBy': likedBy,
      'amplifiedBy': amplifiedBy,
      'isActive': isActive,
      'university': university,
    };
  }

  PostModel copyWith({
    String? id,
    String? authorId,
    String? authorName,
    String? authorHandle,
    String? authorProfileImageUrl,
    PostType? type,
    PostCategory? category,
    String? title,
    String? content,
    List<String>? skills,
    String? location,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? likes,
    int? replies,
    int? amplifies,
    List<String>? likedBy,
    List<String>? amplifiedBy,
    bool? isActive,
    String? university,
  }) {
    return PostModel(
      id: id ?? this.id,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      authorHandle: authorHandle ?? this.authorHandle,
      authorProfileImageUrl: authorProfileImageUrl ?? this.authorProfileImageUrl,
      type: type ?? this.type,
      category: category ?? this.category,
      title: title ?? this.title,
      content: content ?? this.content,
      skills: skills ?? this.skills,
      location: location ?? this.location,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      likes: likes ?? this.likes,
      replies: replies ?? this.replies,
      amplifies: amplifies ?? this.amplifies,
      likedBy: likedBy ?? this.likedBy,
      amplifiedBy: amplifiedBy ?? this.amplifiedBy,
      isActive: isActive ?? this.isActive,
      university: university ?? this.university,
    );
  }

  bool get isDiscussion => type == PostType.discussion;
  bool get isOpportunity => type == PostType.opportunity;
}