import 'dart:developer';
import 'package:flutter/material.dart';

enum CategoryColor {
  green(Colors.greenAccent),
  red(Colors.redAccent),
  blue(Colors.blueAccent),
  yellow(Color(0xFFFFD54F)),
  orange(Color(0xFFFFA726)),
  purple(Color(0xFFBA68C8)),
  pink(Color(0xFFF06292)),
  teal(Color(0xFF4DB6AC)),
  cyan(Color(0xFF4DD0E1)),
  brown(Color(0xFFA1887F));

  final Color color;

  const CategoryColor(this.color);

  static const defaultColor = CategoryColor.green;

  static CategoryColor fromString(String value) =>
      CategoryColor.values.firstWhere(
        (e) => e.name == value,
        orElse: () {
          log('⚠️ Unknown color "$value", falling back to green.');
          return defaultColor;
        },
      );

  String toJson() => name;
}
