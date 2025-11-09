import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'auth_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://ezaeguetlsmazxbstusy.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImV6YWVndWV0bHNtYXp4YnN0dXN5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjIwOTYyMTYsImV4cCI6MjA3NzY3MjIxNn0.gCSW5PwfMgMUziMX0JOiTgwPeQolLtKAsrzoI_h9DO8',
    authOptions: const FlutterAuthClientOptions(
      authFlowType:AuthFlowType.pkce,
      detectSessionInUri: true
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Supabase Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const AuthPage(),
    );
  }
}
