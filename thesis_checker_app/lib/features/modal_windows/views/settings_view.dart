import 'package:flutter/material.dart';
import 'package:thesis_checker/features/modal_windows/widgets/setting_parameter_button.dart';
import 'package:thesis_checker/features/modal_windows/widgets/settings_general_content.dart';
import 'package:thesis_checker/l10n/app_l10n.dart';

/// Settings dialog
class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool _closeButtonIsHovered = false;
  bool isError = false;

  String _selectedContent = '_appSettings';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    final borderColor = Theme.of(context).inputDecorationTheme.border?.borderSide.color;
    final surfaceColor = Theme.of(context).scaffoldBackgroundColor;

    final iconButtonStyle = Theme.of(context).iconButtonTheme.style;
    final defaultStates = <WidgetState>{};
    final hoverStates = <WidgetState>{WidgetState.hovered};

    final closeButtonBackgroundDefault = iconButtonStyle?.backgroundColor?.resolve(defaultStates);
    final closeButtonBackgroundHover = iconButtonStyle?.backgroundColor?.resolve(hoverStates);
    final closeButtonForegroundDefault = iconButtonStyle?.foregroundColor?.resolve(defaultStates);
    final closeButtonForegroundHover = iconButtonStyle?.foregroundColor?.resolve(hoverStates);
    final closeButtonSideDefault = iconButtonStyle?.side?.resolve(defaultStates)?.color;
    final closeButtonSideHover = iconButtonStyle?.side?.resolve(hoverStates)?.color;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                l10n.settings,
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
        const SizedBox(
          height: 15,
        ),
        AnimatedContainer(
          width: double.infinity,
          duration: const Duration(
            milliseconds: 250
          ),
          padding: const EdgeInsets.all(6.0),
          decoration: BoxDecoration(
            color: surfaceColor,
            border: Border.all(
              color: borderColor!
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(
                12.0
              )
            )
          ),
          child: Row(
            children: [
              SettingParameterButton(
                label: l10n.settingsGeneral,
                selected: _selectedContent == '_appSettings',
                onTap: () => setState(() {
                  _selectedContent = '_appSettings';
                })
              ),
              const SizedBox(
                width: 10
              ),
              SettingParameterButton(
                label: l10n.settingsChecks,
                selected: _selectedContent == '_checks',
                onTap: () => setState(() {
                  _selectedContent = '_checks';
                })
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 15.0
        ),
        const SizedBox(
          height: 15.0,
        ),
        switch (_selectedContent) {
          '_appSettings' => const SettingsGeneralContent(),
          _ => const SizedBox.shrink(),
        },
      ],
    );
  }
}
