import 'package:flutter/material.dart';
import 'login_screen.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFFF9), // 🎯 màu Figma
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 140),

              /// ===== TITLE =====
              RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'Green ',
                      style: TextStyle(
                        fontSize: 52,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B5E20),
                      ),
                    ),
                    TextSpan(
                      text: 'HaMaDa',
                      style: TextStyle(
                        fontSize: 52,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF7CB342),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// ===== LOGO =====
              Image.asset(
                'assets/images/logo1.png',
                width: 160,
              ),

              const SizedBox(height: 30),

              /// ===== TEXT =====
              const Text(
                'Khám phá ứng dụng',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4E4E4E),
                ),
              ),

              const SizedBox(height: 30),

              /// ===== GOOGLE =====
                  _button(
                    icon: const CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.white,
                      child: Text(
                        'G',
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    text: 'Tiếp tục với Google',
                  ),
                  const SizedBox(height: 15     ),
                  /// ===== APPLE =====
                  _button(
                    icon: const Icon(
                      Icons.apple,
                      color: Colors.black,
                      size: 22,
                    ),
                    text: 'Tiếp tục với Apple',
                  ),
                  const SizedBox(height: 15),
                  /// ===== EMAIL =====
                  _button(
                    icon: const Icon(
                      Icons.email_rounded,
                      color: Color(0xFF37ADA0),
                      size: 22,
                    ),
                    text: 'Tiếp tục với Email',
                  ),

              const Spacer(),

              /// ===== LOGIN LINK =====
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Bạn đã có tài khoản? ',
                    style: TextStyle(color: Colors.black54),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LoginScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Đăng nhập',
                      style: TextStyle(
                        color: Color(0xFF8BC34A),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  /// ===== BUTTON WIDGET =====
 static Widget _button({
  required Widget icon,
  required String text,
}) {
  return Container(
    height: 52,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(30),
      border: Border.all(color: Colors.black12),
    ),
    child: Row(
      children: [
        const SizedBox(width: 16),
        icon,
        const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    ),
  );
}
}