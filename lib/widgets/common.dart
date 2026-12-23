import 'package:flutter/material.dart';

import '../theme.dart';

class GainText extends StatelessWidget {
  const GainText(this.value, {super.key, this.fontSize = 15, this.icon});

  final double value;
  final double fontSize;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon ?? Icons.arrow_upward,
          size: fontSize + 1,
          color: NuColors.green,
        ),
        const SizedBox(width: 2),
        Text(
          formatBRL(value),
          style: TextStyle(color: NuColors.green, fontSize: fontSize),
        ),
      ],
    );
  }
}

class PillButton extends StatelessWidget {
  const PillButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: NuColors.button,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
      ),
      child: Text(label),
    );
  }
}

class HelpIcon extends StatelessWidget {
  const HelpIcon({super.key, this.size = 22, this.color = Colors.white});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.help_outline, size: size, color: color);
  }
}

void showNuSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: NuColors.surface,
      ),
    );
}
