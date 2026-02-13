import 'package:flutter/material.dart';

import '../models/profile.dart';

class EditProfileScreen extends StatefulWidget {
  final Profile profile;

  const EditProfileScreen({super.key, required this.profile});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController name;
  late TextEditingController bio;
  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController skills;
  late TextEditingController profileImageUrl;
  late TextEditingController backgroundImageUrl;

  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.profile.name);
    bio = TextEditingController(text: widget.profile.bio);
    email = TextEditingController(text: widget.profile.email);
    phone = TextEditingController(text: widget.profile.phone);
    skills = TextEditingController(text: widget.profile.skills);
    profileImageUrl = TextEditingController(text: widget.profile.profileImageUrl);
    backgroundImageUrl =
        TextEditingController(text: widget.profile.backgroundImageUrl);
  }

  @override
  void dispose() {
    name.dispose();
    bio.dispose();
    email.dispose();
    phone.dispose();
    skills.dispose();
    profileImageUrl.dispose();
    backgroundImageUrl.dispose();
    super.dispose();
  }

  void saveProfile() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Save Changes'),
          content: const Text('Save profile updates?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(
                  context,
                  Profile(
                    name: name.text.trim(),
                    bio: bio.text.trim(),
                    email: email.text.trim(),
                    phone: phone.text.trim(),
                    skills: skills.text.trim(),
                    profileImageUrl: profileImageUrl.text.trim(),
                    backgroundImageUrl: backgroundImageUrl.text.trim(),
                  ),
                );
              },
              child: const Text('Save'),
            ),
          ],
        ),
      );
    }
  }

  Widget field(
    String label,
    TextEditingController controller, {
    bool required = true,
    String? hint,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label, hintText: hint),
      validator: (value) {
        if (!required) return null;
        return value == null || value.trim().isEmpty ? 'Required field' : null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              field('Name', name),
              field('Bio', bio),
              field('Email', email),
              field('Phone', phone),
              field('Skills', skills),
              field(
                'Profile Image URL',
                profileImageUrl,
                required: false,
                hint: 'https://example.com/photo.jpg',
              ),
              field(
                'Background Image URL',
                backgroundImageUrl,
                required: false,
                hint: 'https://example.com/background.jpg',
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveProfile,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
