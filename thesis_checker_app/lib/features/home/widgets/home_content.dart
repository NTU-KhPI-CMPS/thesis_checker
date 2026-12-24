import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:file_saver/file_saver.dart';
import 'package:thesis_checker/core/constants/available_check_types.dart';
import 'package:thesis_checker/core/extensions/check_type_localization_x.dart';
import 'package:thesis_checker/core/widgets/button_with_hover_effect.dart';
import 'package:thesis_checker/core/widgets/info_card.dart';
import 'package:thesis_checker/core/widgets/info_text.dart';
import 'package:thesis_checker/features/home/widgets/upload_zone.dart';
import 'package:thesis_checker/l10n/l10n.dart';

/// Primary content area of the home screen.
class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  bool buttonIsHovered = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final accentColor = Theme.of(context).primaryColor;
    final textColor2 = Theme.of(context).textTheme.bodyMedium?.color;
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const UploadZone(),
        const SizedBox(height: 28.0),
        LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth < 500 ? 1 : 2;
            final buttonCentred = constraints.maxWidth > 500 ? true : false;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                buttonCentred ? _buildExpandedInfoCardInRow(
                    accentColor,
                    textColor!,
                    textColor2!,
                    l10n
                ) : _buildExpandedInfoCardInColumn(
                    textColor,
                    textColor2,
                    accentColor,
                    l10n
                ),

                const SizedBox(height: 28.0),
                InfoText(text: l10n.homeSectionTitle),
                const SizedBox(height: 28.0),
                GridView(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16.0,
                    mainAxisSpacing: 16.0,
                    mainAxisExtent: 100.0,
                  ),
                  children: List.generate(
                    AvailableCheckTypes.checkTypes.length,
                        (index) => InfoCard(
                      children: [
                        Image.asset(
                          AvailableCheckTypes.checkTypes[index].iconPath,
                          width: 20.0,
                          height: 20.0,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AutoSizeText(
                                AvailableCheckTypes.checkTypes[index].localizedTitle(context),
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontFamily: 'FunnelSans',
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              AutoSizeText(
                                AvailableCheckTypes.checkTypes[index].localizedDescription(context),
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontFamily: 'FunnelSans',
                                  fontWeight: FontWeight.w600,
                                  color: textColor2,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  InfoCard _buildExpandedInfoCardInColumn(
      Color? textColor,
      Color? textColor2,
      Color accentColor,
      AppLocalizations l10n
    ) {
    return InfoCard(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _infoCardText(
                textColor!,
                textColor2!,
                l10n
              ),
              const SizedBox(
                height: 10.0
              ),
              Center(
                child: _buildButtonWithHoverEffect(
                  accentColor,
                  l10n
                ),
              )
            ],
          ),
        )
      ],
    );
  }

  InfoCard _buildExpandedInfoCardInRow(
      Color borderColor,
      Color mainTextColor,
      Color secondTextColor,
      AppLocalizations l10n
    ) {
    return InfoCard(
      cardBorderColor: borderColor,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: _infoCardText(
            mainTextColor,
            secondTextColor,
            l10n
          )
        ),
        _buildButtonWithHoverEffect(
          borderColor,
          l10n
        )
      ],
    );
  }

  ButtonWithHoverEffect _buildButtonWithHoverEffect(
      Color accentColor,
      AppLocalizations l10n
    ) {
    final messenger = ScaffoldMessenger.of(context);

    return ButtonWithHoverEffect(
      text: l10n.downloadDocumentButton,
      buttonIsHovered: buttonIsHovered,
      onHover: (isHovered) => setState(() => buttonIsHovered = isHovered),
      accentColor: accentColor,
      onTap: () async {
        try {
          final data = await rootBundle.load('assets/templates/template.docx');
          final bytes = data.buffer.asUint8List(
            data.offsetInBytes,
            data.lengthInBytes,
          );

          await FileSaver.instance.saveAs(
            name: 'template',
            bytes: bytes,
            fileExtension: 'docx',
            mimeType: MimeType.microsoftWord,
          );
        } catch (e) {
          debugPrint('Template download failed: $e');
          if (!mounted) {
            return;
          }

          messenger.showSnackBar(
            SnackBar(content: Text(l10n.downloadDocumentError)),
          );
        }
      },
    );
  }

  Row _infoCardText(
      Color mainTextColor,
      Color secondTextColor,
      AppLocalizations l10n
    ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/document.png',
          width: 30,
          height: 30
        ),
        const SizedBox(
          width: 15.0
        ),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.infoAboutDownloadDocument,
                style: TextStyle(
                  color: mainTextColor,
                  fontSize: 14.0,
                  fontFamily: 'FunnelSans',
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                l10n.descriptionAboutDownloadDocument,
                style: TextStyle(
                  fontSize: 14.0,
                  fontFamily: 'FunnelSans',
                  fontWeight: FontWeight.w600,
                  color: secondTextColor,
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
