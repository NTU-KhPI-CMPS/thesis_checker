import { uk, type Dictionary } from "@/lib/i18n/uk"

export const en = {
  description: "Formatting check for diploma and course papers: fonts, spacing, alignment and more",
  header: {
    title: "Thesis checker",
  },
  nav: {
    sections: "Sections",
    home: "Home",
  },
  home: {
    about: "About",
    aboutText:
      "Thesis Checker is an application for automatically checking the formatting of diploma and course papers. It analyzes .docx documents and identifies non-compliance with formatting requirements, saving time on manual proofreading.",
    screenshots: "Application screenshots",
    project: "About the project",
    projectText:
      "The project checks documents using several checkers: font (name and size), line spacing and indents, paragraph and heading alignment, and other formatting rules. Based on the analysis results, the user receives an error report and tips on how to fix them.",
    developers: "Developers",
    developerPhoto: "Developer photo",
    screenshotCaption: "Home screen - document upload",
  },
  downloads: {
    title: "Downloads",
    windows: "Download for Windows",
    windowsSub: "Installer (.msix)",
    macos: "Download for macOS",
    macosSub: "Disk image (.dmg)",
    instruction: "Download user guide",
    instructionSub: "Short user guide (.pdf, Ukrainian)",
  },
  theme: {
    system: "System",
    light: "Light",
    dark: "Dark",
    nextSystem: "Light",
    nextLight: "Dark",
    nextDark: "System",
    ariaLabel: "Theme: {label}. Press to switch to {next}",
  },
  language: {
    label: "Interface language",
    ukName: "Українська",
    enName: "English",
    ukAbbr: "UA",
    enAbbr: "EN",
    changed: "Language changed to {name}",
  },
} satisfies Dictionary
