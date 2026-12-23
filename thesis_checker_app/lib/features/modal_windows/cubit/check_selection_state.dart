import 'package:equatable/equatable.dart';
import 'package:thesis_checker/models/check_type_info.dart';

class CheckSelectionState extends Equatable {
  const CheckSelectionState({required this.selectedCategories});

  final Set<CheckCategory> selectedCategories;

  @override
  List<Object?> get props => [selectedCategories];
}
