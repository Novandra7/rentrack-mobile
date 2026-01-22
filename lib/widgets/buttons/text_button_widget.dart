import 'package:flutter/material.dart';

class TextButtonWidget extends StatelessWidget {
  final VoidCallback onPressedAction;
  final String label;
  const TextButtonWidget({
    super.key,
    required this.onPressedAction,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressedAction,
      style: ButtonStyle(minimumSize: WidgetStatePropertyAll(Size.zero)),
      child: Text(
        label,
        style: TextStyle(color: Theme.of(context).colorScheme.primary),
      ),
    );
  }
}
