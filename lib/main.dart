
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ticket_bus/features/presentation/pages/home_page.dart';
import 'package:ticket_bus/features/presentation/pages/login_page.dart';
import 'package:ticket_bus/features/utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await dotenv.load(fileName: ".env");

  await Supabase.initialize(
    url: 'https://agkwikakkhrpouehizia.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFna3dpa2Fra2hycG91ZWhpemlhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY4MTk2MDgsImV4cCI6MjA4MjM5NTYwOH0.tVaqV4RQiYF4CcE13YVDn_ozP_6WML4Id-O51HFx8JE',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Safari',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: StreamBuilder<AuthState>(
        stream: Supabase.instance.client.auth.onAuthStateChange,
        builder: (context, snapshot) {
          final session = snapshot.data?.session;
          if (session != null) {
            return const HomePage();
          } else {
            return const LoginPage();
          }
        },
      ),
    );
  }
}
