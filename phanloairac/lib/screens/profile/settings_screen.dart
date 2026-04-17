import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../widgets/app_bottom_nav.dart';
import 'account_settings_screen.dart';
import 'recurring_detail_screen.dart';
import '../home_screen.dart';

class SettingsScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const SettingsScreen({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    final items = [
      _SettingItem("Hồ sơ của tôi", LucideIcons.user),
      _SettingItem("Chi tiết định kỳ", LucideIcons.fileText),
      _SettingItem("Liên hệ với chúng tôi", LucideIcons.mail),
      _SettingItem("Điều khoản & Điều kiện", LucideIcons.file),
      _SettingItem("Chính sách bảo mật", LucideIcons.lock),
      _SettingItem("Về", LucideIcons.info),
      _SettingItem("Vị trí", LucideIcons.mapPin),
      _SettingItem("Đăng xuất", LucideIcons.logOut),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF2F8F83),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 35),

            /// HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (onBack != null) {
                        onBack!();
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    child: const Icon(Icons.arrow_back,
                        color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    "Hồ sơ người dùng",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// LIST
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(
                  color: Colors.white24,
                  height: 40,
                ),
                itemBuilder: (context, index) {
                  final item = items[index];

                  return _SettingTile(
                    item: item,
                    onTap: () {
                      _handleTap(context, item);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),

      /// BOTTOM NAV
     bottomNavigationBar: AppBottomNav(
  currentIndex: 3,
  onTap: (i) {
    if (i == 0) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (route) => false,
      );
    }
  },
),
    );
  }

  /// 🔥 HANDLE NAVIGATION
  void _handleTap(BuildContext context, _SettingItem item) {
    switch (item.title) {
      case "Hồ sơ của tôi":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const AccountSettingsScreen(),
          ),
        );
        break;
      case "Chi tiết định kỳ":
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const RecurringDetailScreen(),
          ),
        );
        break;
      case "Đăng xuất":
        debugPrint("Logout");
        break;

      default:
        debugPrint(item.title);
    }
  }
}

////////////////////////////////////////////////////////////
/// MODEL
class _SettingItem {
  final String title;
  final IconData icon;

  _SettingItem(this.title, this.icon);
}

////////////////////////////////////////////////////////////
/// TILE
class _SettingTile extends StatelessWidget {
  final _SettingItem item;
  final VoidCallback? onTap;

  const _SettingTile({
    required this.item,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(item.icon, color: const Color(0xFFB2FF59)),
          const SizedBox(width: 14),

          Expanded(
            child: Text(
              item.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ),

          const Icon(Icons.chevron_right, color: Colors.white54),
        ],
      ),
    );
  }
}