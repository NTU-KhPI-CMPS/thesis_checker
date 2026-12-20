"use client"

import Link from "next/link"
import { BookOpen, Download, ExternalLink, Laptop, Monitor } from "lucide-react"
import { useLanguage } from "@/components/language-provider"

const WINDOWS_URL =
  "https://github.com/NTU-KhPI-CMPS/thesis_checker/releases/latest/download/thesis_checker.msix"
const MACOS_URL =
  "https://github.com/NTU-KhPI-CMPS/thesis_checker/releases/latest/download/thesis_checker.dmg"
const INSTRUCTION_URL =
  "https://github.com/NTU-KhPI-CMPS/thesis_checker/blob/main/docs/USER_GUIDE.pdf"

const cardBase =
  "flex items-center gap-4 rounded-2xl p-5 transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2"

const primaryCard =
  "bg-primary text-primary-foreground hover:bg-primary/90"

const secondaryCard =
  "border border-border bg-card text-foreground hover:bg-muted/50"

const iconBoxPrimary = "flex size-12 shrink-0 items-center justify-center rounded-xl bg-white/15"
const iconBoxSecondary = "flex size-12 shrink-0 items-center justify-center rounded-xl bg-muted"

export function DownloadsSection() {
  const { t } = useLanguage()

  return (
    <section>
      <div className="mb-4 flex items-center gap-2">
        <span className="flex size-8 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
          <Download className="size-4" aria-hidden="true" />
        </span>
        <h2 className="text-section-title">{t.downloads.title}</h2>
      </div>
      <div className="grid gap-4 md:grid-cols-2">
        <Link
          href={WINDOWS_URL}
          target="_blank"
          rel="noopener noreferrer"
          className={`${cardBase} ${primaryCard}`}
        >
          <span className={iconBoxPrimary}>
            <Monitor className="size-6" aria-hidden="true" />
          </span>
          <div className="flex-1">
            <p className="text-button-title">{t.downloads.windows}</p>
            <p className="text-caption text-white/80">{t.downloads.windowsSub}</p>
          </div>
          <ExternalLink className="size-5 shrink-0" aria-hidden="true" />
        </Link>
        <Link
          href={MACOS_URL}
          target="_blank"
          rel="noopener noreferrer"
          className={`${cardBase} ${primaryCard}`}
        >
          <span className={iconBoxPrimary}>
            <Laptop className="size-6" aria-hidden="true" />
          </span>
          <div className="flex-1">
            <p className="text-button-title">{t.downloads.macos}</p>
            <p className="text-caption text-white/80">{t.downloads.macosSub}</p>
          </div>
          <ExternalLink className="size-5 shrink-0" aria-hidden="true" />
        </Link>
      </div>
      <Link
        href={INSTRUCTION_URL}
        target="_blank"
        rel="noopener noreferrer"
        className={`block ${cardBase} ${secondaryCard}`}
      >
        <span className={iconBoxSecondary}>
          <BookOpen className="size-6 text-foreground" aria-hidden="true" />
        </span>
        <div className="flex-1">
          <p className="text-button-title">{t.downloads.instruction}</p>
          <p className="text-caption text-muted-foreground">{t.downloads.instructionSub}</p>
        </div>
        <ExternalLink className="size-5 shrink-0 text-muted-foreground" aria-hidden="true" />
      </Link>
    </section>
  )
}
