import 'package:flutter/material.dart';

import '../models/profile.dart';
import '../services/profile_service.dart';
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
    profileImageUrl:
        'https://ibb.co/hxRq7hrN',
    backgroundImageUrl:
        'https://images.unsplash.com/photo-1557683316-973673baf926?w=1200',
  );

  ImageProvider<Object>? _safeNetworkImage(String url) {
    if (url.trim().isEmpty) return null;
    return NetworkImage(url);
  }

    bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final remoteProfile = await _profileService.fetchProfileByEmail(profile.email);
      if (!mounted) return;
      if (remoteProfile != null) {
        setState(() {
          profile = remoteProfile;
        });
      }
    } catch (_) {
      // Keep local fallback profile when API fetch fails.
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _openEditScreen() async {
    final updatedProfile = await Navigator.push<Profile>(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfileScreen(profile: profile),
      ),
    );

    if (updatedProfile != null) {
      setState(() {
        profile = updatedProfile;
      });

      try {
        await _profileService.upsertProfile(updatedProfile);
      } catch (_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to sync profile to Supabase.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundImage = _safeNetworkImage(profile.backgroundImageUrl);
    final avatarImage = _safeNetworkImage(profile.profileImageUrl);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _openEditScreen
          )
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
                  const SizedBox(height: 12),
                  Text(
                    profile.name,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),      
                ),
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