/// Central enum with all available thesis checks.
enum Check {
  fontName('FONT_NAME'),
  fontSize('FONT_SIZE'),
  lineSpacing('LINE_SPACING'),
  alignment('ALIGNMENT'),
  listFormatting('LIST_FORMATTING'),
  spacing('SPACING'),
  indentation('INDENTATION'),
  firstLineIndentation('FIRST_LINE_INDENTATION'),
  structuralElement('STRUCTURAL_ELEMENT'),
  formula('FORMULA'),
  figure('FIGURE'),
  table('TABLE'),
  other('OTHER');

  final String name;
  const Check(this.name);
}
