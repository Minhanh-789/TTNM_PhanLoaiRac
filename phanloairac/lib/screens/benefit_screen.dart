import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../widgets/app_bottom_nav.dart';

// 🔥 IMPORT 5 SCREEN
import 'benefit_plastic_detail_screen.dart';
import 'benefit_paper_detail_screen.dart';
import 'benefit_glass_detail_screen.dart';
import 'benefit_metal_detail_screen.dart';
import 'benefit_organic_detail_screen.dart';

class BenefitScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const BenefitScreen({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    final items = [
      _BenefitItem("Plastic",
          "Reduces 80% energy vs new production",
          LucideIcons.package, Colors.greenAccent),

      _BenefitItem("Paper",
          "Saves 17 trees per ton recycled",
          LucideIcons.fileText, Colors.orangeAccent),

      _BenefitItem("Glass",
          "100% recyclable, infinitely sustainable",
          LucideIcons.wine, Colors.green),

      _BenefitItem("Metal", // 🔥 sửa Meta -> Metal
          "Saves 95% of mining carbon emissions",
          LucideIcons.box, Colors.blueGrey),

      _BenefitItem("Organic",
          "Prevents methane from landfill decay",
          LucideIcons.leaf, Colors.teal),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF2F8F83),

      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),

            /// HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  InkWell(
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
                  const SizedBox(width: 10),
                  const Text(
                    "Lợi ích tái chế",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// LIST
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: items
                    .map((e) => _BenefitCard(item: e))
                    .toList(),
              ),
            ),

            /// IMAGE CARD (🔥 fix asset lỗi nếu chưa có thì comment lại)
            // Container(
            //   margin: const EdgeInsets.all(30),
            //   height: 140,
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(20),
            //     image: const DecorationImage(
            //       image: AssetImage("assets/images/forest.png"),
            //       fit: BoxFit.cover,
            //     ),
            //   ),
            // ),
          ],
        ),
      ),

      bottomNavigationBar: AppBottomNav(
        currentIndex: 3,
        onTap: (i) {
          if (i == 0) {
            Navigator.popUntil(context, (route) => route.isFirst);
          }
        },
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// MODEL
class _BenefitItem {
  final String title;
  final String desc;
  final IconData icon;
  final Color color;

  _BenefitItem(this.title, this.desc, this.icon, this.color);
}

////////////////////////////////////////////////////////////
/// CARD (🔥 FIX QUAN TRỌNG)
class _BenefitCard extends StatelessWidget {
  final _BenefitItem item;

  const _BenefitCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        switch (item.title) {
          case "Plastic":
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const BenefitPlasticDetailScreen()));
            break;

          case "Paper":
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const BenefitPaperDetailScreen()));
            break;

          case "Glass":
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const BenefitGlassDetailScreen()));
            break;

          case "Metal":
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const BenefitMetalDetailScreen()));
            break;

          case "Organic":
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const BenefitOrganicDetailScreen()));
            break;
        }
      },

      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: item.color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(item.icon, color: Colors.black87),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(item.desc,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.black54)),
                ],
              ),
            ),

            const Icon(Icons.chevron_right, color: Colors.black38)
          ],
        ),
      ),
    );
  }
}