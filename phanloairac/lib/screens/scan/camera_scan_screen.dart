import 'package:flutter/material.dart';
import '../../models/waste_category.dart';

import 'package:phanloairac/screens/scan/scan_result_screen.dart';


class CameraScanScreen extends StatelessWidget {
  const CameraScanScreen({
    super.key,
    this.result,
    this.imagePath,
  });

  final WasteCategory? result;
  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          /// 🔥 TOP BAR (FLASH)
          Container(
            height: 100,
            padding: const EdgeInsets.only(top: 40, left: 20),
            alignment: Alignment.topLeft,
            child: const Icon(
              Icons.flash_off,
              color: Colors.white,
              size: 26,
            ),
          ),

          /// 🔥 CAMERA VIEW
          Expanded(
            child: Stack(
              children: [
                /// IMAGE
                Positioned.fill(
                  child: Image.asset(
                    imagePath ?? 'assets/images/scan.png',
                    fit: BoxFit.cover,
                  ),
                ),

                /// SCAN FRAME (4 góc giống camera)
                Center(
                  child: SizedBox(
                    width: 220,
                    height: 220,
                    child: Stack(
                      children: [
                        _corner(top: 0, left: 0),
                        _corner(top: 0, right: 0),
                        _corner(bottom: 0, left: 0),
                        _corner(bottom: 0, right: 0),
                      ],
                    ),
                  ),
                ),

                /// RESULT (AI giả)
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          result?.icon ?? Icons.recycling,
                          color: Colors.greenAccent,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            result?.nameVi ?? "Chai nhựa (PET)",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const Icon(Icons.check_circle, color: Colors.green),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// 🔥 BOTTOM BAR (CAMERA CONTROL)
          Container(
            height: 120,
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// GALLERY
                const Icon(Icons.photo, color: Colors.white, size: 30),

                /// SHUTTER BUTTON
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ScanResultScreen(),
                      ),
                    );
                  },
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                    ),
                    child: Center(
                      child: Container(
                        width: 55,
                        height: 55,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),

                /// SWITCH CAMERA
                const Icon(Icons.cameraswitch, color: Colors.white, size: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 🔥 Góc vuông scan (giống camera)
  Widget _corner({
    double? top,
    double? left,
    double? right,
    double? bottom,
  }) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          border: Border(
            top: top != null
                ? const BorderSide(color: Colors.white, width: 3)
                : BorderSide.none,
            left: left != null
                ? const BorderSide(color: Colors.white, width: 3)
                : BorderSide.none,
            right: right != null
                ? const BorderSide(color: Colors.white, width: 3)
                : BorderSide.none,
            bottom: bottom != null
                ? const BorderSide(color: Colors.white, width: 3)
                : BorderSide.none,
          ),
        ),
      ),
    );
  }
}