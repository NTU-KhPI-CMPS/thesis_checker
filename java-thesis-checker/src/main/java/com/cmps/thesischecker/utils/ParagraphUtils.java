
package com.cmps.thesischecker.utils;

import org.apache.poi.ooxml.util.POIXMLUnits;
import org.apache.poi.xwpf.usermodel.XWPFParagraph;
import org.apache.poi.xwpf.usermodel.XWPFStyle;
import org.apache.poi.xwpf.usermodel.XWPFStyles;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.*;

import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.regex.Pattern;

public class ParagraphUtils {

    /**
     * Returns the visible text of a paragraph without surrounding whitespace.
     *
     * @param paragraph the paragraph to inspect
     * @return the trimmed paragraph text, or an empty string if no text is available
     */
    public static String getTrimmedText(XWPFParagraph paragraph) {
        if (paragraph == null) {
            return "";
        }

        String text = paragraph.getText();
        return text != null ? text.strip() : "";
    }

    /**
     * Checks whether a paragraph has no visible text.
     *
     * @param paragraph the paragraph to inspect
     * @return true if the paragraph is empty after trimming
     */
    public static boolean isBlank(XWPFParagraph paragraph) {
        return getTrimmedText(paragraph).isEmpty();
    }

    /**
     * Checks whether the given paragraph contains text matching the specified
     * regular expression pattern. The paragraph text is trimmed before matching,
     * and empty paragraphs are considered invalid.
     *
     * @param paragraph the paragraph to inspect
     * @param pattern the regular expression pattern used to search the paragraph text
     * @return true if the paragraph is not empty and contains a match for the pattern
     */
    public static boolean checkParagraphByPattern(XWPFParagraph paragraph, Pattern pattern) {
        if (ParagraphUtils.isBlank(paragraph)) {
            return false;
        }

        String trimmedText = ParagraphUtils.getTrimmedText(paragraph);
        return pattern.matcher(trimmedText).find();
    }

    /**
     * Checks whether the paragraph contains a picture.
     *
     * @param paragraph the paragraph to inspect
     * @return true if at least one run holds a picture
     */
    public static boolean paragraphHasPicture(XWPFParagraph paragraph) {
        CTP ctp = paragraph.getCTP();
        if (ctp == null) {
            return false;
        }

        for (CTR run : ctp.getRList()) {
            if (!run.getDrawingList().isEmpty()
                    || !run.getPictList().isEmpty()
                    || !run.getObjectList().isEmpty()) {
                return true;
            }
        }

        return false;
    }

    /**
     * Returns the text of the given paragraph if it is not blank.
     * Otherwise, searches for the nearest non-blank paragraph in the provided
     * list (looking at previous and next paragraphs) and returns its text.
     * If no non-blank paragraph is found, returns an empty string.
     *
     * @param paragraph the paragraph to get text from
     * @param paragraphs the list of all paragraphs in document order
     * @return the paragraph text, or nearest non-blank paragraph text, or empty string
     */
    public static String getNearestParagraphText(XWPFParagraph paragraph, List<XWPFParagraph> paragraphs) {
        String text = getTrimmedText(paragraph);
        if (!text.isEmpty()) {
            return text;
        }

        int index = paragraphs.indexOf(paragraph);
        if (index < 0) {
            return "ERROR: Cannot find nearest to image text. Index is < 0";
        }

        for (int offset = 1; offset < paragraphs.size(); offset++) {
            int prevIdx = index - offset;
            if (prevIdx >= 0) {
                String prevText = getTrimmedText(paragraphs.get(prevIdx));
                if (!prevText.isEmpty()) {
                    return prevText;
                }
            }

            int nextIdx = index + offset;
            if (nextIdx < paragraphs.size()) {
                String nextText = getTrimmedText(paragraphs.get(nextIdx));
                if (!nextText.isEmpty()) {
                    return nextText;
                }
            }
        }

        return "There is no text in the document with the incorrectly formatted image.";
    }

    /**
     * Checks whether a paragraph uses uppercase formatting.
     *
     * @param paragraph paragraph to check
     * @return true if the paragraph text is uppercase or uppercase formatting is enabled
     */
    public static boolean paragraphIsUpperCase(XWPFParagraph paragraph) {
        if (isBlank(paragraph)) {
            return false;
        }

        String text = getTrimmedText(paragraph);

        if (text.equals(text.toUpperCase(Locale.ROOT))) {
            return true;
        }

        XWPFStyles styles = paragraph.getDocument().getStyles();

        return isUpperCaseInParagraphStyles(paragraph, styles)
                || isUpperCaseInDocumentDefaults(styles);
    }

    /**
     * Checks whether uppercase formatting is enabled in the paragraph style hierarchy.
     *
     * @param paragraph paragraph whose style should be checked
     * @param styles document styles
     * @return true if uppercase formatting is enabled in the paragraph style or its parent styles
     */
    private static boolean isUpperCaseInParagraphStyles(
            XWPFParagraph paragraph,
            XWPFStyles styles) {

        if (styles == null) {
            return false;
        }

        return isUpperCaseInStyle(
                styles,
                paragraph.getStyleID(),
                new HashSet<>()
        );
    }

    /**
     * Checks whether uppercase formatting is enabled in a style or its parent styles.
     *
     * @param styles document styles
     * @param styleId current style identifier
     * @param visited identifiers of already checked styles
     * @return true if uppercase formatting is enabled in the style hierarchy
     */
    private static boolean isUpperCaseInStyle(
            XWPFStyles styles,
            String styleId,
            Set<String> visited) {

        if (styleId == null || !visited.add(styleId)) {
            return false;
        }

        XWPFStyle style = styles.getStyle(styleId);

        if (style == null) {
            return false;
        }

        var ctStyle = style.getCTStyle();

        if (ctStyle.isSetRPr() && isCapsEnabled(ctStyle.getRPr())) {
            return true;
        }

        if (ctStyle.isSetBasedOn()) {
            return isUpperCaseInStyle(
                    styles,
                    ctStyle.getBasedOn().getVal(),
                    visited
            );
        }

        return false;
    }

    /**
     * Checks whether uppercase formatting is enabled in document defaults.
     *
     * @param styles document styles
     * @return true if uppercase formatting is enabled in document defaults
     */
    private static boolean isUpperCaseInDocumentDefaults(XWPFStyles styles) {
        if (styles == null) {
            return false;
        }

        CTDocDefaults docDefaults = styles.getCtStyles().getDocDefaults();

        if (docDefaults == null || !docDefaults.isSetRPrDefault()) {
            return false;
        }

        CTRPr properties = docDefaults.getRPrDefault().getRPr();

        return properties != null && isCapsEnabled(properties);
    }

    /**
     * Checks whether caps or small caps formatting is enabled.
     *
     * @param properties run properties to check
     * @return true if caps or small caps formatting is enabled
     */
    private static boolean isCapsEnabled(CTRPr properties) {
        return (properties.sizeOfCapsArray() > 0
                && POIXMLUnits.parseOnOff(properties.getCapsArray(0)))
                || (properties.sizeOfSmallCapsArray() > 0
                && POIXMLUnits.parseOnOff(properties.getSmallCapsArray(0)));
    }
}
