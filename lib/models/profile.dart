class Profile {
  String name;
  String bio;
  String email;
  String phone;
  String skills;
  String profileImageUrl;
  String backgroundImageUrl;

  Profile({
    required this.name,
    required this.bio,
    required this.email,
    required this.phone,
    required this.skills,
    required this.profileImageUrl,
    required this.backgroundImageUrl,
  });
    factory Profile.fromMap(Map<String, dynamic> map) {
    return Profile(
      name: map['name'] as String? ?? '',
      bio: map['bio'] as String? ?? '',
      email: map['email'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      skills: map['skills'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'bio': bio,
      'email': email,
      'phone': phone,
      'skills': skills,
    };
  }
}
