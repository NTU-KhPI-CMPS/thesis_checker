"use client"

import { Check } from "lucide-react"
import { useCallback, useEffect, useState } from "react"
import { cn } from "@/lib/utils"
import { uk, type Dictionary } from "@/lib/i18n/uk"
import { en } from "@/lib/i18n/en"
import { FlagUkraine, FlagUnitedKingdom } from "@/components/flags"
import { useLanguage, type Lang } from "@/components/language-provider"

const NARROW_WIDTH = 360

const TARGET_DICTIONARIES: Record<Lang, Dictionary> = { uk, en }

function useNarrow(): boolean {
  const [narrow, setNarrow] = useState(false)

  useEffect(() => {
    const media = window.matchMedia(`(max-width:${NARROW_WIDTH}px)`)
    setNarrow(media.matches)
    const handler = () => setNarrow(media.matches)
    media.addEventListener("change", handler)
    return () => {
      media.removeEventListener("change", handler)
    }
  }, [])

  return narrow
}

export function LanguageSwitcher() {
  const { lang, setLang, t } = useLanguage()
  const narrow = useNarrow()
  const [announcement, setAnnouncement] = useState("")

  const handleSelect = useCallback(
    (next: Lang) => {
      setLang(next)
      const dict = TARGET_DICTIONARIES[next]
      const nameKey: "ukName" | "enName" = next === "uk" ? "ukName" : "enName"
      const insertedName = dict.language[nameKey]
      setAnnouncement(dict.language.changed.replace("{name}", insertedName))
    },
    [],
  )

  return (
    <div className="flex items-center gap-2">
      <div
        role="group"
        aria-label={t.language.label}
        className="inline-flex items-center gap-1 rounded-full border border-border bg-card p-1"
      >
        {(["uk", "en"] as const).map((code) => {
          const selected = code === lang
          const name = code === "uk" ? t.language.ukName : t.language.enName
          const abbr = code === "uk" ? t.language.ukAbbr : t.language.enAbbr
          const Flag = code === "uk" ? FlagUkraine : FlagUnitedKingdom

          return (
            <button
              key={code}
              type="button"
              aria-pressed={selected}
              aria-label={name}
              onClick={() => handleSelect(code)}
              className={cn(
                "flex items-center gap-1.5 min-h-11 min-w-11 rounded-full border-transparent px-2.5 py-1 text-sm font-medium outline-none transition-colors duration-200 motion-reduce:transition-none",
                selected
                  ? "bg-secondary text-foreground font-semibold"
                  : "text-foreground hover:bg-muted/50",
                "focus-visible:ring-2 focus-visible:ring-foreground",
              )}
            >
              <Flag className="shrink-0" />
              <span lang={code}>{narrow ? abbr : name}</span>
              {narrow && <span lang={code} className="sr-only">{name}</span>}
              {selected && <Check className="size-3 shrink-0" aria-hidden="true" />}
            </button>
          )
        })}
      </div>
      <span aria-live="polite" className="sr-only">{announcement}</span>
    </div>
  )
}
