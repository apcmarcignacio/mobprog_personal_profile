import 'package:flutter/material.dart';
import 'screens/profile_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://kubklbfhapsrchvhkfnq.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imt1YmtsYmZoYXBzcmNodmhrZm5xIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA5NDc2MTQsImV4cCI6MjA4NjUyMzYxNH0.wm0y2LmluCktrPbww3UxeT_syeqSDKJ-P-dVSpnjjL8',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Profile App',
      home: const ProfileScreen(),
    );
  }
}
