package com.cmps.thesischecker.checker;

import com.cmps.thesischecker.model.ErrorCategory;
import com.cmps.thesischecker.model.FormatError;
import com.cmps.thesischecker.model.ListLevelState;
import com.cmps.thesischecker.model.MarkerDefinition;
import com.cmps.thesischecker.model.NumberingFormat;
import com.cmps.thesischecker.requirements.RequirementsHolder;
import com.cmps.thesischecker.utils.BibliographyUtils;
import com.cmps.thesischecker.utils.FormulaUtils;
import com.cmps.thesischecker.utils.MainContentUtils;
import com.cmps.thesischecker.utils.StyleUtils;
import org.apache.poi.xwpf.usermodel.XWPFAbstractNum;
import org.apache.poi.xwpf.usermodel.XWPFDocument;
import org.apache.poi.xwpf.usermodel.XWPFNum;
import org.apache.poi.xwpf.usermodel.XWPFParagraph;
import org.apache.poi.xwpf.usermodel.XWPFStyle;
import org.apache.poi.xwpf.usermodel.XWPFStyles;
import org.apache.poi.xwpf.usermodel.XWPFNumbering;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.CTAbstractNum;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.CTLvl;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.CTNumPr;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.CTPPrGeneral;

import java.io.FileInputStream;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class ListChecker implements Checker {

    private static final Pattern MANUAL_LIST_PATTERN = Pattern.compile(
            "^\\s*(?:\\d+[.)]|[а-яА-ЯіїєґІЇЄҐa-zA-Z][.)]|[-–—•*])\\s+"
    );

    private static final Pattern BIBLIOGRAPHY_MANUAL_MARKER_PATTERN = Pattern.compile(
            "^\\s*(\\d+(?:[.)]|(?=\\s|$))|[-–—•*])\\s*"
    );

    private static final Pattern BIBLIOGRAPHY_VALID_MARKER_PATTERN = Pattern.compile(
            "^\\s*\\d+\\s+"
    );

    private static final Pattern PLACEHOLDER_DOT_PATTERN = Pattern.compile(".*%\\d+\\.$");

    private static final Pattern PLACEHOLDER_BRACKET_PATTERN = Pattern.compile(".*%\\d+\\)$");

    /**
     * Returns the error category for this instance.
     *
     * @return {@link ErrorCategory#LIST_FORMATTING} indicating list-formatting issues
     */
    @Override
    public ErrorCategory getErrorCategory() {
        return ErrorCategory.LIST_FORMATTING;
    }

    /**
     * Runs all list-formatting checks against the given .docx file.
     *
     * @param filePath absolute or relative path to the .docx file to check
     * @return the list of format errors found; empty if the document has no list
     *         formatting issues or contains no lists
     */
    @Override
    public List<FormatError> check(String filePath) {
        List<FormatError> allErrors = new ArrayList<>();

        try (FileInputStream fis = new FileInputStream(filePath);
             XWPFDocument doc = new XWPFDocument(fis)) {

            Map<BigInteger, ListLevelState> stateByNumId = new HashMap<>();
            Set<String> reportedBibliographyMarkers = new HashSet<>();

            boolean inBibliography = false;


            for (XWPFParagraph paragraph : MainContentUtils.getMainContentParagraphs(doc)) {
                String paragraphText = paragraph.getText().trim();
                if (paragraphText.isEmpty()) {
                    continue;
                }

                if (BibliographyUtils.isBibliographyHeading(paragraphText)) {
                    inBibliography = true;
                    continue;
                }
                if (inBibliography && BibliographyUtils.isOtherStructuralHeading(paragraphText)) {
                    inBibliography = false;
                }

                // The bibliography has its own marker rule: a plain number without brackets or periods.
                if (inBibliography) {
                    checkBibliographyManualList(
                            paragraph,
                            paragraphText,
                            reportedBibliographyMarkers,
                            allErrors
                    );

                    checkBibliographyParagraph(
                            doc,
                            paragraph,
                            paragraphText,
                            reportedBibliographyMarkers,
                            allErrors
                    );

                    continue;
                }

                if (isManualList(paragraphText) && !FormulaUtils.isNotationParagraph(paragraph)) {
                    allErrors.add(buildManualListWarning(paragraphText));
                    continue;
                }

                ListInfo listInfo = resolveListInfo(paragraph);
                if (listInfo == null) {
                    continue;
                }

                List<MarkerDefinition> markers = resolveMarkerDefinitions(doc, listInfo.numId(), listInfo.ilvl());
                if (markers.isEmpty()) {
                    continue;
                }

                ListLevelState state = stateByNumId.computeIfAbsent(listInfo.numId(), ignored -> new ListLevelState());

                checkLevelSkip(paragraphText, listInfo.ilvl(), state, allErrors);

                Set<String> resolvedFormats = extractFormats(markers);
                if (resolvedFormats.size() > 1) {
                    allErrors.add(buildFormatMismatchError(paragraphText, resolvedFormats));
                    continue;
                }

                String resolvedFormat = resolvedFormats.iterator().next();
                checkFormatConsistency(paragraphText, listInfo.ilvl(), resolvedFormat, state, allErrors);

                // A number without a bracket ("1") is allowed only for lists of complete sentences
                // (п. 6.2.9), which start with a capital letter; otherwise "1)" is required (п. 6.2.6).
                MarkerDefinition firstMarker = markers.getFirst();
                if (firstMarker.hasNoClosingSymbol()
                        && !startsWithUpperCase(paragraphText)
                        && state.markNoBracketReported(listInfo.ilvl())) {
                    allErrors.add(buildMissingBracketError(paragraphText, buildDisplayedMarker(firstMarker)));
                }

                if (state.markMarkerValidated(listInfo.ilvl())) {
                    MarkerDefinition representativeMarker = markers.getFirst();
                    FormatError markerError = validateMarker(paragraphText, representativeMarker);
                    if (markerError != null) {
                        allErrors.add(markerError);
                    }
                }
            }

        } catch (Exception e) {
            allErrors.add(buildException(e));
        }

        return allErrors;
    }

    /**
     * Checks whether a bibliography list is manually formatted and reports
     * warnings or errors for its marker format.
     *
     * @param paragraph the paragraph to check
     * @param paragraphText the paragraph text
     * @param reportedMarkers the set of already reported marker types
     * @param allErrors the list to which detected issues are added
     */
    private void checkBibliographyManualList(
            XWPFParagraph paragraph,
            String paragraphText,
            Set<String> reportedMarkers,
            List<FormatError> allErrors) {

        if (resolveListInfo(paragraph) != null) {
            return;
        }

        Matcher matcher = BIBLIOGRAPHY_MANUAL_MARKER_PATTERN.matcher(paragraphText);

        if (matcher.find()) {
            String foundMarker = matcher.group(1);

            allErrors.add(buildManualListWarning(paragraphText));

            if (!BIBLIOGRAPHY_VALID_MARKER_PATTERN.matcher(paragraphText).find()
                    && reportedMarkers.add("manual-marker:" + foundMarker)) {
                allErrors.add(buildBibliographyMarkerError(paragraphText, foundMarker));
            }
        }
    }

    /**
     * Checks the automatic numbering format of a bibliography paragraph.
     *
     * @param doc the Word document
     * @param paragraph the paragraph to check
     * @param paragraphText the paragraph's text
     * @param reportedMarkers the set of already reported numbering markers
     * @param allErrors the list of detected formatting errors
     */
    private void checkBibliographyParagraph(
            XWPFDocument doc,
            XWPFParagraph paragraph,
            String paragraphText,
            Set<String> reportedMarkers,
            List<FormatError> allErrors) {

        ListInfo listInfo = resolveListInfo(paragraph);

        if (listInfo == null) {
            return;
        }

        List<MarkerDefinition> markers = resolveMarkerDefinitions(doc, listInfo.numId(), listInfo.ilvl());
        if (markers.isEmpty() || !reportedMarkers.add(listInfo.numId() + ":" + listInfo.ilvl())) {
            return;
        }

        for (MarkerDefinition marker : markers) {
            if (!marker.isPlainNumber()) {
                allErrors.add(buildBibliographyMarkerError(
                        paragraphText,
                        buildDisplayedMarker(marker)
                ));
                return;
            }
        }
    }

    /**
     * Checks whether the text starts with a capital letter, ignoring leading quotes and
     * other punctuation. A text that starts with a digit does not count as capitalised.
     *
     * @param text paragraph text
     * @return true if the first letter or digit of the text is an upper-case letter
     */
    private static boolean startsWithUpperCase(String text) {
        for (int i = 0; i < text.length(); ) {
            int codePoint = text.codePointAt(i);
            if (Character.isLetterOrDigit(codePoint)) {
                return Character.isUpperCase(codePoint);
            }
            i += Character.charCount(codePoint);
        }
        return false;
    }

    /**
     * Renders a numbering level the way the author sees it in Word, e.g. "%1." -> "1.",
     * "%1)" -> "1)", a bullet -> the bullet character.
     *
     * @param marker marker definition resolved for the paragraph's level
     * @return human-readable marker for the 'found' field
     */
    private static String buildDisplayedMarker(MarkerDefinition marker) {
        String lvlText = marker.getLvlText();
        if (lvlText == null || lvlText.isBlank()) {
            return marker.getFriendlyFormat();
        }

        String trimmed = lvlText.trim();
        if (marker.isBullet()) {
            return trimmed;
        }

        String sample = switch (marker.getFormat()) {
            case "lowerletter", "ukrainianlower", "russianlower" -> "а";
            case "upperletter" -> "А";
            case "lowerroman" -> "i";
            case "upperroman" -> "I";
            default -> "1";
        };
        return trimmed.replaceAll("%\\d+", sample);
    }

    /**
     * Checks whether a paragraph appears to be manually formatted as a list <br>
     * (e.g., starting with a bullet character) instead of using Word's built-in numbering features.
     *
     * @param paragraphText text of the paragraph to check
     * @return true if the paragraph appears to be manually formatted as a list, false otherwise
     */
    private boolean isManualList(String paragraphText) {
        return MANUAL_LIST_PATTERN.matcher(paragraphText).find();
    }

    /**
     * Checks whether the current paragraph's indentation level skips over one or more
     * levels relative to the last level seen for the same list, and records the current
     * level as the new last-seen level.
     *
     * @param paragraphText text of the paragraph being checked, used for error reporting
     * @param ilvl          indentation level of the current paragraph
     * @param state         running state for the list this paragraph belongs to
     * @param allErrors     list of errors to append to if a level skip is detected
     */
    private void checkLevelSkip(String paragraphText, BigInteger ilvl, ListLevelState state, List<FormatError> allErrors) {
        Integer lastLevel = state.getLastLevel();
        int currentLevel = ilvl.intValue();

        boolean levelSkipped = (lastLevel != null && currentLevel > lastLevel + 1)
                || (lastLevel == null && currentLevel > 0);

        if (levelSkipped) {
            allErrors.add(buildLevelSkipError(paragraphText, currentLevel));
        }

        state.setLastLevel(currentLevel);
    }

    /**
     * Checks that the numbering format observed for a given level is consistent with the
     * format previously recorded for the same level, and records the format if this is
     * the first paragraph seen at this level.
     *
     * @param paragraphText  text of the paragraph being checked, used for error reporting
     * @param ilvl           indentation level of the current paragraph
     * @param resolvedFormat numbering format resolved for the current paragraph
     * @param state          running state for the list this paragraph belongs to
     * @param allErrors      list of errors to append to if a format mismatch is detected
     */
    private void checkFormatConsistency(String paragraphText, BigInteger ilvl, String resolvedFormat,
                                        ListLevelState state, List<FormatError> allErrors) {
        String expectedFormat = state.getExpectedFormat(ilvl);
        if (expectedFormat == null) {
            state.recordFormat(ilvl, resolvedFormat);
            return;
        }

        if (!expectedFormat.equalsIgnoreCase(resolvedFormat)) {
            allErrors.add(buildFormatMismatchError(paragraphText, Set.of(resolvedFormat)));
        }
    }

    /**
     * Validates a marker definition against the standard's rules for in-text lists:
     * the format must be one of the allowed formats, decimal/lowerLetter markers must be
     * closed with a bracket, and bullet markers must use a dash character.
     * <p>
     * Note: exclusion of specific Ukrainian letters (є, з, і, ї, й, о, ч, ь) for the
     * lowerLetter format is not checked here, since the actual letter used for a given
     * paragraph is computed by Word from its position in the sequence and is not stored
     * explicitly per paragraph in the document XML.
     *
     * @param paragraphText text of the paragraph being checked, used for error reporting
     * @param marker        marker definition resolved for the paragraph's list level
     * @return a format error describing the first rule violation found, or null if the
     *         marker satisfies all checked rules
     */
    private FormatError validateMarker(String paragraphText, MarkerDefinition marker) {
        if (!marker.isFormatAllowed()) {
            return buildMarkerFormatError(paragraphText, marker);
        }

        if (marker.isBullet()) {
            if (!marker.hasValidBulletChar()) {
                String foundChar = marker.getLvlText() != null ? marker.getLvlText().trim() : "";
                return buildBulletCharError(paragraphText, foundChar);
            }
            return null;
        }

        if (!marker.hasValidClosingSymbol()) {
            return buildMarkerSuffixError(paragraphText, marker.getLvlText());
        }

        return null;
    }

    /**
     * Builds the error reported when the checker itself fails to open or parse the file.
     *
     * @param e the exception that was caught while opening or reading the document
     * @return a format error describing the file-level failure
     */
    private static FormatError buildException(Exception e) {
        FormatError error = new FormatError();
        error.setId("err_000");
        error.setCategory(ErrorCategory.FILE);
        error.setSeverity("error");
        error.setTitle("Помилка відкриття файлу: " + e.getMessage());
        error.setParagraphText("");
        return error;
    }

    /**
     * Builds the error reported when a paragraph's indentation level skips over one or
     * more levels relative to the previous paragraph in the same list.
     *
     * @param paragraphText text of the paragraph where the skip was detected
     * @param foundLevel    indentation level found in the paragraph
     * @return a format error describing the level-skip violation
     */
    private static FormatError buildLevelSkipError(String paragraphText, int foundLevel) {
        FormatError error = new FormatError();
        error.setId("err_list_level_skip");
        error.setCategory(ErrorCategory.LIST_FORMATTING);
        error.setSeverity("error");
        error.setTitle("Пропущено рівень вкладеності списку");
        error.setParagraphText(paragraphText);
        error.setFound(Set.of(String.valueOf(foundLevel)));
        error.setExpected(RequirementsHolder.getListLevelStep());
        return error;
    }

    /**
     * Builds the error reported when a list level uses more than one numbering format,
     * or a format different from the one previously recorded for that level.
     *
     * @param paragraphText text of the paragraph where the mismatch was detected
     * @param foundFormats  the numbering format(s) found for the paragraph's level
     * @return a format error describing the format-mismatch violation
     */
    private static FormatError buildFormatMismatchError(String paragraphText, Set<String> foundFormats) {
        FormatError error = new FormatError();
        error.setId("err_list_format");
        error.setCategory(ErrorCategory.LIST_FORMATTING);
        error.setSeverity("error");
        error.setTitle("Невідповідний формат нумерації на одному рівні списку");
        error.setParagraphText(paragraphText);
        error.setFound(foundFormats);
        error.setExpected(RequirementsHolder.getListFormattingConsistency());
        return error;
    }

    /**
     * Builds the error reported when a list level uses a numbering format that is not
     * one of the formats allowed by the standard.
     *
     * @param paragraphText text of the paragraph where the disallowed format was found
     * @param marker        the marker definition resolved for the paragraph's level;
     *                      used to extract a human-readable value for the 'found' field
     * @return a format error describing the disallowed-format violation
     */
    private static FormatError buildMarkerFormatError(String paragraphText, MarkerDefinition marker) {
        FormatError error = new FormatError();
        error.setId("err_list_marker_format");
        error.setCategory(ErrorCategory.LIST_FORMATTING);
        error.setSeverity("error");
        error.setTitle("Недозволений формат позначення переліку");
        error.setParagraphText(paragraphText);

        String displayedFound = marker.getFriendlyFormat();
        if (NumberingFormat.OTHER.getDisplayName().equals(displayedFound)) {
            displayedFound = marker.getFormat();
        }

        error.setFound(Set.of(displayedFound));
        error.setExpected(RequirementsHolder.getListAllowedMarkerFormats());
        return error;
    }

    /**
     * Builds the error reported when a decimal or lowerLetter marker is closed with a
     * period instead of the required bracket.
     *
     * @param paragraphText text of the paragraph where the wrong closing symbol was found
     * @param foundLvlText  the raw level text pattern found for the paragraph's level
     * @return a format error describing the wrong-closing-symbol violation
     */
    private static FormatError buildMarkerSuffixError(String paragraphText, String foundLvlText) {
        FormatError error = new FormatError();
        error.setId("err_list_marker_suffix");
        error.setCategory(ErrorCategory.LIST_FORMATTING);
        error.setSeverity("error");
        error.setTitle("Пункт переліку має закінчуватися дужкою, а не крапкою");
        error.setParagraphText(paragraphText);

        String displayedFound;
        if (foundLvlText == null) {
            displayedFound = "";
        } else {
            String t = foundLvlText.trim();
            // If level text is a placeholder pattern like "%1." extract the punctuation only
            if (PLACEHOLDER_DOT_PATTERN.matcher(t).matches()) {
                displayedFound = ".";
            } else if (PLACEHOLDER_BRACKET_PATTERN.matcher(t).matches()) {
                displayedFound = ")";
            } else if (t.length() == 1) {
                displayedFound = t;
            } else {
                char last = t.charAt(t.length() - 1);
                if (last == '.' || last == ')') {
                    displayedFound = String.valueOf(last);
                } else {
                    displayedFound = t;
                }
            }
        }

        error.setFound(Set.of(displayedFound));
        error.setExpected(RequirementsHolder.getListMarkerClosingSymbol());
        return error;
    }

    /**
     * Builds the error reported when a bullet-style marker uses a symbol other than an
     * allowed dash character.
     *
     * @param paragraphText text of the paragraph where the disallowed bullet symbol was found
     * @param foundChar     the raw level text (bullet character) found for the paragraph's level
     * @return a format error describing the disallowed-bullet-character violation
     */
    private static FormatError buildBulletCharError(String paragraphText, String foundChar) {
        FormatError error = new FormatError();
        error.setId("err_list_bullet_char");
        error.setCategory(ErrorCategory.LIST_FORMATTING);
        error.setSeverity("error");
        error.setTitle("Недозволений символ маркера переліку — має бути тире");
        error.setParagraphText(paragraphText);
        error.setFound(Set.of(foundChar));
        error.setExpected(RequirementsHolder.getListBulletChar());
        return error;
    }

    /**
     * Builds the error reported when a list is numbered without a bracket ("1") although its items
     * are not complete sentences starting with a capital letter.
     *
     * @param paragraphText text of the first list item that does not start with a capital letter
     * @param foundMarker   the marker as the author sees it (e.g. "1")
     * @return a format error describing the missing-bracket violation
     */
    private static FormatError buildMissingBracketError(String paragraphText, String foundMarker) {
        FormatError error = new FormatError();
        error.setId("err_list_marker_no_bracket");
        error.setCategory(ErrorCategory.LIST_FORMATTING);
        error.setSeverity("error");
        error.setTitle("Номер пункту переліку без дужки допускається лише для речень з великої літери");
        error.setParagraphText(paragraphText);
        error.setFound(Set.of(foundMarker));
        error.setExpected(RequirementsHolder.getListMarkerClosingSymbol());
        return error;
    }

    /**
     * Builds the error reported when a bibliography entry is numbered with anything
     * other than a plain number (for example "1." or "1)").
     *
     * @param paragraphText text of the bibliography paragraph where the marker was found
     * @param foundMarker   the marker as the author sees it (e.g. "1.", "1)", "–")
     * @return a format error describing the bibliography-marker violation
     */
    private static FormatError buildBibliographyMarkerError(String paragraphText, String foundMarker) {
        FormatError error = new FormatError();
        error.setId("err_bibliography_marker");
        error.setCategory(ErrorCategory.LIST_FORMATTING);
        error.setSeverity("error");
        error.setTitle("Нумерація у списку джерел інформації має бути без дужок і крапок (лише номер)");
        error.setParagraphText(paragraphText);
        error.setFound(Set.of(foundMarker));
        error.setExpected(RequirementsHolder.getBibliographyMarkerFormat());
        return error;
    }

    /**
     * Builds the warning reported when a paragraph appears to be manually formatted as a list <br>
     * (e.g., starting with a bullet character) instead of using Word's built-in numbering features
     *
     * @param paragraphText text of the paragraph where the manual formatting can be detected
     * @return a format error describing the manual formatting warning
     */
    private static FormatError buildManualListWarning(String paragraphText) {
        FormatError error = new FormatError();
        error.setId("warn_list_manual");
        error.setCategory(ErrorCategory.LIST_FORMATTING);
        error.setSeverity("warning");
        error.setTitle("Виявлено ручне форматування переліку (не використовується вбудована нумерація)");
        error.setParagraphText(paragraphText);
        return error;
    }

    /**
     * Resolves the numbering id and indentation level that apply to a paragraph, either
     * from the paragraph's own direct numbering properties or, failing that, from its
     * style hierarchy. (Walking up the "based on" chain until numbering properties are
     * found or the chain ends.)
     *
     * @param paragraph the paragraph to resolve list information for
     * @return the resolved numbering id and indentation level, or null if the paragraph
     *         is not part of a numbered list
     */
    private ListInfo resolveListInfo(XWPFParagraph paragraph) {
        BigInteger numId = paragraph.getNumID();
        BigInteger ilvl = paragraph.getNumIlvl();

        if (numId != null && ilvl != null) {
            return new ListInfo(numId, ilvl);
        }

        XWPFStyles styles = paragraph.getDocument().getStyles();
        if (styles == null) {
            return null;
        }

        String styleId = paragraph.getStyle();
        if (styleId == null) {
            styleId = StyleUtils.getNormalStyleId(styles);
        }

        while (styleId != null) {
            XWPFStyle style = styles.getStyle(styleId);
            if (style == null || style.getCTStyle() == null) {
                break;
            }

            CTNumPr numPr = getNumPr(style.getCTStyle().getPPr());
            if (numId == null && numPr != null && numPr.getNumId() != null && numPr.getNumId().getVal() != null) {
                numId = numPr.getNumId().getVal();
            }
            if (ilvl == null && numPr != null && numPr.getIlvl() != null && numPr.getIlvl().getVal() != null) {
                ilvl = numPr.getIlvl().getVal();
            }

            if (numId != null && ilvl != null) {
                break;
            }

            if (!style.getCTStyle().isSetBasedOn() || style.getCTStyle().getBasedOn() == null) {
                break;
            }

            styleId = style.getCTStyle().getBasedOn().getVal();
        }

        if (numId == null || ilvl == null) {
            return null;
        }

        return new ListInfo(numId, ilvl);
    }

    /**
     * Extracts the numbering properties from a style's paragraph properties, if present.
     *
     * @param pPr the style's general paragraph properties, may be null
     * @return the numbering properties defined on the style, or null if none are set
     */
    private CTNumPr getNumPr(CTPPrGeneral pPr) {
        if (pPr == null || !pPr.isSetNumPr() || pPr.getNumPr() == null) {
            return null;
        }
        return pPr.getNumPr();
    }

    /**
     * Resolves all marker definitions declared for a given numbering id and indentation
     * level in the document's abstract numbering definitions. Normally returns a single
     * definition; may return more than one if the document declares conflicting entries
     * for the same level.
     *
     * @param document the document to read numbering definitions from
     * @param numId    the numbering id referenced by the paragraph
     * @param ilvl     the indentation level referenced by the paragraph
     * @return the list of marker definitions found for this numId/ilvl combination;
     *         empty if no numbering or no matching level definition exists
     */
    private List<MarkerDefinition> resolveMarkerDefinitions(XWPFDocument document, BigInteger numId, BigInteger ilvl) {
        XWPFNumbering numbering = document.getNumbering();
        if (numbering == null) {
            return List.of();
        }

        XWPFNum num = numbering.getNum(numId);
        if (num == null || num.getCTNum() == null || num.getCTNum().getAbstractNumId() == null
                || num.getCTNum().getAbstractNumId().getVal() == null) {
            return List.of();
        }

        BigInteger abstractNumId = num.getCTNum().getAbstractNumId().getVal();
        XWPFAbstractNum abstractNum = numbering.getAbstractNum(abstractNumId);
        if (abstractNum == null) {
            return List.of();
        }

        CTAbstractNum ctAbstractNum = abstractNum.getCTAbstractNum();
        if (ctAbstractNum == null) {
            return List.of();
        }

        List<MarkerDefinition> markers = new ArrayList<>();
        for (CTLvl lvl : ctAbstractNum.getLvlList()) {
            if (lvl.getIlvl() != null && Objects.equals(lvl.getIlvl(), ilvl) && lvl.getNumFmt() != null
                    && lvl.getNumFmt().getVal() != null) {
                markers.add(MarkerDefinition.fromCTLvl(lvl));
            }
        }

        return markers;
    }

    /**
     * Extracts the distinct numbering formats used across a set of marker definitions.
     *
     * @param markers marker definitions to extract formats from
     * @return the set of distinct (lower-cased) numbering formats found
     */
    private Set<String> extractFormats(List<MarkerDefinition> markers) {
        Set<String> formats = new LinkedHashSet<>();
        for (MarkerDefinition marker : markers) {
            formats.add(marker.getFormat());
        }
        return formats;
    }

    /**
     * Resolved numbering id and indentation level for a single paragraph.
     *
     * @param numId the numbering id the paragraph belongs to
     * @param ilvl  the indentation level of the paragraph within that numbering
     */
    private record ListInfo(BigInteger numId, BigInteger ilvl) {
    }
}
