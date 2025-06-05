import 'package:flutter/material.dart';

enum CategoryColor {
  green(Colors.green),
  red(Colors.red),
  blue(Colors.blue),
  yellow(Colors.yellow),
  orange(Colors.orange),
  purple(Colors.purple),
  pink(Colors.pink),
  teal(Colors.teal),
  cyan(Colors.cyan),
  brown(Colors.brown);

  final Color color;

  const CategoryColor(this.color);

  static CategoryColor fromString(String value) =>
      CategoryColor.values.firstWhere((e) => e.name == value);

  String toJson() => name;
}
