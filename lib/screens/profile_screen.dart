import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/profile.dart';
import 'edit_profile_screen.dart';
import 'friends_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final supabase = Supabase.instance.client;
  late Future<Profile?> futureProfile;

  Future<Profile?> fetchProfile() async {
    final response = await supabase
        .from('profiles')
        .select()
        .limit(1);

    if (response.isEmpty) return null;

    return Profile.fromJson(response.first);
  }

  @override
  void initState() {
    super.initState();
    futureProfile = fetchProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: FutureBuilder<Profile?>(
        future: futureProfile,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (snapshot.data == null) {
            return const Center(
              child: Text('No profile found'),
            );
          }

          final profile = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () async {
                      final updated = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              EditProfileScreen(profile: profile),
                        ),
                      );

                      if (updated == true) {
                        setState(() {
                          futureProfile = fetchProfile();
                        });
                      }
                    },
                  ),
                ),
                const CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('assets/marc-id.jpg'),
                ),
                const SizedBox(height: 12),
                Text(
                  profile.name,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  profile.bio,
                  style: const TextStyle(color: Colors.grey),
                ),
                const Divider(height: 30),
                ListTile(
                  leading: const Icon(Icons.email),
                  title: Text(profile.email),
                ),
                ListTile(
                  leading: const Icon(Icons.phone),
                  title: Text(profile.phone),
                ),
                ListTile(
                  leading: const Icon(Icons.star),
                  title: Text(profile.skills),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const FriendsScreen(),
                      ),
                    );
                  },
                  child: const Text('View Friends'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
