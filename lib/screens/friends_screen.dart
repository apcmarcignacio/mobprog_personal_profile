import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> friends = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchFriends();
  }

  Future<void> fetchFriends() async {
    try {
      final response =
          await supabase.from('friends').select().order('created_at');

      if (!mounted) return;
      setState(() {
        friends = List<Map<String, dynamic>>.from(response);
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  Future<void> addFriend(String name) async {
    if (name.trim().isEmpty) return;

    await supabase.from('friends').insert({'name': name.trim()});
    fetchFriends();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Friend added")),
    );
  }

  Future<void> updateFriend(int id, String name) async {
    if (name.trim().isEmpty) return;

    await supabase
        .from('friends')
        .update({'name': name.trim()})
        .eq('id', id);

    fetchFriends();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Friend updated")),
    );
  }

  Future<void> deleteFriend(int id) async {
    await supabase.from('friends').delete().eq('id', id);

    fetchFriends();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Friend deleted")),
    );
  }

  void showAddOrEditDialog({Map<String, dynamic>? friend}) {
    final controller =
        TextEditingController(text: friend != null ? friend['name'] : '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(friend == null ? 'Add Friend' : 'Edit Friend'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Friend Name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isEmpty) return;

              if (friend == null) {
                addFriend(controller.text);
              } else {
                updateFriend(friend['id'], controller.text);
              }

              Navigator.pop(context);
            },
            child: Text(friend == null ? "Add" : "Update"),
          ),
        ],
      ),
    );
  }

  void confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Friend"),
        content:
            const Text("Are you sure you want to remove this friend?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              deleteFriend(id);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  String getInitials(String name) {
    List<String> parts = name.trim().split(" ");
    if (parts.length == 1) {
      return parts[0][0].toUpperCase();
    }
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Friends'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAddOrEditDialog(),
        child: const Icon(Icons.add),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : friends.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.group_off, size: 80, color: Colors.grey),
                      SizedBox(height: 10),
                      Text(
                        "No friends added yet",
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: friends.length,
                  itemBuilder: (context, index) {
                    final friend = friends[index];

                    return Dismissible(
                      key: Key(friend['id'].toString()),
                      background: Container(
                        padding: const EdgeInsets.only(right: 20),
                        alignment: Alignment.centerRight,
                        color: Colors.red,
                        child: const Icon(Icons.delete,
                            color: Colors.white),
                      ),
                      direction: DismissDirection.endToStart,
                      confirmDismiss: (_) async {
                        confirmDelete(friend['id']);
                        return false;
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Theme.of(context)
                                .colorScheme
                                .primary,
                            child: Text(
                              getInitials(friend['name']),
                              style:
                                  const TextStyle(color: Colors.white),
                            ),
                          ),
                          title: Text(friend['name']),
                          trailing: IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () =>
                                showAddOrEditDialog(friend: friend),
                          ),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
