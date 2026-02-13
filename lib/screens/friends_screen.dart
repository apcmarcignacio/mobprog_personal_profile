import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  SupabaseClient? _clientOrNull() {
    try {
      return Supabase.instance.client;
    } catch (_) {
      return null;
    }
  }

  List<Map<String, dynamic>> friends = [];

  @override
  void initState() {
    super.initState();
    fetchFriends();
  }

  Future<void> fetchFriends() async {
    final supabase = _clientOrNull();
    if (supabase == null) return;

    final response = await supabase.from('friends').select().order('created_at');

    if (!mounted) return;
    setState(() {
      friends = List<Map<String, dynamic>>.from(response);
    });
  }

  Future<void> _addFriend(String name) async {
    final supabase = _clientOrNull();
    if (supabase == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Supabase is not configured.')),
      );
      return;
    }

    await supabase.from('friends').insert({
      'name': name,
    });

    fetchFriends();
  }

  void _showAddFriendDialog() {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Friend'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Friend name',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  _addFriend(controller.text);
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isSupabaseConfigured = _clientOrNull() != null;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Friends'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddFriendDialog,
        child: const Icon(Icons.add),
      ),
      body: !isSupabaseConfigured
          ? const Center(
            child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No Friends has been added yet.;',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : friends.isEmpty
              ? const Center(
                  child: Text('No friends added yet'),
                )
              : ListView.builder(
                  itemCount: friends.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.person),
                      title: Text(friends[index]['name']),
                    );
                  },
                ),
    );
  }
}
