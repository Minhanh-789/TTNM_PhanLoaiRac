import 'package:flutter/material.dart';

class WasteCategory {
  const WasteCategory({
    required this.id,
    required this.nameVi,
    required this.icon,
    required this.shortTip,
    required this.detail,
  });

  final String id;
  final String nameVi;
  final IconData icon;
  final String shortTip;
  final String detail;
}
