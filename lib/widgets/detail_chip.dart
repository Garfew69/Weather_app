import 'package:flutter/material.dart';

class DetailChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const DetailChip({super.key, required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Chip(
      elevation: 2,
      avatar: Icon(icon),
      label: Text('$label: $value'),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    );
  }
}
