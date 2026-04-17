import 'dart:async';
import 'package:flutter/material.dart';
import 'package:phanloairac/screens/login_screen.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  String otp = '';
  int seconds = 60;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    /// auto focus
    Future.delayed(const Duration(milliseconds: 300), () {
      _focusNode.requestFocus();
    });

    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    seconds = 60;

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (seconds == 0) {
        t.cancel();
      } else {
        setState(() {
          seconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFFF9),
      body: GestureDetector(
        onTap: () => _focusNode.requestFocus(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 10),

                /// BACK
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),

                const SizedBox(height: 80),

                /// TITLE
                const Text(
                  'Xác minh số điện thoại của bạn',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize:32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5D4C4C),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Chúng tôi đã gửi mã đến số của bạn +84...',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),

                const SizedBox(height: 60),

                /// OTP BOX
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(5, (index) {
                    return _otpBox(index);
                  }),
                ),

                const SizedBox(height: 20),

                /// RESEND + COUNTDOWN
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Tôi không nhận được mã '),
                    GestureDetector(
                      onTap: seconds == 0
                          ? () {
                              startTimer();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Đã gửi lại mã')),
                              );
                            }
                          : null,
                      child: Text(
                        seconds == 0 ? 'Gửi lại' : 'Gửi lại ($seconds)',
                        style: TextStyle(
                          color: seconds == 0
                              ? const Color(0xFF3E8E7E)
                              : Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height:50),

                /// BUTTON
                GestureDetector(
                  onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LoginScreen(),
                        ),
                      );
                    },
                  child: Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: otp.length == 5
                          ? const Color(0xFF3E8E7E)
                          : Colors.grey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        'Xác minh',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),

                /// INPUT ẨN
                Opacity(
                  opacity: 0,
                  child: TextField(
                    controller: _controller,
                    focusNode: _focusNode,
                    keyboardType: TextInputType.number,
                    maxLength: 5,
                    onChanged: (value) {
                      if (value.length > 5) return;
                      setState(() {
                        otp = value;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// OTP BOX + ANIMATION
  Widget _otpBox(int index) {
    bool isActive = otp.length == index;
    String digit = index < otp.length ? otp[index] : '';

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: 55,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(
          color: isActive ? const Color(0xFF3E8E7E) : Colors.black12,
          width: isActive ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: const Color(0xFF3E8E7E).withOpacity(0.2),
                  blurRadius: 8,
                  spreadRadius: 1,
                )
              ]
            : [],
      ),
      child: AnimatedScale(
        scale: isActive ? 1.1 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Text(
          digit,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}