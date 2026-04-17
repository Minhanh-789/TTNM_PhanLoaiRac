import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../widgets/app_bottom_nav.dart';
import 'edit_profile_screen.dart';
import '../home_screen.dart';
import '../benefit_screen.dart';

class AccountSettingsScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const AccountSettingsScreen({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F3EF),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 35),

            /// HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      if (onBack != null) {
                        onBack!();
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(6),
                      child: Icon(Icons.arrow_back, color: Colors.black),
                    ),
                  ),
                  const SizedBox(width: 20),
                  const Text(
                    "Hồ sơ của tôi",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            /// CARD PROFILE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 100,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF4A9B84),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Stack(
                      children: [
                        const CircleAvatar(
                          radius: 28,
                          backgroundImage:
                              AssetImage("assets/images/profile.png"),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              LucideIcons.camera,
                              size: 14,
                              color: Colors.green,
                            ),
                          ),
                        )
                      ],
                    ),

                    const SizedBox(width: 20),

                    const Text(
                      "Nhóm 5",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 60),

            /// TITLE
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Chi tiết tài khoản",
                  style: TextStyle(
                    color: Color.fromARGB(203, 0, 0, 0),
                    fontSize: 14,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// LIST
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    _AccountTile(
                      icon: LucideIcons.user,
                      title: "Thông tin chung",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const EditProfileScreen(),
                          ),
                        );
                      },
                    ),
                    const Divider(height: 1),
                    _AccountTile(
                      icon: LucideIcons.lock,
                      title: "Mật khẩu",
                      onTap: () {
                        debugPrint("Mật khẩu");
                      },
                    ),
                    const Divider(height: 1),
                    _AccountTile(
                      icon: LucideIcons.mail,
                      title: "Thông tin liên lạc",
                      onTap: () {
                        debugPrint("Thông tin liên lạc");
                      },
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),
          ],
        ),
      ),

      /// BOTTOM NAV
     bottomNavigationBar: AppBottomNav(
  currentIndex: 4,
  onTap: (i) 
   {
    switch (i) {
      case 0:
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (_) => const HomeScreen(),
          ),
          (route) => false,
        );
        break;

      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const BenefitScreen(),
          ),
        );
        break;

      case 4:
        break; // đang ở settings
    }
  },
),
    );
  }
}

////////////////////////////////////////////////////////////
/// TILE
class _AccountTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  const _AccountTile({
    required this.icon,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: Colors.black54),
            const SizedBox(width: 12),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 15),
              ),
            ),

            const Icon(Icons.chevron_right,
                color: Colors.black38),
          ],
        ),
      ),
    );
  }
}