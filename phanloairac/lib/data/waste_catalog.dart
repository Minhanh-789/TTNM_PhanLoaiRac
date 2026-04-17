import 'package:flutter/material.dart';

import '../models/waste_category.dart';

/// Dữ liệu mẫu cho màn hình tra cứu / chi tiết.
const List<WasteCategory> kWasteCategories = [
  WasteCategory(
    id: 'plastic',
    nameVi: 'Nhựa',
    icon: Icons.local_drink_outlined,
    shortTip: 'Rửa sạch trước khi cho vào thùng tái chế.',
    detail:
        'Chai nhựa PET, hộp nhựa cứng có thể tái chế nếu sạch. Túi nilon mỏng thường không tái chế tại khu dân cư — gom gọn, bỏ đúng nơi quy định.',
  ),
  WasteCategory(
    id: 'paper',
    nameVi: 'Giấy',
    icon: Icons.description_outlined,
    shortTip: 'Giấy sạch, khô dễ tái chế hơn giấy bẩn hoặc dính nhựa.',
    detail:
        'Bìa cứng, giấy báo, giấy in phổ thông có thể tái chế. Giấy ăn dính dầu mỡ nên bỏ thùng hữu cơ hoặc thùng rác thường tùy địa phương.',
  ),
  WasteCategory(
    id: 'glass',
    nameVi: 'Thủy tinh',
    icon: Icons.wine_bar_outlined,
    shortTip: 'Chai lọ không vỡ, nắp kim loại tách riêng nếu được yêu cầu.',
    detail:
        'Thủy tinh trong suốt và màu thường tái chế tốt. Gốm sứ, kính cường lực vỡ không trộn chung với chai lọ.',
  ),
  WasteCategory(
    id: 'organic',
    nameVi: 'Hữu cơ',
    icon: Icons.compost_outlined,
    shortTip: 'Ủ hoặc bỏ thùng hữu cơ — giảm rác chôn lấp.',
    detail:
        'Vỏ rau, thừa thức ăn (không dính nhựa), vỏ trái cây phù hợp ủ vi sinh. Tránh dầu mỡ đổ trực tiếp xuống cống.',
  ),
  WasteCategory(
    id: 'hazard',
    nameVi: 'Nguy hại',
    icon: Icons.battery_charging_full_outlined,
    shortTip: 'Pin, dầu, thuốc hết hạn — đưa điểm thu gom chuyên dụng.',
    detail:
        'Pin, bóng đèn, thiết bị điện tử nhỏ cần quy trình xử lý riêng. Không vứt lẫn vào rác sinh hoạt.',
  ),
  WasteCategory(
    id: 'metal',
    nameVi: 'Kim loại',
    icon: Icons.hardware_outlined,
    shortTip: 'Lon nhôm, hộp thiếc ép dẹt để tiết kiệm không gian.',
    detail:
        'Kim loại sạch tái chế hiệu quả. Dụng cụ sắc nhọn bọc kỹ trước khi bỏ để an toàn.',
  ),
];
