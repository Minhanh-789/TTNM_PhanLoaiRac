import 'package:flutter/material.dart';

class PaperGuidelineScreen extends StatefulWidget {
  const PaperGuidelineScreen({super.key});

  @override
  State<PaperGuidelineScreen> createState() =>
      _PaperGuidelineScreenState();
}

class _PaperGuidelineScreenState
    extends State<PaperGuidelineScreen> {
  bool isDo = true; // 🔥 toggle

  @override
  Widget build(BuildContext context) {
    final bgColor =
        isDo ? const Color(0xFF4A9B84) : const Color(0xFFE79A9A);

    final items = isDo
        ? [
            "Recycle clean and dry paper (e.g., newspapers, magazines, and office paper",
            "Flatten cardboard boxes to save space.",
            "Remove staples, paper clips, and other non-paper materials.",
            "Follow local rules for separating paper by type (e.g., cardboard vs. mixed paper",
            "Reuse paper whenever possible before recycling.",
            "Store paper in a dry place to prevent contamination.",
            "Check if your local facility accepts shredded paper (bag it if required).",
          ]
        : [
            "Don’t recycle wet or soiled paper (e.g., greasy pizza boxes).",
            "Don’t mix coated or laminated paper with recyclables.",
            "Don’t recycle receipts, as they often contain non-recyclable thermal paper.",
            "Don’t include tissues, napkins, or paper towels.",
            "Don’t add food packaging with plastic liners (e.g., juice cartons) unless specified.",
            "Don’t mix paper with plastic or metal waste.",
            "Don’t forget to remove excess tape from cardboard.",
          ];

    return Scaffold(
      backgroundColor: bgColor,

      body: SafeArea(
        child: Column(
          children: [
            /// HEADER
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back,
                        color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// IMAGE (bạn thay ảnh nếu muốn)
            Image.asset(
              "assets/images/benefit/benefit.png",
              height: 150,
            ),

            const SizedBox(height: 20),

            /// CONTENT
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color(0xFFF2F3EF),
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  children: [
                    /// HEADER ROW
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Paper",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600),
                        ),

                        /// 🔥 TOGGLE BUTTON
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isDo = !isDo;
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: isDo
                                  ? Colors.green
                                  : Colors.red,
                              borderRadius:
                                  BorderRadius.circular(20),
                            ),
                            child: Text(
                              isDo ? "Do" : "Don't",
                              style: const TextStyle(
                                  color: Colors.white),
                            ),
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 16),

                    /// LIST
                    Expanded(
                      child: ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (_, i) {
                          return Padding(
                            padding:
                                const EdgeInsets.only(bottom: 12),
                            child: Row(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  isDo
                                      ? Icons.check_circle
                                      : Icons.close,
                                  color: isDo
                                      ? Colors.green
                                      : Colors.red,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    items[i],
                                    style: const TextStyle(
                                        color: Colors.black54),
                                  ),
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}