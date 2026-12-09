package com.cmps.thesischecker.utils;

import org.apache.poi.xwpf.usermodel.XWPFDocument;
import org.apache.poi.xwpf.usermodel.XWPFParagraph;
import org.apache.poi.xwpf.usermodel.XWPFStyle;
import org.apache.poi.xwpf.usermodel.XWPFStyles;
import org.junit.jupiter.api.AfterAll;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.CTStyle;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.STStyleType;

import java.io.FileInputStream;
import java.io.IOException;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class ParagraphUtilsTest {

    private static final String CORRECT_FILE = "src/test/resources/correct_paragraph_utils_test.docx";
    private static final String INCORRECT_FILE = "src/test/resources/incorrect_paragraph_utils_test.docx";

    private static XWPFDocument correctDoc;
    private static List<XWPFParagraph> correctParagraphs;

    @BeforeAll
    static void setUp() throws IOException {
        correctDoc = new XWPFDocument(new FileInputStream(CORRECT_FILE));
        correctParagraphs = correctDoc.getParagraphs();
    }

    @AfterAll
    static void tearDown() throws IOException {
        if (correctDoc != null) {
            correctDoc.close();
        }
    }

    @Test
    void getNearestParagraphText_paragraphHasText_returnsOwnText() {
        // GIVEN
        XWPFParagraph p1 = correctParagraphs.getFirst();

        // WHEN
        String result = ParagraphUtils.getNearestParagraphText(p1, correctParagraphs);

        // THEN
        assertEquals("First paragraph", result);
    }

    @Test
    void getNearestParagraphText_currentIsEmpty_returnsPreviousText() {
        // GIVEN
        XWPFParagraph p3 = correctParagraphs.get(2);

        // WHEN
        String result = ParagraphUtils.getNearestParagraphText(p3, correctParagraphs);

        // THEN
        assertEquals("Second paragraph", result);
    }

    @Test
    void getNearestParagraphText_previousIsAlsoEmpty_returnsNextText() {
        // GIVEN
        XWPFParagraph p4 = correctParagraphs.get(3);

        // WHEN
        String result = ParagraphUtils.getNearestParagraphText(p4, correctParagraphs);

        // THEN
        assertEquals("Next paragraph", result);
    }

    @Test
    void getNearestParagraphText_allParagraphsAreEmpty_returnsEmpty() throws IOException {
        // GIVEN
        try (XWPFDocument emptyDoc = new XWPFDocument(new FileInputStream(INCORRECT_FILE))) {
            List<XWPFParagraph> emptyParagraphs = emptyDoc.getParagraphs();
            XWPFParagraph emptyParagraph = emptyParagraphs.get(1);

            // WHEN
            String result = ParagraphUtils.getNearestParagraphText(emptyParagraph, List.of(emptyParagraph));

            // THEN
            assertEquals("There is no text in the document with the incorrectly formatted image.", result);
        }
    }

    @Test
    void getNearestParagraphText_nullParagraph_returnsEmpty() {
        // GIVEN
        XWPFParagraph nullParagraph = null;

        // WHEN
        String result = ParagraphUtils.getNearestParagraphText(nullParagraph, correctParagraphs);

        // THEN
        assertEquals("ERROR: Cannot find nearest to image text. Index is < 0", result);
    }

    @Test
    void getNearestParagraphText_paragraphWithTextNotInList_returnsOwnText() throws IOException {
        // GIVEN
        XWPFParagraph outsideParagraph;
        try (XWPFDocument otherDoc = new XWPFDocument()) {
            outsideParagraph = otherDoc.createParagraph();
            outsideParagraph.createRun().setText("From other doc");
        }

        // WHEN
        String result = ParagraphUtils.getNearestParagraphText(outsideParagraph, correctParagraphs);

        // THEN
        assertEquals("From other doc", result);
    }


    @Test
    @DisplayName("Should recognize paragraph with uppercase text")
    void paragraphIsUpperCase_withUppercaseText() {
        // GIVEN
        XWPFParagraph paragraph = correctDoc.createParagraph();
        paragraph.createRun().setText("UPPERCASE TEXT");

        // WHEN
        boolean result = ParagraphUtils.paragraphIsUpperCase(paragraph);

        // THEN
        assertTrue(result);
    }

    @Test
    @DisplayName("Should not recognize paragraph with lowercase text")
    void paragraphIsUpperCase_withLowercaseText() {
        // GIVEN
        XWPFParagraph paragraph = correctDoc.createParagraph();
        paragraph.createRun().setText("lowercase text");

        // WHEN
        boolean result = ParagraphUtils.paragraphIsUpperCase(paragraph);

        // THEN
        assertFalse(result);
    }

    @Test
    @DisplayName("Should recognize paragraph with caps formatting")
    void paragraphIsUpperCase_withCapsFormatting() {
        // GIVEN
        XWPFStyle style = createParagraphStyle("CapsStyle");
        style.getCTStyle().addNewRPr().addNewCaps();

        XWPFParagraph paragraph = createParagraph();
        paragraph.setStyle("CapsStyle");

        // WHEN
        boolean result = ParagraphUtils.paragraphIsUpperCase(paragraph);

        // THEN
        assertTrue(result);
    }

    @Test
    @DisplayName("Should recognize paragraph with small caps formatting")
    void paragraphIsUpperCase_withSmallCapsFormatting() {
        // GIVEN
        XWPFStyle style = createParagraphStyle("SmallCapsStyle");
        style.getCTStyle().addNewRPr().addNewSmallCaps();

        XWPFParagraph paragraph = createParagraph();
        paragraph.setStyle("SmallCapsStyle");

        // WHEN
        boolean result = ParagraphUtils.paragraphIsUpperCase(paragraph);

        // THEN
        assertTrue(result);
    }

    @Test
    @DisplayName("Should recognize paragraph with inherited caps formatting")
    void paragraphIsUpperCase_withInheritedCapsFormatting() {
        // GIVEN
        XWPFStyles styles = getOrCreateStyles();

        XWPFStyle parentStyle = createParagraphStyle("ParentCapsStyle");
        parentStyle.getCTStyle().addNewRPr().addNewCaps();
        styles.addStyle(parentStyle);

        XWPFStyle childStyle = createParagraphStyle("ChildStyle");
        childStyle.getCTStyle()
                .addNewBasedOn()
                .setVal("ParentCapsStyle");
        styles.addStyle(childStyle);

        XWPFParagraph paragraph = createParagraph();
        paragraph.setStyle("ChildStyle");

        // WHEN
        boolean result = ParagraphUtils.paragraphIsUpperCase(paragraph);

        // THEN
        assertTrue(result);
    }


    private XWPFParagraph createParagraph() {
        XWPFParagraph paragraph = correctDoc.createParagraph();
        paragraph.createRun().setText("lowercase text");
        return paragraph;
    }

    private XWPFStyles getOrCreateStyles() {
        XWPFStyles styles = correctDoc.getStyles();

        if (styles == null) {
            styles = correctDoc.createStyles();
        }

        return styles;
    }

    private XWPFStyle createParagraphStyle(String styleId) {
        CTStyle ctStyle = CTStyle.Factory.newInstance();
        ctStyle.setStyleId(styleId);

        XWPFStyle style = new XWPFStyle(ctStyle);
        style.setType(STStyleType.PARAGRAPH);

        getOrCreateStyles().addStyle(style);

        return style;
    }
}
