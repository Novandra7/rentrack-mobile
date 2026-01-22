import 'package:flutter/material.dart';
import 'package:rentrack/widgets/card/card_widget.dart';

class CardFutureWidget extends StatelessWidget {
  final String title;
  final IconData icon;
  final dynamic provider;
  final String Function(dynamic)? valueFormatter;

  const CardFutureWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.provider,
    this.valueFormatter,
  });

  @override
  Widget build(BuildContext context) {
    if (provider.isLoading) {
      return CardWidget(title: title, value: "Loading...", icon: icon);
    }
    final value = valueFormatter != null
        ? valueFormatter!(provider.data)
        : provider.data.toString();
    return CardWidget(title: title, value: value, icon: icon);
  }
}