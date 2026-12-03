"use client"

"use client"

import Link from "next/link"
import { usePathname } from "next/navigation"
import { Home, Lightbulb, Bookmark } from "lucide-react"
import { cn } from "@/lib/utils"

const tabs = [
  { href: "/", label: "Головна", icon: Home },
  { href: "/tips", label: "Підказки", icon: Lightbulb },
  { href: "/saved-tips", label: "Збережені підказки", icon: Bookmark },
]

export function TabNav() {
  const pathname = usePathname()

  return (
    <nav className="flex justify-center gap-1 border-b border-border px-4" aria-label="Розділи">
      {tabs.map(({ href, label, icon: Icon }) => {
        const isActive = pathname === href
        return (
          <Link
            key={href}
            href={href}
            aria-current={isActive ? "page" : undefined}
            className={cn(
              "relative flex items-center gap-2 px-4 py-3 text-sm font-medium transition-colors",
              isActive ? "text-primary" : "text-muted-foreground hover:text-foreground",
            )}
          >
            <Icon className="size-4" aria-hidden="true" />
            {label}
            {isActive && <span className="absolute inset-x-3 -bottom-px h-0.5 rounded-full bg-primary" />}
          </Link>
        )
      })}
    </nav>
  )
}
