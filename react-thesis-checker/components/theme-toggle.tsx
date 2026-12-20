"use client"

import { Moon, Monitor, Sun } from "lucide-react"
import { Button } from "@/components/ui/button"
import { cn } from "@/lib/utils"
import { useTheme, type ThemeMode } from "@/components/theme-provider"

const MODE_ICONS: Record<ThemeMode, React.ElementType> = {
  system: Monitor,
  light: Sun,
  dark: Moon,
}

const MODE_LABELS: Record<ThemeMode, string> = {
  system: "Системна",
  light: "Світла",
  dark: "Темна",
}

const NEXT_MODE_LABELS: Record<ThemeMode, string> = {
  system: "Світлу",
  light: "Темну",
  dark: "Системну",
}

const MODE_ICON_CLASSES: Record<ThemeMode, string> = {
  system: "text-theme-system drop-shadow-neon",
  light: "text-theme-light drop-shadow-neon",
  dark: "text-theme-dark drop-shadow-neon",
}

export function ThemeToggle() {
  const { mode, toggleMode } = useTheme()
  const Icon = MODE_ICONS[mode]
  const label = MODE_LABELS[mode]

  return (
    <Button
      variant="outline"
      size="sm"
      className="rounded-full"
      onClick={toggleMode}
      aria-label={`Тема: ${label}. Натисніть, щоб перемкнути на ${NEXT_MODE_LABELS[mode]}`}
    >
      <Icon className={cn("size-4", MODE_ICON_CLASSES[mode])} aria-hidden="true" />
      <span className="text-button-sm">{label}</span>
    </Button>
  )
}
