import 'package:flutter/material.dart';

class RecurringDetailScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const RecurringDetailScreen({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F3EF),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),

              /// HEADER
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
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
                        child: Icon(Icons.arrow_back),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Chi tiết định kỳ",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2F8F83),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// FORM
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: const [
                    _Field(label: "Họ và tên", value: "Nhom5"),
                    _Field(label: "Email", value: "Nhom5@gmail.com"),
                    _Field(label: "Tên doanh nghiệp", value: "Green HaMaDa"),
                    _Field(label: "GST Không (tùy chọn)", value: "587849289"),
                    _Field(label: "Ngày sinh", value: "1- May- 2004"),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// BUTTON
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GestureDetector(
                  onTap: () {
                    debugPrint("Đăng ký doanh nghiệp");
                  },
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF4A9B84),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(
                      child: Text(
                        "Đăng ký doanh nghiệp của bạn",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// FIELD
class _Field extends StatelessWidget {
  final String label;
  final String value;

  const _Field({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                )
              ],
            ),
            alignment: Alignment.centerLeft,
            child: Text(value),
          ),
        ],
      ),
    );
  }
}