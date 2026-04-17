import 'package:flutter/material.dart';
import 'package:phanloairac/screens/signup_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFFF9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              /// ===== BACK =====
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),

              const SizedBox(height: 20),

              /// ===== TITLE =====
              const Text(
                'Đăng nhập',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5D4C4C),
                ),
              ),

              const SizedBox(height: 50),

              /// ===== EMAIL =====
              const Text('Địa chỉ email'),
              const SizedBox(height: 8),

              _inputField(
                controller: _emailController,
                hint: 'xinchao@gmail.com',
                suffix: const Icon(Icons.check_circle, color: Colors.green),
              ),

              const SizedBox(height: 20),

              /// ===== PASSWORD =====
              const Text('Mật khẩu'),
              const SizedBox(height: 8),

              _inputField(
                controller: _passController,
                obscure: _obscure,
                hint: '••••••••',
                suffix: IconButton(
                  icon: Icon(
                    _obscure ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscure = !_obscure;
                    });
                  },
                ),
              ),

              const SizedBox(height: 8),

              /// ===== FORGOT =====
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Quên mật khẩu',
                    style: TextStyle(color: Colors.black54),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// ===== LOGIN BUTTON =====
              GestureDetector(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                      (route) => false,
                    );
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3E8E7E),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'Đăng nhập',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// ===== DIVIDER =====
              Row(
                children: const [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('Hoặc đăng nhập với'),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 50),

              /// ===== SOCIAL =====
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _social(Icons.facebook, Colors.blue),
                  _social(Icons.g_mobiledata, Colors.red),
                  _social(Icons.apple, Colors.black),
                ],
              ),

              const Spacer(),

              /// ===== SIGN UP =====
              Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    const Text(
      'Bạn chưa có tài khoản? ',
      style: TextStyle(color: Colors.black54),
    ),
    GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const SignupScreen(),
          ),
        );
      },
      child: const Text(
        'Đăng kí',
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

  /// ===== INPUT =====
  Widget _inputField({
    required TextEditingController controller,
    String? hint,
    Widget? suffix,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        suffixIcon: suffix,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
    );
  }

  /// ===== SOCIAL BUTTON =====
  Widget _social(IconData icon, Color color) {
    return Container(
      width: 70,
      height: 50,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: color),
    );
  }
}