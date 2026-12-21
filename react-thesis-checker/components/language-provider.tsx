"use client"

import { createContext, useCallback, useContext, useEffect, useState, type ReactNode } from "react"
import { uk } from "@/lib/i18n/uk"
import { en } from "@/lib/i18n/en"
import type { Dictionary } from "@/lib/i18n/uk"

const STORAGE_KEY = "thesis-checker-lang"

export type Lang = "uk" | "en"

const DICTIONARIES: Record<Lang, Dictionary> = { uk, en }

function readLang(): Lang {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    if (raw === "uk" || raw === "en") {
      return raw
    }
  } catch {}
  return "uk"
}

interface LanguageContextValue {
  lang: Lang
  setLang: (lang: Lang) => void
  t: Dictionary
}

const LanguageContext = createContext<LanguageContextValue | undefined>(undefined)

export function LanguageProvider({ children }: { children: ReactNode }) {
  const [lang, setLangState] = useState<Lang>("uk")
  const [mounted, setMounted] = useState(false)

  useEffect(() => {
    setMounted(true)
    setLangState(readLang())
  }, [])

  const setLang = useCallback(
    (next: Lang) => {
    try {
      localStorage.setItem(STORAGE_KEY, next)
    } catch {}
    setLangState(next)
      if (typeof document !== "undefined") {
        document.documentElement.lang = next
      }
    },
    [],
  )

  const t = DICTIONARIES[lang]

  const value: LanguageContextValue = { lang, setLang, t }

  return (
    <LanguageContext.Provider value={!mounted ? { lang: "uk", setLang, t: uk } : value}>
      {children}
    </LanguageContext.Provider>
  )
}

export function useLanguage(): LanguageContextValue {
  const context = useContext(LanguageContext)
  if (context === undefined) {
    throw new Error("useLanguage must be used within a LanguageProvider")
  }
  return context
}
