import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/profile.dart';

class ProfileService {
  final _client = Supabase.instance.client;

  Future<Profile?> fetchProfile(String email) async {
    final data = await _client
        .from('profiles')
        .select()
        .eq('email', email)
        .maybeSingle();

    if (data == null) return null;
    return Profile.fromMap(data);
  }

  Future<void> upsertProfile(Profile profile) async {
    await _client.from('profiles').upsert(profile.toMap(), onConflict: 'email');
  }
}