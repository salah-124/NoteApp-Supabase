import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:supabase_test_note_app/home_view.dart';
import 'package:supabase_test_note_app/services/auth_services.dart';
import 'package:supabase_test_note_app/shared/coustom_buuton.dart';
import 'package:supabase_test_note_app/shared/coustom_text.dart';
import 'package:supabase_test_note_app/shared/coustom_text_feild.dart';
import 'package:supabase_test_note_app/signup_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _HomeViewState();
}

class _HomeViewState extends State<LoginView> {
  final TextEditingController emailControler = TextEditingController();
  final TextEditingController passwordControler = TextEditingController();
  final AuthServices authServices = AuthServices();
  final GlobalKey<FormState> formKey = GlobalKey();
  bool isLoading = false;
  Future<void> login() async {
    try {
      if (formKey.currentState!.validate()) {
        setState(() {
          isLoading = true;
        });
        final data = await authServices.signIn(
          email: emailControler.text.trim(),
          password: passwordControler.text,
        );
        setState(() {
          isLoading = false;
        });
        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeView()),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Something went wrong: $e')));
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Gap(180),
                Image.asset('assets/logo.png'),
                Gap(80),
                Gap(10),
                CoustomText(
                  text: 'Wellcome,Back . . . LogIn Now',
                  color: Colors.black,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                ),
                Gap(15),
                CoustomTextFeild(
                  hintText: 'Email',
                  controller: emailControler,
                  obscureText: false,
                ),
                Gap(20),
                CoustomTextFeild(
                  hintText: 'Password',
                  controller: passwordControler,
                  obscureText: true,
                ),
                Gap(50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CoustomBuuton(text: 'LogIn', onTap: login),
                    CoustomBuuton(
                      text: 'SignUp',
                      onTap: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => SignupView()),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
