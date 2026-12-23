import 'package:flutter/material.dart';
import 'package:thesis_checker/features/modal_windows/widgets/dialog_header.dart';
import 'package:thesis_checker/features/modal_windows/widgets/setting_parameter_button.dart';
import 'package:thesis_checker/features/modal_windows/widgets/settings_general_content.dart';
import 'package:thesis_checker/l10n/app_l10n.dart';
import 'package:thesis_checker/features/modal_windows/widgets/settings_checks_content.dart';

/// Settings dialog
class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool isError = false;

  String _selectedContent = '_appSettings';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final borderColor = Theme.of(context).inputDecorationTheme.border?.borderSide.color;
    final surfaceColor = Theme.of(context).scaffoldBackgroundColor;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DialogHeader(title: l10n.settings),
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
          '_checks' => const SettingsChecksContent(),
          _ => const SizedBox.shrink(),
        },
      ],
    );
  }
}
