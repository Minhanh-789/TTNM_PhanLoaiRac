import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'plastic_screen.dart';
import 'waste_screen.dart';
import '../widgets/app_bottom_nav.dart';
import 'paper_screen.dart';
import 'metal_screen.dart';
import 'profile/settings_screen.dart';
import 'history_screen.dart';
import 'benefit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0; // 0: home, 1: plastic, 2: waste, 3: paper, 4: metal
  late final PageController _pageController;
  bool _isAnimatingTab = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedTab);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _switchTab(int tab) async {
    if (tab == _selectedTab || _isAnimatingTab) return;

    setState(() {
      _selectedTab = tab;
      _isAnimatingTab = true;
    });

    await _pageController.animateToPage(
      tab,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutQuart,
    );

    if (!mounted) return;
    setState(() {
      _isAnimatingTab = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _HomeDashboard(
        onPlasticTap: () {
          _switchTab(1);
        },
        onWasteTap: () {
          _switchTab(2);
        },
        onPaperTap: () {
          _switchTab(3);
        },
        onMetalTap: () {
          _switchTab(4);
        },

        
      ),
      PlasticScreen(
        onBackToHome: () {
          _switchTab(0);
        },
        onSwitchToWaste: () {
          _switchTab(2);
        },
        onMetalTap: () {
          _switchTab(4);
        },
        onPaperTap: () {
          _switchTab(3);
        },
      ),
      WasteScreen(
        onBackToHome: () {
          _switchTab(0);
        },
        onSwitchToPlastic: () {
          _switchTab(1);
        },
        onMetalTap: () {
          _switchTab(4);
        },
        onPaperTap: () {
          _switchTab(3);
        },
      ),
      PaperScreen(
        onBackToHome: () {
          _switchTab(0);
        },
        onSwitchToPlastic: () {
          _switchTab(1);
        },
        onMetalTap: () {
          _switchTab(4);
        },
        onWasteTap: () {
          _switchTab(2);
        },
      ),
      MetalScreen(
        onBackToHome: () {
          _switchTab(0);
        },
        onSwitchToPlastic: () {
          _switchTab(1);
        },
        onPaperTap: () {
          _switchTab(3);
        },
        onWasteTap: () {
          _switchTab(2);
        },
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF2F8F83),
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          onPageChanged: (_) {},
          children: pages,
        ),
      ),
      bottomNavigationBar: AppBottomNav(
  currentIndex: 0,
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

class _HomeDashboard extends StatelessWidget {
  final VoidCallback onPlasticTap;
  final VoidCallback onWasteTap;
  final VoidCallback onPaperTap;
  final VoidCallback onMetalTap;

  const _HomeDashboard({
    required this.onPlasticTap,
    required this.onWasteTap,
    required this.onPaperTap,
    required this.onMetalTap,
  });

  @override
  Widget build(BuildContext context) {
    final guideIcons = [
      HugeIcons.strokeRoundedMilkBottle,
      HugeIcons.strokeRoundedBatteryFull,
      HugeIcons.strokeRoundedAbacus,
      HugeIcons.strokeRoundedTShirt,
      HugeIcons.strokeRoundedAcceleration,
      HugeIcons.strokeRoundedRecord,
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
              const SizedBox(height: 20),

              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Green ',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B5E20),
                          ),
                        ),
                        TextSpan(
                          text: 'HaMaDa',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF8BC34A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(LucideIcons.bell,
                          color: Colors.white, size: 26),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SettingsScreen(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Color(0xFFB2FF59),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            LucideIcons.user,
                            size: 20,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 20),

              /// GREETING
              const Text(
                'Hello, user',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              const Text(
                'Hãy cùng đóng góp cho trái đất của chúng ta.',
                style: TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 16),

              /// LOCATION
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  children: [
                    Icon(LucideIcons.mapPin,
                        color: Color(0xFF4CAF50)),
                    SizedBox(width: 8),
                    Text('DaNang, VietNam'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// TITLE
              const Text(
                'Cẩm nang tái chế',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 12),

              /// ICON LIST (đã làm đẹp hơn)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) {
                  return GestureDetector(
                    onTap: () {
                      if (index == 0) {
                        onPlasticTap();
                      }
                      if (index == 1) {
                        onWasteTap();
                      }
                      if (index == 2) {
                        onPaperTap();
                      }
                      if (index == 3) {
                        onMetalTap();
                      }
                    },
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFFB2FF59),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Icon(
                        guideIcons[index],
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),

              /// GRID
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.only(top: 8),
                  itemCount: items.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1.1,
                  ),
                  itemBuilder: (context, index) {
                    return _ModernCard(items[index]);
                  },
                ),
              ),
        ],
      ),
    );
  }
}

/// ================= DATA =================
class HomeItem {
  final String value;
  final String title;
  final IconData icon;
  final Color bgColor;
  final Color iconColor;

  HomeItem({
    required this.value,
    required this.title,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
  });
}

final items = [
  HomeItem(
    value: "0.00",
    title: "Green Point",
    icon: Icons.local_activity_rounded,
    bgColor: Color(0xFFF3F4F6),
    iconColor: Colors.purple,
  ),
  HomeItem(
    value: "0",
    title: "Pickups",
    icon: Icons.local_shipping_rounded,
    bgColor: Color(0xFFFFE4E6),
    iconColor: Colors.orange,
  ),
  HomeItem(
    value: "0",
    title: "Fuel Saved",
    icon: Icons.local_gas_station_rounded,
    bgColor: Color(0xFFFFF7ED),
    iconColor: Colors.deepOrange,
  ),
  HomeItem(
    value: "0",
    title: "CO2 Saved",
    icon: Icons.cloud_outlined,
    bgColor: Color(0xFFE0F2FE),
    iconColor: Colors.blue,
  ),
  HomeItem(
    value: "0",
    title: "Trees Saved",
    icon: Icons.park_outlined,
    bgColor: Color(0xFFDCFCE7),
    iconColor: Colors.green,
  ),
  HomeItem(
    value: "0",
    title: "Waste",
    icon: Icons.delete_outline,
    bgColor: Color(0xFFFEF9C3),
    iconColor: Colors.amber,
  ),
];

/// ================= CARD =================
class _ModernCard extends StatelessWidget {
  final HomeItem item;

  const _ModernCard(this.item);

  @override
  @override
Widget build(BuildContext context) {
  return GestureDetector(
    onTap: () {
      if (item.title == "Green Point") {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const HistoryScreen(),
          ),
        );
      }
    },
    child: Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: item.bgColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: item.iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              item.icon,
              size: 32,
              color: item.iconColor,
            ),
          ),
          const Spacer(),
          Text(
            item.value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.title,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    ),
  );
}
}