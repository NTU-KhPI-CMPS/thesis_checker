import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thesis_checker/core/constants/app_colors.dart';
import 'package:thesis_checker/core/constants/available_check_types.dart';
import 'package:thesis_checker/core/extensions/check_type_localization_x.dart';
import 'package:thesis_checker/core/widgets/ButtonWithHoverEffect.dart';
import 'package:thesis_checker/features/modal_windows/modal_window.dart';
import 'package:thesis_checker/features/modal_windows/widgets/clickable_option_card.dart';
import 'package:thesis_checker/features/modal_windows/widgets/dialog_info_card.dart';
import 'package:thesis_checker/features/home/bloc/file_bloc.dart';
import 'package:thesis_checker/l10n/app_l10n.dart';
import 'package:thesis_checker/models/check_type_info.dart';

/// Chooses checks
class RetryAnalysisView extends StatefulWidget {
  final String fileName;
  final String filePath;

  const RetryAnalysisView({
    super.key,
    required this.fileName,
    required this.filePath
  });

  @override
  State<RetryAnalysisView> createState() => _RetryAnalysisViewState();
}

class _RetryAnalysisViewState extends State<RetryAnalysisView> {
  bool _closeButtonIsHovered = false;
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

    final iconButtonStyle = Theme.of(context).iconButtonTheme.style;
    final defaultStates = <WidgetState>{};
    final hoverStates = <WidgetState>{WidgetState.hovered};

    final closeButtonBackgroundDefault = iconButtonStyle?.backgroundColor?.resolve(defaultStates);
    final closeButtonBackgroundHover = iconButtonStyle?.backgroundColor?.resolve(hoverStates);
    final closeButtonForegroundDefault = iconButtonStyle?.foregroundColor?.resolve(defaultStates);
    final closeButtonForegroundHover = iconButtonStyle?.foregroundColor?.resolve(hoverStates);
    final closeButtonSideDefault = iconButtonStyle?.side?.resolve(defaultStates)?.color;
    final closeButtonSideHover = iconButtonStyle?.side?.resolve(hoverStates)?.color;

    final cancelButtonBackground = Theme.of(context).scaffoldBackgroundColor;
    final cancelButtonBorderDefault = Theme.of(context).inputDecorationTheme.border?.borderSide.color;
    final cancelButtonTextDefault = textColor2;
    final cancelButtonTextHover = Theme.of(context).primaryColor;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                l10n.dialogSettingsTitle,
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
              onEnter: (_) => setState(() => _closeButtonIsHovered = true),
              onExit: (_) => setState(() => _closeButtonIsHovered = false),
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 30.0,
                  height: 30.0,
                  decoration: BoxDecoration(
                    color: _closeButtonIsHovered
                        ? closeButtonBackgroundHover
                        : closeButtonBackgroundDefault,
                    border: Border.all(
                      color: _closeButtonIsHovered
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
                        color: _closeButtonIsHovered
                            ? closeButtonForegroundHover
                            : closeButtonForegroundDefault,
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
        SizedBox(height: 10.0),
        DialogInfoCard(
            borderColor: borderColor!,
            textColor: textColor!,
            imageAsset: 'assets/images/document.png',
            infoText: widget.fileName
        ),
        SizedBox(height: 12.0),
        Text(
          l10n.dialogChooseChecks.toUpperCase(),
          style: TextStyle(
            fontFamily: 'FunnelSans',
            fontSize: 13.0,
            fontWeight: FontWeight.w600,
            color: textColor2,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 12.0),
        LayoutBuilder(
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
                              ? _buildOption(options[j])
                              : const SizedBox(),
                          ),
                      ],
                    ),
                  ),
              ],
            );
          },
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
        SizedBox(height: 15.0,),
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
                    padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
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

  Widget _buildOption(CheckTypeInfo option) {
    final textTheme = Theme.of(context).textTheme;

    return ClickableOptionCard(
      checked: selectedChecks.contains(option),
      onChanged: (checked) => setState(() {
        checked ? selectedChecks.add(option) : selectedChecks.remove(option);
      }),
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
