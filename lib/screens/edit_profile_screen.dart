import 'package:flutter/material.dart';
import '../models/profile.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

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

  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.profile.name);
    bio = TextEditingController(text: widget.profile.bio);
    email = TextEditingController(text: widget.profile.email);
    phone = TextEditingController(text: widget.profile.phone);
    skills = TextEditingController(text: widget.profile.skills);
  }

  void saveProfile() async {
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
            onPressed: () async {
              final supabase = Supabase.instance.client;

              await supabase
                  .from('profiles')
                  .update({
                    'name': name.text,
                    'bio': bio.text,
                    'email': email.text,
                    'phone': phone.text,
                    'skills': skills.text,
                  })
                  .eq('id', widget.profile.id);

              Navigator.pop(context); // close dialog
              Navigator.pop(context, true); // return success
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}


  Widget field(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(labelText: label),
      validator: (value) =>
          value == null || value.isEmpty ? 'Required field' : null,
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
