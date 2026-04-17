import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'waste_screen.dart';
import '../widgets/app_bottom_nav.dart';
import 'paper_screen.dart';
import 'metal_screen.dart';
import 'recycle_overview_screen.dart';
import  'home_screen.dart';
import 'benefit_screen.dart';
import 'profile/settings_screen.dart';

class PlasticScreen extends StatelessWidget {
  final VoidCallback? onBackToHome;
  final VoidCallback? onSwitchToWaste;
  final VoidCallback? onPaperTap;
  final VoidCallback? onMetalTap;
  final VoidCallback? onRecycleOverviewTap;

  const PlasticScreen({
    super.key,
    this.onBackToHome,
    this.onSwitchToWaste,
    this.onPaperTap,
    this.onMetalTap,
    this.onRecycleOverviewTap,
  });

  @override
  Widget build(BuildContext context) {
    final isEmbedded = onBackToHome != null || onSwitchToWaste != null;
    final items = [
      PlasticItem(
        title: "Gói sữa",
        price: "10 /kg",
        image: "assets/images/plastic/goisua.png",
        onTap: () {},
      ),
      PlasticItem(
        title: "Bao ni-lon",
        price: "5 /kg",
        image: "assets/images/plastic/baonilon.png",
        onTap: () {},
      ),
      PlasticItem(
        title: "Can nhựa",
        price: "19 /kg",
        image: "assets/images/plastic/cannhua.png",
        onTap: () {},
      ),
      PlasticItem(
        title: "Nhựa hỗn hợp",
        price: "13 /kg",
        image: "assets/images/plastic/nhuahonhop.png",
        onTap: () {},
      ),
      PlasticItem(
        title: "Tấm sợi",
        price: "7 /kg",
        image: "assets/images/plastic/tamsoi.png",
        onTap: () {},
      ),
    ];

    final content = Column(
      children: [
        /// HEADER
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              GestureDetector(
                onTap: onBackToHome,
                child: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              const SizedBox(width: 12),
              const Text(
                "Quy đổi",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              const Icon(LucideIcons.shoppingCart,
                  color: Color(0xFFB2FF59)),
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
                SizedBox(width: 10),
                Text("plastic"),
              ],
            ),
          ),
        ),

        const SizedBox(height: 28),

        /// CATEGORY (🔥 FIX Ở ĐÂY)
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              _CategoryItem(
                icon: LucideIcons.grid,
                onTap: () async {
                  final selectedTab = await Navigator.push<int>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RecycleOverviewScreen(),
                    ),
                  );
                  if (selectedTab == 2 && onSwitchToWaste != null) {
                    onSwitchToWaste!();
                  }
                  if (selectedTab == 3 && onPaperTap != null) {
                    onPaperTap!();
                  }
                  if (selectedTab == 4 && onMetalTap != null) {
                    onMetalTap!();
                  }
                },
              ),
              _CategoryItem(
                  icon: LucideIcons.package,
                  label: "plastic",
                  isActive: true),
              _CategoryItem(
                icon: LucideIcons.box,
                onTap: () {
                  if (onMetalTap != null) {
                    onMetalTap!();
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MetalScreen()),
                  );
                },
              ),

              _CategoryItem(
                icon: LucideIcons.cpu,
                onTap: () {
                  if (onSwitchToWaste != null) {
                    onSwitchToWaste!();
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WasteScreen(),
                    ),
                  );
                },
              ),
              _CategoryItem(
                icon: LucideIcons.fileText,
                onTap: () {
                  if (onPaperTap != null) {
                    onPaperTap!();
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PaperScreen()),
                  );
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        /// LIST
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: items.map((e) => _ItemCard(item: e)).toList(),
          ),
        ),
      ],
    );

    if (isEmbedded) {
      return content;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF2F8F83),
      body: SafeArea(
        child: content,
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
} 
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// MODEL
class PlasticItem {
  final String title;
  final String price;
  final String image;
  final VoidCallback onTap;

  PlasticItem({
    required this.title,
    required this.price,
    required this.image,
    required this.onTap,
  });
}

////////////////////////////////////////////////////////////
/// CATEGORY (🔥 FIX override + onTap)
class _CategoryItem extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final String? label;
  final VoidCallback? onTap;

  const _CategoryItem({
    required this.icon,
    this.isActive = false,
    this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        height: 44,
        decoration: BoxDecoration(
          color: isActive
              ? const Color(0xFFB2FF59)
              : Colors.green.shade700,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon,
                size: 20,
                color: isActive ? Colors.black : Colors.white),
            if (label != null) ...[
              const SizedBox(width: 6),
              Text(
                label!,
                style: TextStyle(
                  color: isActive ? Colors.black : Colors.white,
                ),
              )
            ]
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// ITEM CARD
class _ItemCard extends StatefulWidget {
  final PlasticItem item;

  const _ItemCard({required this.item});

  @override
  State<_ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<_ItemCard>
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
      onTap: widget.item.onTap,
      onTapDown: _tapDown,
      onTapUp: _tapUp,
      onTapCancel: () => _controller.forward(),
      child: ScaleTransition(
        scale: _controller,
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F2F2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Image.asset(widget.item.image, width: 80, height: 80),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.item.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.w600)),
                    Text(widget.item.price,
                        style: const TextStyle(color: Colors.black54)),
                  ],
                ),
              ),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.green),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.add, color: Colors.green),
              )
            ],
          ),
        ),
      ),
    );
  }
}