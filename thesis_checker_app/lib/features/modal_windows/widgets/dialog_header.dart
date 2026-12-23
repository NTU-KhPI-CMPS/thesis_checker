import 'package:flutter/material.dart';

/// Dialog title with a close button.
class DialogHeader extends StatefulWidget {
  final String title;

  const DialogHeader({super.key, required this.title});

  @override
  State<DialogHeader> createState() => _DialogHeaderState();
}

class _DialogHeaderState extends State<DialogHeader> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    final iconButtonStyle = Theme.of(context).iconButtonTheme.style;
    final defaultStates = <WidgetState>{};
    final hoverStates = <WidgetState>{WidgetState.hovered};

    final closeButtonBackgroundDefault = iconButtonStyle?.backgroundColor?.resolve(defaultStates);
    final closeButtonBackgroundHover = iconButtonStyle?.backgroundColor?.resolve(hoverStates);
    final closeButtonForegroundDefault = iconButtonStyle?.foregroundColor?.resolve(defaultStates);
    final closeButtonForegroundHover = iconButtonStyle?.foregroundColor?.resolve(hoverStates);
    final closeButtonSideDefault = iconButtonStyle?.side?.resolve(defaultStates)?.color;
    final closeButtonSideHover = iconButtonStyle?.side?.resolve(hoverStates)?.color;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            widget.title,
            style: TextStyle(
              fontSize: 18.0,
              fontWeight: FontWeight.w600,
              fontFamily: 'FunnelSans',
              color: textColor,
            ),
          ),
        ),
        MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 30.0,
            height: 30.0,
            decoration: BoxDecoration(
              color: _isHovered
                  ? closeButtonBackgroundHover
                  : closeButtonBackgroundDefault,
              border: Border.all(
                color: _isHovered
                    ? closeButtonSideHover!
                    : closeButtonSideDefault!,
              ),
              borderRadius: const BorderRadius.all(
                Radius.circular(8.0),
              ),
            ),
            child: Center(
              child: Text(
                '✕',
                style: TextStyle(
                  fontSize: 12.0,
                  color: _isHovered
                      ? closeButtonForegroundHover
                      : closeButtonForegroundDefault,
                ),
              ),
            ),
          ),
        ),
      ),
      ],
    );
  }
}
