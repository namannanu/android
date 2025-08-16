class UserModel {
  final String id;
  final String username;
  final String email;
  final String? avatar;
  final DateTime? createdAt;

  UserModel({
    required this.id,
    required this.username,
    required this.email,
    this.avatar,
    this.createdAt,
  });

  String get fullName => username;

  // Compatibility getters for UI that expects firstName/lastName
  String get firstName => username; // Use username as firstName for now
  String get lastName => ''; // Empty for now since we only have username
  String? get profileImageUrl => avatar; // Map avatar to profileImageUrl
  String get phoneNumber => ''; // Empty for now since backend doesn't have this

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? json['id'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      avatar: json['avatar'],
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'avatar': avatar,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}
