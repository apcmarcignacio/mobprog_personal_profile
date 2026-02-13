class Profile {
  final String id;
  final String name;
  final String bio;
  final String email;
  final String phone;
  final String skills;

  Profile({
    required this.id,
    required this.name,
    required this.bio,
    required this.email,
    required this.phone,
    required this.skills,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['id'],
      name: json['name'],
      bio: json['bio'],
      email: json['email'],
      phone: json['phone'],
      skills: json['skills'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'bio': bio,
      'email': email,
      'phone': phone,
      'skills': skills,
    };
  }
}
