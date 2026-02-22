import 'package:flutter/material.dart';

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _StatItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 4),
        Text(text),
      ],
    );
  }
}

class StatsRowWidget extends StatelessWidget {
  const StatsRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StatItem(icon: Icons.emoji_events, text: "3"),
        _StatItem(icon: Icons.book, text: "\$120"),
        _StatItem(icon: Icons.track_changes, text: "\$2 700"),
        _StatItem(icon: Icons.monetization_on, text: "\$1 975"),
        _StatItem(icon: Icons.assignment, text: "15 of 20"),
      ],
    );
  }
}
