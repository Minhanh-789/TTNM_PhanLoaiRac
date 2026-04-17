import 'package:flutter/material.dart';

class metalGuidelineScreen extends StatefulWidget {
  const metalGuidelineScreen({super.key});

  @override
  State<metalGuidelineScreen> createState() =>
      _metalGuidelineScreenState();
}

class _metalGuidelineScreenState
    extends State<metalGuidelineScreen> {
  bool isDo = true; // 🔥 toggle

  @override
  Widget build(BuildContext context) {
    final bgColor =
        isDo ? const Color(0xFF4A9B84) : const Color(0xFFE79A9A);

    final items = isDo
        ? [
            "Rinse metal containers to remove food or liquid residue.",
            "Separate by color (clear, green, brown) if required by your facility.",
            "Remove metal lids or caps and recycle them separately",
            "Use designated bins or recycling centers for glass.",
            "Recycle only glass bottles and jars (no windows or cookware).",
            "Check local guidelines for glass recycling specifics.",
            "Handle glass carefully to avoid breaking it before disposal.",
          ]
        : [
            "Rinse glass containers to remove food or liquid residue.",
            "Separate by color (clear, green, brown) if required by your facility.",
            "Remove metal lids or caps and recycle them separately.",
            "Use designated bins or recycling centers for glass.",
            "Recycle only glass bottles and jars (no windows or cookware).",
            "Check local guidelines for glass recycling specifics.",
            "Handle glass carefully to avoid breaking it before disposal.",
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
                          "Metal",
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