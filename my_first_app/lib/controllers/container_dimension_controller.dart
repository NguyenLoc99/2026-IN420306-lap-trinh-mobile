import 'package:flutter/foundation.dart';

/// Quản lý bán kính của hình tròn.
class ContainerDimensionController extends ChangeNotifier {
  static const double minRadius = 10;
  static const double maxRadius = 200;

  double _radius = 50.0;

  double get radius => _radius;

  /// Trả về thông báo lỗi nếu giá trị nhập không hợp lệ, ngược lại trả về null.
  String? validateRadius(String input) {
    final value = double.tryParse(input);
    if (value == null) return 'Vui lòng nhập bán kính';
    if (value < minRadius || value > maxRadius) {
      return 'Bán kính phải từ ${minRadius.round()} đến ${maxRadius.round()}';
    }
    return null;
  }

  void updateRadius(double newRadius) {
    _radius = newRadius;
    notifyListeners();
  }
}
