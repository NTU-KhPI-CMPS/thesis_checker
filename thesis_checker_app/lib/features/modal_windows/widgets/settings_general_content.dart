import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thesis_checker/core/localization/app_localization_bloc.dart';
import 'package:thesis_checker/core/theme/theme_cubit.dart';
import 'package:thesis_checker/core/widgets/info_text.dart';
import 'package:thesis_checker/features/modal_windows/widgets/clickable_button.dart';
import 'package:thesis_checker/l10n/l10n.dart';
import 'package:thesis_checker/models/application_localization.dart';

/// View with theme and language settings
class SettingsGeneralContent extends StatefulWidget {
  const SettingsGeneralContent({super.key});

  @override
  State<SettingsGeneralContent> createState() =>
      _SettingsGeneralContentState();
}

class _SettingsGeneralContentState extends State<SettingsGeneralContent> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InfoText(
          text: l10n.settingsThemeSection,
        ),
        const SizedBox(
          height: 15.0,
        ),
        BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, state) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8.0,
              children: [
                ClickableButton(
                  image: 'assets/images/sunny.png',
                  label: l10n.themeLight,
                  selected: state.isLight,
                  onTap: () => setState(() {
                    context.read<ThemeCubit>().toggleTheme(
                      ThemeMode.light,
                    );
                  }),
                ),
                ClickableButton(
                  image: 'assets/images/moon.png',
                  label: l10n.themeDark,
                  selected: state.isDark,
                  onTap: () => setState(() {
                    context.read<ThemeCubit>().toggleTheme(
                      ThemeMode.dark,
                    );
                  }),
                ),
                ClickableButton(
                  image: 'assets/images/system_icon.png',
                  label: l10n.themeSystem,
                  selected: state.isSystem,
                  onTap: () => setState(() {
                    context.read<ThemeCubit>().toggleTheme(
                      ThemeMode.system,
                    );
                  }),
                ),
              ],
            );
          },
        ),
        const SizedBox(
          height: 15.0,
        ),
        InfoText(
          text: l10n.settingsLocalizationSection,
        ),
        const SizedBox(
          height: 15.0,
        ),
        BlocBuilder<AppLocalizationBloc, AppLocalizationState>(
          builder: (context, state) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8.0,
              children: [
                ClickableButton(
                  image: 'assets/images/flag_ua.png',
                  label: 'Українська',
                  selected: state.selectedLocalization.locale ==
                      const Locale('uk'),
                  onTap: () => setState(() {
                    context.read<AppLocalizationBloc>().add(
                      ChangeAppLocalizationEvent(
                        selectedLocalization:
                        ApplicationLocalization.ukrainian,
                      ),
                    );
                  }),
                ),
                ClickableButton(
                  image: 'assets/images/flag_gb.png',
                  label: 'English',
                  selected: state.selectedLocalization.locale ==
                      const Locale('en'),
                  onTap: () => setState(() {
                    context.read<AppLocalizationBloc>().add(
                      ChangeAppLocalizationEvent(
                        selectedLocalization:
                        ApplicationLocalization.english,
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
