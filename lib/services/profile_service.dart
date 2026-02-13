import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/profile.dart';

class ProfileService {
  SupabaseClient? _clientOrNull() {
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  Future<Profile?> fetchProfileByEmail(String email) async {
    final client = _clientOrNull();
    if (client == null || email.trim().isEmpty) return null;

    final response = await client
        .from('profiles')
        .select()
        .eq('email', email)
        .maybeSingle();

    if (response == null) return null;
    return Profile.fromMap(response);
  }

  Future<void> upsertProfile(Profile profile) async {
    final client = _clientOrNull();
    if (client == null) return;

    await client.from('profiles').upsert(profile.toMap());
  }
}