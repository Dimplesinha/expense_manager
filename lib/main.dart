import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/login_page.dart';
import 'screens/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
      url: 'https://ezaeguetlsmazxbstusy.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImV6YWVndWV0bHNtYXp4YnN0dXN5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjIwOTYyMTYsImV4cCI6MjA3NzY3MjIxNn0.gCSW5PwfMgMUziMX0JOiTgwPeQolLtKAsrzoI_h9DO8',
      authOptions: const FlutterAuthClientOptions(
          authFlowType:AuthFlowType.pkce,
          detectSessionInUri: true
      ));

  runApp(const ExpenseApp());
}

class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final session = Supabase.instance.client.auth.currentSession;
    return MaterialApp(
      title: 'Expense Manager',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: session == null ? const LoginPage() : const HomePage(),
    );
  }
}
