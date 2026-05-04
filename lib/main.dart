import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth UI',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF8F8F8),
        fontFamily: 'Serif',
      ),
      home: const SignUpPage(),
    );
  }
}

// ==========================
// SIGN UP PAGE
// ==========================
class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 18),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.arrow_back, size: 28),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(height: 20),

                const Center(
                  child: Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                ),
                const Center(
                  child: Text(
                    'Sign up to continue',
                    style: TextStyle(fontSize: 15, color: Color(0xFF5B9BD5)),
                  ),
                ),

                const SizedBox(height: 50),

                const _InputLabel('Username'),
                const _CustomField(hint: 'Mahmoud Makky', showCheck: true),

                const SizedBox(height: 14),

                const _InputLabel('Email'),
                const _CustomField(hint: 'Makky@gmail.com', showCheck: true),

                const SizedBox(height: 14),

                const _InputLabel('Password'),
                const _CustomField(hint: 'JJSKI515@#', showCheck: true),

                const SizedBox(height: 42),

                Center(
                  child: SizedBox(
                    width: 265,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5B9BD5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 2,
                      ),
                      child: const Text(
                        'Sign up',
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                Row(
                  children: const [
                    Expanded(child: Divider(color: Color(0xFFB7C7D9))),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'Access Quickly',
                        style: TextStyle(
                          color: Color(0xFF4D83B8),
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: Color(0xFFB7C7D9))),
                  ],
                ),

                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    _SocialCircle(text: 'G', color: Colors.red),
                    _SocialCircle(text: 'in', color: Color(0xFF0A66C2)),
                    _SocialCircle(text: 'f', color: Color(0xFF1877F2)),
                  ],
                ),

                const SizedBox(height: 34),

                Center(
                  child: RichText(
                    text: const TextSpan(
                      text: 'Already have an account? ',
                      style: TextStyle(color: Colors.black54, fontSize: 14),
                      children: [
                        TextSpan(
                          text: 'Sign in',
                          style: TextStyle(
                            color: Color(0xFF2E6EB5),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================
// REUSABLE WIDGETS
// ==========================
class _InputLabel extends StatelessWidget {
  final String text;
  const _InputLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(color: Color(0xFF5B9BD5), fontSize: 15),
    );
  }
}

class _CustomField extends StatelessWidget {
  final String hint;
  final bool showCheck;

  const _CustomField({required this.hint, required this.showCheck});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.black, fontSize: 16),
        suffixIcon: showCheck
            ? const Icon(Icons.check, color: Color(0xFF4D83B8))
            : null,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFB7C7D9)),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF5B9BD5)),
        ),
      ),
    );
  }
}

class _SocialCircle extends StatelessWidget {
  final String text;
  final Color color;

  const _SocialCircle({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 22,
      backgroundColor: Colors.white,
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
