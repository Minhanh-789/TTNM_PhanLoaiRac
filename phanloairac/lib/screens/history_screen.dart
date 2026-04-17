import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/app_bottom_nav.dart';
import 'home_screen.dart';
import 'benefit_screen.dart';
import 'profile/settings_screen.dart';


class HistoryScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const HistoryScreen({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    final items = [
      _HistoryItem("Hôm nay 5kg", "assets/images/metal/can.png"),
      _HistoryItem("Hôm nay 10kg", "assets/images/paper/giaybao.png"),
      _HistoryItem("Hôm nay 20kg", "assets/images/waste/dienthoai.png"),
      _HistoryItem("Hôm nay 30kg", "assets/images/plastic/goisua.png"),
      _HistoryItem("Hôm nay 10kg", "assets/images/plastic/baonilon.png"),
      _HistoryItem("Hôm nay 12kg", "assets/images/paper/cocgiay.png"),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF2F8F83),

      body: SafeArea(
        child: Column(
          children: [
            /// HEADER
            Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),

      const SizedBox(width: 12),

      const Text(
        "Lịch sử",
        style: TextStyle(
          fontSize: 22,
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  ),
),

            /// SEARCH
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  children: [
                    Icon(LucideIcons.search, color: Colors.green),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 18),

            /// GRID
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: items.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  return _HistoryCard(item: items[index]);
                },
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: AppBottomNav(
        currentIndex: 3,
        onTap: (i) {
  switch (i) {
    case 0:
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (route) => false,
      );
      break;

    case 3:
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const BenefitScreen()),
      );
      break;

    case 4:
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SettingsScreen()),
      );
      break;
  }
},
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// MODEL
class _HistoryItem {
  final String title;
  final String image;

  _HistoryItem(this.title, this.image);
}

////////////////////////////////////////////////////////////
/// CARD
class _HistoryCard extends StatefulWidget {
  final _HistoryItem item;

  const _HistoryCard({required this.item});

  @override
  State<_HistoryCard> createState() => _HistoryCardState();
}

class _HistoryCardState extends State<_HistoryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.95,
      upperBound: 1,
    )..value = 1;
    super.initState();
  }

  void _tapDown(_) => _controller.reverse();
  void _tapUp(_) => _controller.forward();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _tapDown,
      onTapUp: _tapUp,
      onTapCancel: () => _controller.forward(),
      child: ScaleTransition(
        scale: _controller,
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFFEAF5E3),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20)),
                  child: Image.asset(
                    widget.item.image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: const BoxDecoration(
                  color: Color(0xFFB2FF59),
                  borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(20)),
                ),
                child: Center(
                  child: Text(
                    widget.item.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}