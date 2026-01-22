import 'package:flutter/material.dart';

class OutlinedButtonWidget extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onPressedAction;
  final String label;

  const OutlinedButtonWidget({
    super.key,
    required this.isLoading,
    required this.onPressedAction,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressedAction,
      style: ButtonStyle(
        side: WidgetStateProperty.all(
          BorderSide(
            width: 1,
            color: isLoading
                ? Theme.of(context).disabledColor
                : Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isLoading
              ? Theme.of(context).disabledColor
              : Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
