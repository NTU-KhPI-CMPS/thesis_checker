"use client"

import { FileSearch, Moon, Sun } from "lucide-react"
import { Button } from "@/components/ui/button"

export function AppHeader({
  theme,
  onToggleTheme,
}: {
  theme: "light" | "dark"
  onToggleTheme: () => void
}) {
  return (
    <header className="flex items-center justify-between border-b border-border px-6 py-4">
      <div className="flex items-center gap-3">
        <span className="flex size-9 items-center justify-center rounded-xl bg-primary text-primary-foreground">
          <FileSearch className="size-5" aria-hidden="true" />
        </span>
        <span className="text-lg font-bold tracking-tight">Thesis checker</span>
      </div>

      <Button
        variant="outline"
        size="sm"
        onClick={onToggleTheme}
        className="gap-2 rounded-full"
      >
        {theme === "light" ? (
          <Sun className="size-4 text-amber-500" aria-hidden="true" />
        ) : (
          <Moon className="size-4 text-indigo-300" aria-hidden="true" />
        )}
        {theme === "light" ? "Світла" : "Темна"}
      </Button>
    </header>
  )
}
