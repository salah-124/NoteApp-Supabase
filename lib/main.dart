import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:supabase_test_note_app/login_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://jckbzsaasjhxjtqqniso.supabase.co',
    publishableKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Impja2J6c2Fhc2poeGp0cXFuaXNvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTAzMzU3MTQsImV4cCI6MjEwNTkxMTcxNH0.sqGMj7NSQLOtwqmpaMFEgsjNn6jsw1BfH62wO7S0Jvw',
  );

  runApp(NoteApp());
}

class NoteApp extends StatelessWidget {
  const NoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LoginView());
  }
}
