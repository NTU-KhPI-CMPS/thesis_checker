"use client"

import { createContext, useContext, useEffect, useState, type ReactNode } from "react"

const STORAGE_KEY = "thesis-checker-theme"

export type ThemeMode = "system" | "light" | "dark"

export type ResolvedTheme = "light" | "dark"

const MODE_ORDER: ThemeMode[] = ["system", "light", "dark"]

interface ThemeContextValue {
  mode: ThemeMode
  resolvedTheme: ResolvedTheme
  setMode: (mode: ThemeMode) => void
  toggleMode: () => void
}

const ThemeContext = createContext<ThemeContextValue | undefined>(undefined)

function readMode(): ThemeMode {
  try {
    const value = localStorage.getItem(STORAGE_KEY)
    if (value === "system" || value === "light" || value === "dark") {
      return value
    }
  } catch {
    // localStorage недоступний або заборонений
  }
  return "system"
}

function resolveTheme(mode: ThemeMode): ResolvedTheme {
  if (mode === "light") return "light"
  if (mode === "dark") return "dark"
  return typeof window !== "undefined" && window.matchMedia("(prefers-color-scheme: dark)").matches
    ? "dark"
    : "light"
}

function applyTheme(theme: ResolvedTheme): void {
  if (typeof document === "undefined") return
  const html = document.documentElement
  if (theme === "dark") {
    html.classList.add("dark")
  } else {
    html.classList.remove("dark")
  }
  html.style.colorScheme = theme
}

export function ThemeProvider({ children }: { children: ReactNode }) {
  const [mode, setModeState] = useState<ThemeMode>("system")
  const [resolvedTheme, setResolvedTheme] = useState<ResolvedTheme>("light")

  useEffect(() => {
    const stored = readMode()
    setModeState(stored)
    const theme = resolveTheme(stored)
    setResolvedTheme(theme)
    applyTheme(theme)
  }, [])

  useEffect(() => {
    const theme = resolveTheme(mode)
    setResolvedTheme(theme)
    applyTheme(theme)
  }, [mode])

  useEffect(() => {
    if (mode !== "system") return
    const media = window.matchMedia("(prefers-color-scheme: dark)")
    const handler = () => {
      const theme = resolveTheme("system")
      setResolvedTheme(theme)
      applyTheme(theme)
    }
    media.addEventListener("change", handler)
    return () => {
      media.removeEventListener("change", handler)
    }
  }, [mode])

  const setMode = (nextMode: ThemeMode): void => {
    try {
      localStorage.setItem(STORAGE_KEY, nextMode)
    } catch {
      // localStorage недоступний або заборонений
    }
    setModeState(nextMode)
  }

  const toggleMode = (): void => {
    const index = MODE_ORDER.indexOf(mode)
    setMode(MODE_ORDER[(index + 1) % MODE_ORDER.length])
  }

  return (
    <ThemeContext.Provider value={{ mode, resolvedTheme, setMode, toggleMode }}>
      {children}
    </ThemeContext.Provider>
  )
}

export function useTheme(): ThemeContextValue {
  const context = useContext(ThemeContext)
  if (context === undefined) {
    throw new Error("useTheme must be used within a ThemeProvider")
  }
  return context
}
