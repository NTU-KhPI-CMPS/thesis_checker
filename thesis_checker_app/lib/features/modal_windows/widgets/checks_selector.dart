import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thesis_checker/features/modal_windows/cubit/check_selection_cubit.dart';
import 'package:thesis_checker/features/modal_windows/cubit/check_selection_state.dart';
import 'package:thesis_checker/features/modal_windows/widgets/checks_grid.dart';

class ChecksSelector extends StatelessWidget {
  const ChecksSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckSelectionCubit, CheckSelectionState>(
      builder: (context, state) {
        return ChecksGrid(
          selected: state.selectedCategories,
          onChanged: (option, checked) => context
              .read<CheckSelectionCubit>()
              .toggleCategory(option.category, checked),
        );
      },
    );
  }
}
