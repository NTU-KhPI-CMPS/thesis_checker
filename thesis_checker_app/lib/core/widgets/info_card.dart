import 'package:flutter/material.dart';

/// Small bordered card used to display a compact row of info widgets.
class InfoCard extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsets padding;
  final BorderRadius borderRadius;
  final Color? cardBackgroundColor;
  final Color? cardBorderColor;
  final double minHeightCard;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;

  const InfoCard({
    super.key,
    required this.children,
    this.cardBackgroundColor,
    this.cardBorderColor,
    this.minHeightCard = 60.0,
    this.padding = const EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
    this.borderRadius = const BorderRadius.all(Radius.circular(12.0)),
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.min
  });

  @override
  Widget build(BuildContext context) {
    final surfaceColor = cardBackgroundColor ?? Theme.of(context).scaffoldBackgroundColor;
    final borderColor = cardBorderColor ?? Theme.of(context).dividerColor;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      padding: padding,
      constraints: BoxConstraints(
        minHeight: minHeightCard
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        border: Border.all(
          color: borderColor,
          width: 1.0,
        ),
        borderRadius: borderRadius,
      ),
      child: Row(
        mainAxisAlignment: mainAxisAlignment,
        crossAxisAlignment: crossAxisAlignment,
        mainAxisSize: mainAxisSize,
        children: children,
      ),
    );
  }
}
