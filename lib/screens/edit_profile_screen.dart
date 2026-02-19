import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  bool _isSaving = false;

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

  @override
  void dispose() {
    name.dispose();
    bio.dispose();
    email.dispose();
    phone.dispose();
    skills.dispose();
    super.dispose();
  }

  Future<void> saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Save Changes'),
        content: const Text('Are you sure you want to update your profile?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              setState(() => _isSaving = true);

              try {
                final supabase = Supabase.instance.client;

                await supabase.from('profiles').update({
                  'name': name.text.trim(),
                  'bio': bio.text.trim(),
                  'email': email.text.trim(),
                  'phone': phone.text.trim(),
                  'skills': skills.text.trim(),
                }).eq('id', widget.profile.id);

                if (!mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text("Profile updated successfully")),
                );

                Navigator.pop(context, true);
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Error: $e")),
                );
              } finally {
                if (mounted) {
                  setState(() => _isSaving = false);
                }
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget buildField(
    String label,
    TextEditingController controller, {
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Required field';
          }

          if (label == 'Email' &&
              !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value.trim())) {
            return 'Enter valid email';
          }

          if (label == 'Phone') {
            if (value.length != 11) {
              return 'Phone must be 11 digits';
            }
          }

          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              buildField('Name', name),
              buildField('Bio', bio),
              buildField('Email', email,
                  keyboardType: TextInputType.emailAddress),
              buildField(
                'Phone',
                phone,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(11),
                ],
              ),
              buildField('Skills', skills),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _isSaving ? null : saveProfile,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: _isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
