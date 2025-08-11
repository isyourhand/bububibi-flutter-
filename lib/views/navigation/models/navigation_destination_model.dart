import 'package:flutter/material.dart';

class NavigationDestinationModel {
  const NavigationDestinationModel({
    required this.icon,
    required this.label,
    required this.page,
  });

  final IconData icon;
  final String label;
  final Widget page;
}
