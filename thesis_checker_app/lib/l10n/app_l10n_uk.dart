// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_l10n.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'Thesis checker';

  @override
  String get navHome => 'Головна';

  @override
  String get homeSectionTitle => 'Що перевіряємо';

  @override
  String get uploadTitle => 'Завантажте документ';

  @override
  String get uploadSubtitle =>
      'Перетягніть .docx файл або натисніть щоб обрати';

  @override
  String get uploadSelectFile => '+ Обрати файл';

  @override
  String get infoAboutDownloadDocument => 'Документ з готовими налаштуваннями';

  @override
  String get descriptionAboutDownloadDocument =>
      'Завантажте шаблон, налаштований за вимогами методичних рекомендацій';

  @override
  String get downloadDocumentButton => 'Завантажити шаблон';

  @override
  String get downloadDocumentError =>
      'Сталася невідома помилка при завантаженні документу';

  @override
  String get navAnalysis => 'Аналіз';

  @override
  String get loadingNoFile => 'Завантажте, будь ласка, документ для аналізу';

  @override
  String get loadingAnalyzing => 'Аналізую документ...';

  @override
  String get navResults => 'Результати';

  @override
  String get retryAnalysis => 'Заново';

  @override
  String get resultCategories => 'Категорії';

  @override
  String get resultDetails => 'Деталі помилок';

  @override
  String get resultNoSelectedCategories =>
      'Немає обраних категорій для відображення';

  @override
  String resultNoErrorsForCategory(String category) {
    return 'Для категорії \"$category\" помилки відсутні.';
  }

  @override
  String errorCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count помилки',
      many: '$count помилок',
      few: '$count помилки',
      one: '$count помилка',
    );
    return '$_temp0';
  }

  @override
  String warningCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count попередження',
      many: '$count попереджень',
      few: '$count попередження',
      one: '$count попередження',
    );
    return '$_temp0';
  }

  @override
  String get errorFragmentMissing => 'Фрагмент тексту відсутній.';

  @override
  String get errorArrowShouldBe => '→ має бути';

  @override
  String get dialogSettingsTitle => 'Налаштування перевірки';

  @override
  String get dialogChooseChecks => 'Оберіть що перевіряти';

  @override
  String get dialogChooseChecksHint =>
      'Можна обрати декілька перевірок одночасно';

  @override
  String get dialogChooseOneError => 'Оберіть хоча б одну перевірку';

  @override
  String get dialogCancel => 'Скасувати';

  @override
  String get dialogStartAnalysis => '▶ Почати аналіз';

  @override
  String get themeLight => 'Світла';

  @override
  String get themeDark => 'Темна';

  @override
  String get themeSystem => 'Системна';

  @override
  String get settings => 'Налаштування';

  @override
  String get settingsGeneral => 'Загальні';

  @override
  String get settingsChecks => 'Перевірки';

  @override
  String get settingsThemeSection => 'Тема';

  @override
  String get settingsLocalizationSection => 'Мова';

  @override
  String get chooseAllChecks => 'Обрати всі перевірки';

  @override
  String get clearAllChecks => 'Зняти всі перевірки';

  @override
  String get selectAtLeastOneCheck =>
      'Оберіть хоча б одну перевірку в налаштуваннях';

  @override
  String snackbarError(String error) {
    return 'Виникла помилка: $error';
  }

  @override
  String get checkTypeFontTitle => 'Шрифт';

  @override
  String get checkTypeFontDescription => 'Назва і розмір шрифту';

  @override
  String get checkTypeSpacingTitle => 'Інтервали';

  @override
  String get checkTypeSpacingDescription =>
      'Міжрядковий, відступи навколо абзаців і відступ першого рядка';

  @override
  String get checkTypeAlignmentTitle => 'Вирівнювання';

  @override
  String get checkTypeAlignmentDescription =>
      'Вирівнювання абзаців і заголовків';

  @override
  String get checkTypeFormulaTitle => 'Формули';

  @override
  String get checkTypeFormulaDescription =>
      'Опис, нумерація, відступи навколо формул';

  @override
  String get checkTypeListTitle => 'Списки';

  @override
  String get checkTypeListDescription =>
      'Вкладеність, маркери, формат нумарації на відповідному рівні';

  @override
  String get checkTypeOtherTitle => 'Інші';

  @override
  String get checkTypeFigureTitle => 'Рисунки';

  @override
  String get checkTypeFigureDescription => 'Вирівнювання, підпис, відступи';

  @override
  String get checkTypeTableTitle => 'Таблиці';

  @override
  String get checkTypeTableDescription => 'Відступи, розмір та назва шрифту';

  @override
  String get checkTypeOtherDescription =>
      'Інші перевірки, які не входять до категорій';

  @override
  String unsupportedFileExtensionError(String extension) {
    return 'Файл з розширенням .$extension не підтримується';
  }

  @override
  String get analysisFinishedWithError => 'Аналіз завершився з помилкою';

  @override
  String get analysisCouldNotComplete =>
      'Не вдалося виконати аналіз. Спробуйте ще раз.';

  @override
  String get errAlignment => 'Невірне вирівнювання тексту';

  @override
  String get errFont => 'Невірні шрифти у параграфі';

  @override
  String get errFontHeader => 'Неправильні шрифти в верхньому колонтитулі';

  @override
  String get errFontFooter => 'Неправильні шрифти в нижньому колонтитулі';

  @override
  String get errTableFontName => 'Невірна назва шрифта у таблиці';

  @override
  String get errFontSize => 'Неправильний розмір шрифта у параграфі';

  @override
  String get errFontSizeHeader =>
      'Неправильний розмір шрифта в верхньому колонтитулі';

  @override
  String get errFontSizeFooter =>
      'Неправильний розмір шрифта в нижньому колонтитулі';

  @override
  String get errFontSizeTable => 'Неправильний розмір шрифта у таблиці';

  @override
  String get errTableFontSize => 'Неправильний розмір шрифта у таблиці';

  @override
  String get errLinespace => 'Неправильні інтервали між рядками у параграфі';

  @override
  String get errListLevelSkip => 'Пропущено рівень вкладеності списку';

  @override
  String get errListFormat =>
      'Невідповідний формат нумерації на одному рівні списку';

  @override
  String get errListMarkerFormat => 'Недозволений формат позначення переліку';

  @override
  String get errListMarkerSuffix =>
      'Пункт переліку має закінчуватися дужкою, а не крапкою';

  @override
  String get errListBulletChar =>
      'Недозволений символ маркера переліку — має бути тире';

  @override
  String get errListMarkerNoBracket =>
      'Номер пункту переліку без дужки допускається лише для речень з великої літери';

  @override
  String get errBibliographyMarker =>
      'Нумерація у списку джерел інформації має бути без дужок і крапок (лише номер)';

  @override
  String get warnListManual => 'Виявлено ручне форматування переліку';

  @override
  String get errSpacingBefore => 'Невірний відступ перед абзацом';

  @override
  String get errSpacingAfter => 'Невірний відступ після абзацу';

  @override
  String get errTableSpacingBefore =>
      'Невірний відступ перед абзацем у таблиці';

  @override
  String get errTableSpacingAfter => 'Невірний відступ після абзацу у таблиці';

  @override
  String get errIndentationLeft => 'Невірний відступ зліва';

  @override
  String get errIndentationRight => 'Невірний відступ справа';

  @override
  String get errFormulaAlignment => 'Не правильно вирівняна формула';

  @override
  String get errFormulaMultiplePerLine => 'Кілька формул в одному рядку';

  @override
  String get errFormulaNotTool =>
      'Формула набрана вручну, а не через інструмент \"Формула\"';

  @override
  String get errFormulaChapterMismatch => 'Формула з неправильним розділом';

  @override
  String get errFormulaSequence => 'Формула з порушеною послідовністю';

  @override
  String get errFormulaFormat => 'Формула з неправильним форматом номера';

  @override
  String get errFormulaFontSize => 'Неправильний розмір шрифту у формулі';

  @override
  String get errFormulaSpacingBefore => 'Неправильний відступ перед формулою';

  @override
  String get errFormulaSpacingAfter => 'Неправильний відступ після формули';

  @override
  String get errFormulaNotationMissing => 'Формула не має пояснення позначень';

  @override
  String get errFormulaSpacingBeforeNotation =>
      'Неправильний відступ перед позначенням формули';

  @override
  String get errFormulaNotationSpacing =>
      'Неправильний відступ у позначенні формули';

  @override
  String get errFormulaNumberOutside => 'Номер формули набраний поза формулою';

  @override
  String get errFigureAlignment => 'Невірне вирівнювання рисунка';

  @override
  String get errFigureBlankLine => 'Відсутній пустий рядок перед/після рисунка';

  @override
  String get errFigureMissingCaption => 'Відсутній підпис рисунка';

  @override
  String get errFigureUnexpectedInCaption => 'Креслення у підписі';

  @override
  String get errFigureCaptionFormat =>
      'Неправильний формат підпису рисунка (очікується: «Рисунок <номер> - <назва>»)';

  @override
  String get errStructuralElementMissing =>
      'Відсутній обов\'язковий структурний елемент';

  @override
  String get errStructuralElementOrder =>
      'Порушено порядок структурних елементів документа';

  @override
  String get warnStructuralElementNewPage =>
      'Структурний елемент не починається з нової сторінки';

  @override
  String get err000 => 'Помилка відкриття файлу';

  @override
  String get valueDefaultFont => 'Шрифт за замовчуванням';

  @override
  String get valueAlignmentLeft => 'По лівому краю';

  @override
  String get valueAlignmentRight => 'По правому краю';

  @override
  String get valueAlignmentCenter => 'По центру';

  @override
  String get valueAlignmentBoth => 'По ширині';

  @override
  String get valueAlignmentDistribute => 'Розподілено';

  @override
  String get valueAlignmentBothOrRight => 'По ширині або правому краю';

  @override
  String get valueListFormatDecimal => 'арабські цифри';

  @override
  String get valueListFormatLowerLetter => 'літери (нижній регістр)';

  @override
  String get valueListFormatUpperLetter => 'літери (верхній регістр)';

  @override
  String get valueListFormatLowerRoman => 'римські числа (нижній регістр)';

  @override
  String get valueListFormatUpperRoman => 'римські числа (верхній регістр)';

  @override
  String get valueListFormatBullet => 'позначка (маркер)';

  @override
  String get valueListFormatOther => 'інший формат';

  @override
  String get valueBibliographyPlainNumber => 'Лише номер без дужок і крапок';

  @override
  String get valueListConsistent => 'Однаковий формат';

  @override
  String get valueFigureNoBlankBefore => 'немає пустого рядка перед';

  @override
  String get valueFigureNoBlankAfter => 'немає пустого рядка після';

  @override
  String get valueFigureOneBlankLine => 'один пустий рядок';

  @override
  String get valueFigureCaptionParagraph => 'Параграф з підписом «Рисунок»';

  @override
  String get valueFigureCaptionMissing => 'відсутній';

  @override
  String get valueFigureNoDrawing => 'Відсутність креслення';

  @override
  String get valueFigureDrawingPresent => 'Креслення присутнє';

  @override
  String get valueFigureCaptionFormat => '«Рисунок <номер> - <назва>»';

  @override
  String get valueFormulaInsertViaTool =>
      'Формула має бути вставлена через Вставлення → Формула';

  @override
  String get valueFormulaNumberInsideFormula =>
      'Номер має бути частиною формули: після виразу введіть #(N) і натисніть Enter';

  @override
  String get valueFormulaOnePerLine => '1 формула в рядку';

  @override
  String get valueFormulaBlankLineBefore => 'Порожній рядок перед формулою';

  @override
  String get valueFormulaBlankLineAfter => 'Порожній рядок після формули';

  @override
  String get valueFormulaNotationBlockAfter =>
      'Блок пояснень «де» після формули';

  @override
  String get valueFormulaNotationBlockMissing => 'Блок пояснень «де» відсутній';

  @override
  String get valueFormulaNotationDirectlyBelow =>
      'Пояснення «де» безпосередньо під формулою (без відступу)';

  @override
  String get valueFormulaBlankLineAfterNotation =>
      'Порожній рядок після блоку пояснень';

  @override
  String get valueDocumentStart => 'Початок документу';

  @override
  String get valuePlaceholderFormula => '[Формула]';

  @override
  String get valuePlaceholderBlankLine => '[Порожній рядок]';

  @override
  String get valueStructuralPageBreakBefore =>
      'Розрив сторінки перед елементом';

  @override
  String get valueStructuralAbstract => 'РЕФЕРАТ';

  @override
  String get valueStructuralContents => 'ЗМІСТ';

  @override
  String get valueStructuralAbbreviations => 'ПЕРЕЛІК ПОЗНАК ТА СКОРОЧЕНЬ';

  @override
  String get valueStructuralIntroduction => 'ВСТУП';

  @override
  String get valueStructuralConclusions => 'ВИСНОВКИ';

  @override
  String get valueStructuralReferences => 'СПИСОК ДЖЕРЕЛ ІНФОРМАЦІЇ';

  @override
  String get valueStructuralAppendix => 'ДОДАТОК';

  @override
  String valueCentimeters(String value) {
    return '$value см';
  }

  @override
  String get errFirstLineIndentation => 'Невірний відступ першого рядка абзацу';

  @override
  String get warnFirstLineHanging =>
      'Виявлено виступ (hanging indent). Бажано використовувати відступ першого рядка (firstLine)';
}
