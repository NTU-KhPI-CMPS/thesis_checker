import 'package:flutter/material.dart';

/// Tab button for switching settings sections
class SettingParameterButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const SettingParameterButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final textColor2 = Theme.of(context).textTheme.bodyMedium?.color;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          width: double.infinity,
          duration: const Duration(
            milliseconds: 250
          ),
          padding: const EdgeInsets.all(6.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(9.0)
            ),
            color: selected ? surfaceColor : null
          ),
          child: selected ? Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 14.0,
              fontFamily: 'FunnelSans',
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center
          ) : Text(
            label,
            style: TextStyle(
              fontSize: 14.0,
              fontFamily: 'FunnelSans',
              fontWeight: FontWeight.w600,
              color: textColor2,
            ),
            textAlign: TextAlign.center
          ),
        ),
      ),
    );
  }
}
