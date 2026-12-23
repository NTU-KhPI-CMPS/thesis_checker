import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thesis_checker/core/widgets/info_text.dart';
import 'package:thesis_checker/features/modal_windows/cubit/check_selection_cubit.dart';
import 'package:thesis_checker/features/modal_windows/cubit/check_selection_state.dart';
import 'package:thesis_checker/features/modal_windows/widgets/checks_grid.dart';
import 'package:thesis_checker/l10n/l10n.dart';

class SettingsChecksContent extends StatelessWidget {
  const SettingsChecksContent({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocBuilder<CheckSelectionCubit, CheckSelectionState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InfoText(text: l10n.dialogChooseChecks),
            const SizedBox(height: 12.0),
            ChecksGrid(
              selected: state.selectedCategories,
              onChanged: (option, checked) => context
                  .read<CheckSelectionCubit>()
                  .toggleCategory(option.category, checked),
            ),
          ],
        );
      },
    );
  }
}
