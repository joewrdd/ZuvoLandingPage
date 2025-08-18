import 'package:zuvo_landingpage/utils/constants/images.dart';
import 'package:zuvo_landingpage/utils/constants/enums.dart';

class UserModel {
  final String id;
  final String email;
  final String? password;
  final String username;
  final String? avatarUrl;
  final String? bio;
  final DateTime? createdAt;
  final UserStatus? isActive;

  UserModel({
    required this.id,
    required this.email,
    this.password,
    required this.username,
    this.avatarUrl,
    this.bio,
    this.createdAt,
    this.isActive,
  });

  static UserModel empty() => UserModel(
        id: '',
        email: '',
        password: '',
        username: '',
        avatarUrl: null,
        bio: null,
        createdAt: DateTime.now(),
        isActive: UserStatus.offline,
      );

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] as String,
        email: json['email'] as String,
        password: json['password'] as String?,
        username: json['username'] as String,
        avatarUrl: json['avatar_url'] as String?,
        bio: json['bio'] as String?,
        createdAt: json['created_at'] != null
            ? DateTime.parse(json['created_at'] as String)
            : null,
        isActive: json['is_active'] != null
            ? UserStatus.values.firstWhere(
                (status) => status.name == json['is_active'],
                orElse: () => UserStatus.offline,
              )
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        if (password != null) 'password': password,
        'username': username,
        'avatar_url': avatarUrl,
        'bio': bio,
        if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
        if (isActive != null) 'is_active': isActive!.name,
      };

  UserModel copyWith({
    String? id,
    String? email,
    String? password,
    String? username,
    String? avatarUrl,
    String? bio,
    DateTime? createdAt,
    UserStatus? isActive,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      password: password ?? this.password,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      createdAt: createdAt ?? this.createdAt,
      isActive: isActive ?? this.isActive,
    );
  }

  bool get isActiveUser => isActive == UserStatus.online;
  bool get hasAvatar => avatarUrl != null && avatarUrl!.isNotEmpty;
  bool get hasBio => bio != null && bio!.isNotEmpty;

  String get displayName => username.isNotEmpty ? username : email;

  String get effectiveAvatarUrl => avatarUrl ?? ConstantImages.user;
}
