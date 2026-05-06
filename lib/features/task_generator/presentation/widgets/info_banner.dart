import 'package:flutter/material.dart';

class InfoBanner extends StatelessWidget {
  const InfoBanner({super.key, required this.message, this.backgroundColor});

  final String message;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.amber.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(message),
    );
  }
}
