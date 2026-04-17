import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'home_screen.dart';
import '../widgets/app_bottom_nav.dart';
import 'benefit_screen.dart';
import 'profile/settings_screen.dart';

class RecycleOverviewScreen extends StatelessWidget {
  final VoidCallback? onBackToHome;
  final VoidCallback? onPlasticTap;
  final VoidCallback? onMetalTap;
  final VoidCallback? onWasteTap;
  final VoidCallback? onPaperTap;
  

  const RecycleOverviewScreen({
    super.key,
    this.onBackToHome,
    this.onPlasticTap,
    this.onMetalTap,
    this.onWasteTap,
    this.onPaperTap,
  });

  @override
  Widget build(BuildContext context) {
    final isEmbedded =
        onBackToHome != null ||
        onPlasticTap != null ||
        onMetalTap != null;

    final items = [
      _Item("Thép", "45 /kg", "assets/images/metal/thep.png"),
      _Item("Báo", "45 /kg", "assets/images/paper/giaybao.png"),
      _Item("Máy tính", "15 /kg", "assets/images/waste/maytinh.png"),
      _Item("Nhựa cứng", "19 /kg", "assets/images/plastic/cannhua.png"),
      _Item("Dây đồng", "245 /kg", "assets/images/metal/daydong.png"),
    ];

    final content = Column(
      children: [
        /// HEADER
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  if (onBackToHome != null) {
                    onBackToHome!();
                  } else {
                    Navigator.pop(context);
                  }
                },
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
                Text("Tìm kiếm tỷ lệ phế liệu"),
              ],
            ),
          ),
        ),

        const SizedBox(height: 28),

        /// CATEGORY (TAB CHUẨN)
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              const _CategoryItem(
                icon: LucideIcons.grid,
                label: "View all",
                isActive: true,
              ),

              _CategoryItem(
                icon: LucideIcons.package,
                onTap: () {
                  if (onPlasticTap != null) {
                    onPlasticTap!();
                    Navigator.pop(context);
                    return;
                  }
                  Navigator.pop(context, 1);
                },
              ),

              _CategoryItem(
                icon: LucideIcons.box,
                onTap: () {
                  if (onMetalTap != null) {
                    onMetalTap!();
                    Navigator.pop(context);
                    return;
                  }
                  Navigator.pop(context, 4);
                },
              ),

              _CategoryItem(
                icon: LucideIcons.cpu,
                onTap: () {
                  if (onWasteTap != null) {
                    onWasteTap!();
                    Navigator.pop(context);
                    return;
                  }
                  Navigator.pop(context, 2);
                },
              ),

              _CategoryItem(
                icon: LucideIcons.fileText,
                onTap: () {
                  if (onPaperTap != null) {
                    onPaperTap!();
                    Navigator.pop(context);
                    return;
                  }
                  Navigator.pop(context, 3);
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

    /// 🔥 GIỐNG PLASTIC
    if (isEmbedded) return content;

    return Scaffold(
      backgroundColor: const Color(0xFF2F8F83),
      body: SafeArea(child: content),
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
class _Item {
  final String title;
  final String price;
  final String image;

  _Item(this.title, this.price, this.image);
}

////////////////////////////////////////////////////////////
/// CATEGORY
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
/// ITEM CARD (ANIMATION GIỐNG TOÀN APP)
class _ItemCard extends StatefulWidget {
  final _Item item;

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
                        style: const TextStyle(
                            color: Colors.black54)),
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