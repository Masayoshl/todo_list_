// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final int? id;
  final String title;
  final String color;

  const Category({required this.id, required this.title, required this.color});

  @override
  List<Object?> get props => [id, title, color];

  Category copyWith({int? id, String? title, String? color}) {
    return Category(
      id: id ?? this.id,
      title: title ?? this.title,
      color: color ?? this.color,
    );
  }
}
