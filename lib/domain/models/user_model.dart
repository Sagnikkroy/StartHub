class UserModel {
  final String id;
  final String email;
  final String handle;
  final String name;
  final String university;
  final int graduationYear;
  final String major;
  final String bio;
  final List<String> skills;
  final String? myVenture;
  final String? linkedInUrl;
  final String? githubUrl;
  final String? profileImageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isCampusAmbassador;
  final bool isEmailVerified;

  const UserModel({
    required this.id,
    required this.email,
    required this.handle,
    required this.name,
    required this.university,
    required this.graduationYear,
    required this.major,
    required this.bio,
    required this.skills,
    this.myVenture,
    this.linkedInUrl,
    this.githubUrl,
    this.profileImageUrl,
    required this.createdAt,
    required this.updatedAt,
    this.isCampusAmbassador = false,
    this.isEmailVerified = false,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      handle: json['handle'] ?? '',
      name: json['name'] ?? '',
      university: json['university'] ?? '',
      graduationYear: json['graduationYear'] ?? 0,
      major: json['major'] ?? '',
      bio: json['bio'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
      myVenture: json['myVenture'],
      linkedInUrl: json['linkedInUrl'],
      githubUrl: json['githubUrl'],
      profileImageUrl: json['profileImageUrl'],
      createdAt: json['createdAt']?.toDate() ?? DateTime.now(),
      updatedAt: json['updatedAt']?.toDate() ?? DateTime.now(),
      isCampusAmbassador: json['isCampusAmbassador'] ?? false,
      isEmailVerified: json['isEmailVerified'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'handle': handle,
      'name': name,
      'university': university,
      'graduationYear': graduationYear,
      'major': major,
      'bio': bio,
      'skills': skills,
      'myVenture': myVenture,
      'linkedInUrl': linkedInUrl,
      'githubUrl': githubUrl,
      'profileImageUrl': profileImageUrl,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'isCampusAmbassador': isCampusAmbassador,
      'isEmailVerified': isEmailVerified,
    };
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? handle,
    String? name,
    String? university,
    int? graduationYear,
    String? major,
    String? bio,
    List<String>? skills,
    String? myVenture,
    String? linkedInUrl,
    String? githubUrl,
    String? profileImageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isCampusAmbassador,
    bool? isEmailVerified,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      handle: handle ?? this.handle,
      name: name ?? this.name,
      university: university ?? this.university,
      graduationYear: graduationYear ?? this.graduationYear,
      major: major ?? this.major,
      bio: bio ?? this.bio,
      skills: skills ?? this.skills,
      myVenture: myVenture ?? this.myVenture,
      linkedInUrl: linkedInUrl ?? this.linkedInUrl,
      githubUrl: githubUrl ?? this.githubUrl,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isCampusAmbassador: isCampusAmbassador ?? this.isCampusAmbassador,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
    );
  }
}