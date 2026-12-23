import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thesis_checker/core/constants/app_colors.dart';
import 'package:thesis_checker/core/constants/available_check_types.dart';
import 'package:thesis_checker/core/widgets/ButtonWithHoverEffect.dart';
import 'package:thesis_checker/features/modal_windows/modal_window.dart';
import 'package:thesis_checker/core/widgets/info_text.dart';
import 'package:thesis_checker/features/modal_windows/widgets/checks_grid.dart';
import 'package:thesis_checker/features/modal_windows/widgets/dialog_header.dart';
import 'package:thesis_checker/features/modal_windows/widgets/dialog_info_card.dart';
import 'package:thesis_checker/features/home/bloc/file_bloc.dart';
import 'package:thesis_checker/l10n/app_l10n.dart';
import 'package:thesis_checker/models/check_type_info.dart';

/// Chooses checks for document analysis.
class AnalysisOptionsView extends StatefulWidget {
  final String fileName;
  final String filePath;

  const AnalysisOptionsView({
    super.key,
    required this.fileName,
    required this.filePath,
  });

  @override
  State<AnalysisOptionsView> createState() => _AnalysisOptionsViewState();
}

class _AnalysisOptionsViewState extends State<AnalysisOptionsView> {
  bool _cancelButtonIsHovered = false;
  bool _startButtonIsHovered = false;

  bool isError = false;

  final Set<CheckTypeInfo> selectedChecks = AvailableCheckTypes.checkTypes.toSet();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final accentColor = Theme.of(context).primaryColor;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    final textColor2 = Theme.of(context).textTheme.bodyMedium?.color;
    final (errorContainerColor, errorTextColor) = isError
        ? (Theme.of(context).brightness == Brightness.light
        ? (AppColors.errorLight, AppColors.error)
        : (AppColors.errorDark, AppColors.error))
        : (null, null);
    final borderColor = Theme.of(context).inputDecorationTheme.border?.borderSide.color;

    final cancelButtonBackground = Theme.of(context).scaffoldBackgroundColor;
    final cancelButtonBorderDefault = Theme.of(context).inputDecorationTheme.border?.borderSide.color;
    final cancelButtonTextDefault = textColor2;
    final cancelButtonTextHover = Theme.of(context).primaryColor;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DialogHeader(title: l10n.dialogSettingsTitle),
        SizedBox(height: 10.0),
        DialogInfoCard(
            borderColor: borderColor!,
            textColor: textColor!,
            imageAsset: 'assets/images/document.png',
            infoText: widget.fileName
        ),
        SizedBox(height: 12.0),
        InfoText(text: l10n.dialogChooseChecks),
        SizedBox(height: 12.0),
        ChecksGrid(
          selected: selectedChecks.map((type) => type.category).toSet(),
          onChanged: (option, checked) => setState(() {
            checked ? selectedChecks.add(option) : selectedChecks.remove(option);
          }),
        ),
        SizedBox(height: 5.0),
        Row(
          children: [
            Image.asset(
              'assets/images/lamp.png',
              width: 20.0,
              height: 20.0,
            ),
            SizedBox(width: 10.0),
            Expanded(
              child: Text(
                l10n.dialogChooseChecksHint,
                softWrap: true,
                style: TextStyle(
                  fontSize: 12.0,
                  color: textColor2,
                  fontFamily: 'FunnelSans',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 15.0),
        if (isError) ...[
          DialogInfoCard(
              borderColor: errorContainerColor!,
              textColor: errorTextColor!,
              imageAsset: 'assets/images/warning.png',
              infoText: l10n.dialogChooseOneError
          ),
          SizedBox(height: 15.0),
        ],
        Row(
          children: [
            Expanded(
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) => setState(() => _cancelButtonIsHovered = true),
                onExit: (_) => setState(() => _cancelButtonIsHovered = false),
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    padding: const EdgeInsets.symmetric(
                      vertical: 10.0,
                      horizontal: 20.0,
                    ),
                    decoration: BoxDecoration(
                      color: cancelButtonBackground,
                      border: Border.all(
                        color: _cancelButtonIsHovered
                            ? cancelButtonTextHover
                            : cancelButtonBorderDefault!,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Center(
                      child: Text(
                        l10n.dialogCancel,
                        style: TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'FunnelSans',
                          color: _cancelButtonIsHovered
                              ? cancelButtonTextHover
                              : cancelButtonTextDefault,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12.0),
            Expanded(
              child: ButtonWithHoverEffect(
                  text: l10n.dialogStartAnalysis,
                  buttonIsHovered: _startButtonIsHovered,
                  accentColor: accentColor,
                  onTap: () {
                    if (selectedChecks.isNotEmpty) {
                      context.read<FileBloc>().add(
                        FileDroppedEvent(
                            filePath: widget.filePath,
                            fileName: widget.fileName,
                            selectedChecks: selectedChecks.containsAll(
                                AvailableCheckTypes.checkTypes.toSet())
                                ? [] : selectedChecks.toList(growable: false)
                        ),
                      );
                      Navigator.of(context).pop();
                    } else {
                      setState(() => isError = true);
                      ModalWindow.of(context).shake();
                    }
                  },
                  onHover: (isHovered) => setState(() => _startButtonIsHovered = isHovered)
              ),
            ),
          ],
        )
      ],
    );
  }
}
