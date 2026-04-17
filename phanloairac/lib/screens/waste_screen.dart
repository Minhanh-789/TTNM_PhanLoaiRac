import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'plastic_screen.dart';
import '../widgets/app_bottom_nav.dart';
import 'metal_screen.dart';
import 'paper_screen.dart';
import 'recycle_overview_screen.dart';
import 'home_screen.dart';
import 'benefit_screen.dart';
import 'profile/settings_screen.dart';

class WasteScreen extends StatelessWidget {
  final VoidCallback? onBackToHome;
  final VoidCallback? onSwitchToPlastic;
  final VoidCallback? onPaperTap;
  final VoidCallback? onMetalTap;

  const WasteScreen({
    super.key,
    this.onBackToHome,
    this.onSwitchToPlastic,
    this.onPaperTap,
    this.onMetalTap,
  });

  @override

  Widget build(BuildContext context) {
    final isEmbedded = onBackToHome != null || onSwitchToPlastic != null;

    final items = [
      WasteItem(
        title: "Máy tính",
        price: "15 /kg",
        image: "assets/images/waste/maytinh.png",
        onTap: () {},
      ),
      WasteItem(
        title: "Điện thoại",
        price: "25 /kg",
        image: "assets/images/waste/dienthoai.png",
        onTap: () {},
      ),
      WasteItem(
        title: "Bình ắc quy",
        price: "50 /kg",
        image: "assets/images/waste/binhacquy.png",
        onTap: () {},
      ),
      WasteItem(
        title: "Ti vi",
        price: "38 /kg",
        image: "assets/images/waste/tivi.png",
        onTap: () {},
      ),
      WasteItem(
        title: "CPU",
        price: "60 /kg",
        image: "assets/images/waste/cpu.png",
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
                child: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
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
                  color: Color(0xFFB2FF59), size: 26),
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
                Icon(LucideIcons.search, color: Colors.green, size: 20),
                SizedBox(width: 10),
                Text("Waste", style: TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ),

        const SizedBox(height: 28),

        /// CATEGORY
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
                  if (selectedTab == 1 && onSwitchToPlastic != null) {
                    onSwitchToPlastic!();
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
                onTap: () {
                  if (onSwitchToPlastic != null) {
                    onSwitchToPlastic!();
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PlasticScreen()),
                  );
                },
              ),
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
              const _CategoryItem(
                icon: LucideIcons.cpu,
                label: "waste",
                isActive: true,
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
class WasteItem {
  final String title;
  final String price;
  final String image;
  final VoidCallback onTap;

  WasteItem({
    required this.title,
    required this.price,
    required this.image,
    required this.onTap,
  });
}

////////////////////////////////////////////////////////////
/// CATEGORY (GIỮ NGUYÊN)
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
          color: isActive ? const Color(0xFFB2FF59) : Colors.green.shade700,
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
                  fontSize: 13,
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
/// ITEM CARD (GIỮ NGUYÊN ANIMATION)
class _ItemCard extends StatefulWidget {
  final WasteItem item;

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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F2F2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  widget.item.image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.item.title,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(widget.item.price,
                        style: const TextStyle(
                            fontSize: 12, color: Colors.black54)),
                  ],
                ),
              ),

              GestureDetector(
                onTap: () {
                  debugPrint("Add ${widget.item.title}");
                },
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.green),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.add,
                      size: 18, color: Colors.green),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}