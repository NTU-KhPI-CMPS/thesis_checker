import 'package:flutter/material.dart';
import 'package:thesis_checker/core/constants/available_check_types.dart';
import 'package:thesis_checker/core/extensions/check_type_localization_x.dart';
import 'package:thesis_checker/features/modal_windows/widgets/clickable_option_card.dart';
import 'package:thesis_checker/models/check_type_info.dart';

/// Responsive grid of selectable check types.
class ChecksGrid extends StatelessWidget {
  final Set<CheckCategory> selected;
  final void Function(CheckTypeInfo option, bool checked) onChanged;

  const ChecksGrid({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth < 400 ? 1 : 2;
        const options = AvailableCheckTypes.checkTypes;

        return Column(
          spacing: 14.0,
          children: [
            for (var i = 0; i < options.length; i += columns)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 14.0,
                  children: [
                    for (var j = i; j < i + columns; j++)
                      Expanded(
                        child: j < options.length
                            ? _buildOption(context, options[j])
                            : const SizedBox(),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildOption(BuildContext context, CheckTypeInfo option) {
    final textTheme = Theme.of(context).textTheme;

    return ClickableOptionCard(
      checked: selected.contains(option.category),
      onChanged: (checked) => onChanged(option, checked),
      children: [
        Image.asset(option.iconPath, width: 24.0, height: 24.0),
        Text(
          option.localizedTitle(context),
          style: TextStyle(
            fontSize: 14.0,
            color: textTheme.bodyLarge?.color,
            fontFamily: 'FunnelSans',
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          option.localizedDescription(context),
          style: TextStyle(
            fontSize: 11.0,
            color: textTheme.bodyMedium?.color,
            fontFamily: 'FunnelSans',
          ),
        ),
      ],
    );
  }
}
