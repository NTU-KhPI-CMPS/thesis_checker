
package com.cmps.thesischecker.utils;

import org.apache.poi.xwpf.usermodel.XWPFDocument;
import org.apache.poi.xwpf.usermodel.XWPFParagraph;
import org.apache.poi.xwpf.usermodel.XWPFStyle;
import org.apache.poi.xwpf.usermodel.XWPFStyles;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.openxmlformats.schemas.officeDocument.x2006.sharedTypes.STOnOff1;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.CTStyle;
import org.openxmlformats.schemas.wordprocessingml.x2006.main.STStyleType;

import java.io.IOException;

import static org.junit.jupiter.api.Assertions.*;

class BibliographyUtilsTest {

    private XWPFDocument document;

    @BeforeEach
    void setUp() {
        document = new XWPFDocument();
    }

    @AfterEach
    void tearDown() throws IOException {
        document.close();
    }

    @Test
    @DisplayName("Should recognize bibliography heading written in uppercase")
    void isBibliographyHeading_withUppercaseText() {
        // GIVEN
        XWPFParagraph paragraph = createParagraph(
                "СПИСОК ДЖЕРЕЛ ІНФОРМАЦІЇ"
        );

        // WHEN
        boolean result = BibliographyUtils.isBibliographyHeading(paragraph);

        // THEN
        assertTrue(result);
    }

    @Test
    @DisplayName("Should recognize bibliography heading with trailing period")
    void isBibliographyHeading_withTrailingPeriod() {
        // GIVEN
        XWPFParagraph paragraph = createParagraph(
                "СПИСОК ДЖЕРЕЛ ІНФОРМАЦІЇ."
        );

        // WHEN
        boolean result = BibliographyUtils.isBibliographyHeading(paragraph);

        // THEN
        assertTrue(result);
    }

    @Test
    @DisplayName("Should not recognize bibliography heading written in lowercase")
    void isBibliographyHeading_withLowercaseText() {
        // GIVEN
        XWPFParagraph paragraph = createParagraph(
                "Список джерел інформації"
        );

        // WHEN
        boolean result = BibliographyUtils.isBibliographyHeading(paragraph);

        // THEN
        assertFalse(result);
    }

    @Test
    @DisplayName("Should recognize bibliography heading with caps formatting")
    void isBibliographyHeading_withCapsFormatting() {
        // GIVEN
        XWPFStyle style = createParagraphStyle("CapsStyle");
        style.getCTStyle()
                .addNewRPr()
                .addNewCaps()
                .setVal(STOnOff1.ON);

        document.createStyles().addStyle(style);

        XWPFParagraph paragraph = createParagraph(
                "Список джерел інформації"
        );
        paragraph.setStyle("CapsStyle");

        // WHEN
        boolean result = BibliographyUtils.isBibliographyHeading(paragraph);

        // THEN
        assertTrue(result);
    }

    @Test
    @DisplayName("Should recognize bibliography heading with small caps formatting")
    void isBibliographyHeading_withSmallCapsFormatting() {
        // GIVEN
        XWPFStyle style = createParagraphStyle("SmallCapsStyle");
        style.getCTStyle()
                .addNewRPr()
                .addNewSmallCaps()
                .setVal(STOnOff1.ON);

        document.createStyles().addStyle(style);

        XWPFParagraph paragraph = createParagraph(
                "Список джерел інформації"
        );
        paragraph.setStyle("SmallCapsStyle");

        // WHEN
        boolean result = BibliographyUtils.isBibliographyHeading(paragraph);

        // THEN
        assertTrue(result);
    }

    @Test
    @DisplayName("Should recognize bibliography heading with inherited caps formatting")
    void isBibliographyHeading_withInheritedCapsFormatting() {
        // GIVEN
        XWPFStyles styles = document.createStyles();

        XWPFStyle parentStyle = createParagraphStyle("ParentCapsStyle");
        parentStyle.getCTStyle()
                .addNewRPr()
                .addNewCaps()
                .setVal(STOnOff1.ON);

        styles.addStyle(parentStyle);

        XWPFStyle childStyle = createParagraphStyle("ChildStyle");
        childStyle.getCTStyle()
                .addNewBasedOn()
                .setVal("ParentCapsStyle");

        styles.addStyle(childStyle);

        XWPFParagraph paragraph = createParagraph(
                "Список джерел інформації"
        );
        paragraph.setStyle("ChildStyle");

        // WHEN
        boolean result = BibliographyUtils.isBibliographyHeading(paragraph);

        // THEN
        assertTrue(result);
    }

    @Test
    @DisplayName("Should not recognize ordinary text as bibliography heading")
    void isBibliographyHeading_withOrdinaryText() {
        // GIVEN
        XWPFParagraph paragraph = createParagraph(
                "СПИСОК ДЖЕРЕЛ ІНФОРМАЦІЇ ТА ЛІТЕРАТУРИ"
        );

        // WHEN
        boolean result = BibliographyUtils.isBibliographyHeading(paragraph);

        // THEN
        assertFalse(result);
    }

    @Test
    @DisplayName("Should not recognize table of contents entry as bibliography heading")
    void isBibliographyHeading_withPageNumber() {
        // GIVEN
        XWPFParagraph paragraph = createParagraph(
                "СПИСОК ДЖЕРЕЛ ІНФОРМАЦІЇ 25"
        );

        // WHEN
        boolean result = BibliographyUtils.isBibliographyHeading(paragraph);

        // THEN
        assertFalse(result);
    }

    @Test
    @DisplayName("Should not recognize empty paragraph as bibliography heading")
    void isBibliographyHeading_withEmptyText() {
        // GIVEN
        XWPFParagraph paragraph = createParagraph("");

        // WHEN
        boolean result = BibliographyUtils.isBibliographyHeading(paragraph);

        // THEN
        assertFalse(result);
    }

    private XWPFParagraph createParagraph(String text) {
        XWPFParagraph paragraph = document.createParagraph();
        paragraph.createRun().setText(text);
        return paragraph;
    }

    private XWPFStyle createParagraphStyle(String styleId) {
        CTStyle ctStyle = CTStyle.Factory.newInstance();
        ctStyle.setStyleId(styleId);

        XWPFStyle style = new XWPFStyle(ctStyle);
        style.setType(STStyleType.PARAGRAPH);

        return style;
    }
}
