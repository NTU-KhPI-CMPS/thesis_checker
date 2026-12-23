import 'package:flutter/material.dart';
import 'package:thesis_checker/core/widgets/info_card.dart';

/// Selectable button with an icon and label.
class ClickableButton extends StatelessWidget {
  final String image;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const ClickableButton({
    super.key,
    required this.image,
    required this.label,
    required this.selected,
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    final activeBackgroundColor = Theme.of(context).colorScheme.surface;
    final hoverBorderColor = Theme.of(context).primaryColor;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: InfoCard(
          cardBackgroundColor: selected ? activeBackgroundColor : null,
          cardBorderColor: selected ? hoverBorderColor : null,
          mainAxisAlignment: MainAxisAlignment.center,
          padding: const EdgeInsets.all(12.0),
          minHeightCard: 25.0,
          borderRadius: const BorderRadius.all(
            Radius.circular(10.0)
          ),
          children: [
            Image.asset(
              image,
              height: 20.0,
              width: 20.0,
            ),
            const SizedBox(
              width: 10.0,
            ),
            Text(
              label,
              style: TextStyle(
                color: textColor,
                fontSize: 14.0,
                fontFamily: 'FunnelSans',
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
      ),
    );
  }
}
