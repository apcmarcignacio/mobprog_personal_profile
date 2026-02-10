import 'package:flutter/material.dart';
import '../models/profile.dart';
import 'edit_profile_screen.dart';
import 'friends_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Profile profile = Profile(
    name: 'Marc Ignacio',
    bio: 'IT Student | Flutter Beginner',
    email: 'marc@email.com',
    phone: '09123456789',
    skills: 'Flutter, SQL, Java',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final updatedProfile = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProfileScreen(profile: profile),
                ),
              );

              if (updatedProfile != null) {
                setState(() {
                  profile = updatedProfile;
                });
              }
            },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            const SizedBox(height: 12),
            Text(profile.name,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(profile.bio, style: const TextStyle(color: Colors.grey)),
            const Divider(height: 30),
            ListTile(leading: const Icon(Icons.email), title: Text(profile.email)),
            ListTile(leading: const Icon(Icons.phone), title: Text(profile.phone)),
            ListTile(leading: const Icon(Icons.star), title: Text(profile.skills)),
            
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
      ),
    );
  }
}
