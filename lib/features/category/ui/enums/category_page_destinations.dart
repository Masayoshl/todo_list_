import 'package:flutter/material.dart';

enum CategoryPageDestinations {
  all(
    title: 'All',
    icon: Icons.list_alt_rounded,
    description: 'View all tasks',
  ),
  completed(
    title: 'Completed',
    icon: Icons.check_circle_outline_rounded,
    description: 'View completed tasks',
  ),
  pending(
    title: 'Pending',
    icon: Icons.pending_actions_rounded,
    description: 'View pending tasks',
  );

  const CategoryPageDestinations({
    required this.title,
    required this.icon,
    required this.description,
  });
  final String title;
  final IconData icon;
  final String description;
}
