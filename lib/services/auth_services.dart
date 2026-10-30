import 'package:supabase_flutter/supabase_flutter.dart';

class AuthServices {
  final supaAuth = Supabase.instance.client.auth;

  // SignUp
  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    final response = await supaAuth.signUp(email: email, password: password);
    return response;
  }

  // SignIn

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    final response = await supaAuth.signInWithPassword(
      email: email,
      password: password,
    );
    return response;
  }

  // LogOut

  Future<void> logOut() async {
    final response = await supaAuth.signOut();
  }
}
