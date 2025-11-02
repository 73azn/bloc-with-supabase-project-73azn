import 'package:bloc_with_supabase_project_73azn/common/utils/snackbar.dart';
import 'package:bloc_with_supabase_project_73azn/controllers/router/router.dart';
import 'package:bloc_with_supabase_project_73azn/views/auth/auth_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: 'https://ygkauzcazlwxvteeebdr.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inlna2F1emNhemx3eHZ0ZWVlYmRyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjIwMDAwNTksImV4cCI6MjA3NzU3NjA1OX0.w-bbogGEQOWPuyBU-CTCz9_D6RWQH6897yfjlfZKTBE',
    authOptions: const FlutterAuthClientOptions(
      authFlowType: AuthFlowType.pkce,
    ),
    realtimeClientOptions: const RealtimeClientOptions(
      logLevel: RealtimeLogLevel.info,
    ),
    storageOptions: const StorageClientOptions(retryAttempts: 10),
  );

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp.router(routerConfig: router);
  }
}
