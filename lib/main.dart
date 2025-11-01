import 'package:bloc_with_supabase_project_73azn/views/auth/auth_screen.dart';
import 'package:flutter/cupertino.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(home: AuthScreen());
  }
}
