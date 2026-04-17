import 'package:flutter/material.dart';
import 'plastic_guideline_screen.dart';

class BenefitPlasticDetailScreen extends StatefulWidget {
  const BenefitPlasticDetailScreen({super.key});

  @override
  State<BenefitPlasticDetailScreen> createState() =>
      _BenefitPlasticDetailScreenState();
}

class _BenefitPlasticDetailScreenState
    extends State<BenefitPlasticDetailScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _rotateController;

  late Animation<double> _fade;
  late Animation<Offset> _slide;
  late Animation<double> _scale;
  late Animation<double> _rotate;

  @override
  void initState() {
    super.initState();

    /// 🔹 Controller UI (chạy 1 lần)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    /// 🔹 Controller rotation (loop)
    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _scale = Tween<double>(
      begin: 0.9,
      end: 1,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _rotate = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_rotateController);

    /// 🔥 chạy animation
    _controller.forward();      // UI chạy 1 lần
    _rotateController.repeat(); // chỉ quay loop
  }

  @override
  void dispose() {
    _controller.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6EC1B6),

      body: SafeArea(
        child: Column(
          children: [
            /// HEADER
            FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Stack(
                  children: [
                    SizedBox(
                      height: 300,
                      child: Center(
                        child: RotationTransition(
                          turns: _rotate,
                          child: Image.asset(
                            "assets/images/benefit/benefit.png",
                            height: 240,
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      top: 10,
                      left: 10,
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        child: const CircleAvatar(
                          backgroundColor: Colors.white24,
                          child: Icon(Icons.arrow_back,
                              color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// CONTENT
            Expanded(
              child: SlideTransition(
                position: _slide,
                child: FadeTransition(
                  opacity: _fade,
                  child: Container(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      20,
                      20,
                      MediaQuery.of(context).padding.bottom + 20,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF2F3EF),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "How to Recycle Plastic",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius:
                                      BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  "Yellow container",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12),
                                ),
                              )
                            ],
                          ),

                          const SizedBox(height: 12),

                          const Text("• Check recycling symbol"),
                          const Text("• Clean food or liquids"),
                          const Text("• Sort by type"),
                          const Text("• Dispose at bins"),

                          const SizedBox(height: 20),

                          const Text(
                            "Benefit",
                            style: TextStyle(
                                fontWeight: FontWeight.w600),
                          ),

                          const SizedBox(height: 10),

                          const Text(
                            "1. Environmental Impact\nRecycling reduces pollution and saves resources.\n",
                            style: TextStyle(
                                color: Colors.black54),
                          ),

                          const Text(
                            "2. Economic Efficiency\nSupports circular economy and reduces costs.",
                            style: TextStyle(
                                color: Colors.black54),
                          ),

                          const SizedBox(height: 40),

                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const PlasticGuidelineScreen(),
                                ),
                              );
                            },
                            child: Container(
                              height: 50,
                              decoration: BoxDecoration(
                                color: const Color(0xFF4A9B84),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Center(
                                child: Text(
                                  "View Guidelines",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}