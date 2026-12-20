"use client"

import { FileSearch } from "lucide-react"
import { ThemeToggle } from "@/components/theme-toggle"
import { LanguageSwitcher } from "@/components/language-switcher"

export function AppHeader() {
  return (
    <header className="flex items-center justify-between border-b border-border px-6 py-4">
      <div className="flex items-center gap-3">
        <span className="flex size-9 items-center justify-center rounded-xl bg-primary text-primary-foreground">
          <FileSearch className="size-5" aria-hidden="true" />
        </span>
        <span className="text-brand-title tracking-tight">Thesis checker</span>
      </div>
      <div className="flex flex-wrap items-center gap-3">
        <ThemeToggle />
        <LanguageSwitcher />
      </div>
    </header>
  )
}
