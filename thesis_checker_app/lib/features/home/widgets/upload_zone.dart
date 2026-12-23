import 'package:desktop_drop/desktop_drop.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:thesis_checker/core/widgets/ButtonWithHoverEffect.dart';
import 'package:thesis_checker/features/home/bloc/file_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:thesis_checker/l10n/l10n.dart';
import 'package:thesis_checker/core/constants/available_check_types.dart';
import 'package:thesis_checker/core/di/injection_container.dart';
import 'package:thesis_checker/data/repositories/application_preferences_repository.dart';
import 'package:thesis_checker/models/check_type_info.dart';

/// Interactive drop area for uploading thesis files.
class UploadZone extends StatefulWidget {
  const UploadZone({super.key});

  @override
  State<UploadZone> createState() => _UploadZoneState();
}

/// Internal state for [UploadZone].
class _UploadZoneState extends State<UploadZone> {
  bool buttonIsHovered = false;
  bool containerIsHovered = false;

  List<CheckTypeInfo> _getSelectedChecks() {
    final preferences = getIt<ApplicationPreferencesRepository>();
    final selectedCategories = preferences.getSelectedCheckCategories();

    if (selectedCategories.length == AvailableCheckTypes.checkTypes.length) {
      return [];
    }

    return AvailableCheckTypes.checkTypes
        .where((check) => selectedCategories.contains(check.category))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final borderColor = Theme.of(context).dividerColor;
    final accentColor = Theme.of(context).primaryColor;
    final surfaceColor = Theme.of(context).scaffoldBackgroundColor;
    final surface2Color = Theme.of(context).inputDecorationTheme.fillColor;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    final textColor2 = Theme.of(context).textTheme.bodyMedium?.color;

    return MouseRegion(
      onEnter: (event) => setState(() => containerIsHovered = true),
      onExit: (event) => setState(() => containerIsHovered = false),
      child: TweenAnimationBuilder<Color?>(
        tween: ColorTween(
          begin: borderColor,
          end: containerIsHovered ? accentColor : borderColor,
        ),
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        builder: (context, color, child) {
          return DottedBorder(
            options: RoundedRectDottedBorderOptions(
              padding: EdgeInsets.zero,
              radius: Radius.circular(8.0),
              dashPattern: [8, 6],
              color: color ?? borderColor,
              strokeWidth: 4.0,
            ),
            child: child!,
          );
        },
        child: DropTarget(
          onDragEntered: (details) => setState(() => containerIsHovered = true),
          onDragExited: (details) => setState(() => containerIsHovered = false),
          onDragDone: (details) {
            final file = details.files.first;
            final filePath = file.path;
            final fileName = file.name;
            context.read<FileBloc>().add(
              FileDroppedEvent(
                filePath: filePath,
                fileName: fileName,
                selectedChecks: _getSelectedChecks(),
              )
            );
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            width: double.infinity,
            height: 300.0,
            decoration: BoxDecoration(
              color: containerIsHovered ? surface2Color : surfaceColor,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/open_folder.png',
                  width: 48.0,
                  height: 48.0,
                ),
                SizedBox(height: 16.0),
                Text(
                  l10n.uploadTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 20.0,
                    fontFamily: 'FunnelSans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  l10n.uploadSubtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textColor2,
                    fontSize: 14.0,
                    fontFamily: 'FunnelSans',
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 24.0),
                ButtonWithHoverEffect(
                    text: l10n.uploadSelectFile,
                    buttonIsHovered: buttonIsHovered,
                    accentColor: accentColor,
                    onTap: () async {
                      final bloc = context.read<FileBloc>();
                      final file = await FilePicker.platform.pickFiles(
                        type: FileType.custom,
                        allowedExtensions: ['docx'],
                      );
                      if (file != null) {
                        final filePath = file.files.first.path!;
                        final fileName = file.files.first.name;
                        bloc.add(
                          FileDroppedEvent(
                            fileName: fileName,
                            filePath: filePath,
                            selectedChecks: _getSelectedChecks(),
                          ),
                        );
                      }
                  },
                  onHover: (isHovered) => setState(() => buttonIsHovered = isHovered)
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
