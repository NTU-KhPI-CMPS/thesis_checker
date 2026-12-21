"use client"

import { Moon, Monitor, Sun } from "lucide-react"
import { Button } from "@/components/ui/button"
import { cn } from "@/lib/utils"
import { useTheme, type ThemeMode } from "@/components/theme-provider"
import { useLanguage } from "@/components/language-provider"

const MODE_ICONS: Record<ThemeMode, React.ElementType> = {
  system: Monitor,
  light: Sun,
  dark: Moon,
}

const MODE_ICON_CLASSES: Record<ThemeMode, string> = {
  system: "text-theme-system drop-shadow-neon",
  light: "text-theme-light drop-shadow-neon",
  dark: "text-theme-dark drop-shadow-neon",
}

const NEXT_MODE_KEYS: Record<ThemeMode, string> = {
  system: "nextSystem",
  light: "nextLight",
  dark: "nextDark",
}

export function ThemeToggle() {
  const { mode, toggleMode } = useTheme()
  const { t } = useLanguage()
  const Icon = MODE_ICONS[mode]
  const label = t.theme[mode as keyof typeof t.theme]
  const nextLabel = t.theme[NEXT_MODE_KEYS[mode] as keyof typeof t.theme]

  return (
    <Button
      variant="outline"
      size="sm"
      className="rounded-full"
      onClick={toggleMode}
      aria-label={t.theme.ariaLabel.replace("{label}", label).replace("{next}", nextLabel)}
    >
      <Icon className={cn("size-4", MODE_ICON_CLASSES[mode])} aria-hidden="true" />
      <span className="text-button-sm">{label}</span>
    </Button>
  )
}
