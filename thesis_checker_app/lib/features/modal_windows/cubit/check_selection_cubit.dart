import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thesis_checker/models/check_type_info.dart';
import 'package:thesis_checker/data/repositories/application_preferences_repository.dart';

import 'check_selection_state.dart';

class CheckSelectionCubit extends Cubit<CheckSelectionState> {
  CheckSelectionCubit(this._preferences)
    : super(
        CheckSelectionState(
          selectedCategories: _preferences.getSelectedCheckCategories(),
        ),
      );

  final ApplicationPreferencesRepository _preferences;

  void toggleCategory(CheckCategory category, bool selected) {
    final selectedCategories = Set<CheckCategory>.from(
      state.selectedCategories,
    );
    if (selected) {
      selectedCategories.add(category);
    } else {
      if (selectedCategories.length == 1) {
        return;
      }
      selectedCategories.remove(category);
    }

    _preferences.saveSelectedCheckCategories(selectedCategories);
    emit(CheckSelectionState(selectedCategories: selectedCategories));
  }
}
