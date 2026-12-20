"use client"

import Image from "next/image"
import { FileText, Info, Users, ImageIcon, UserRound } from "lucide-react"
import { DownloadsSection } from "@/components/downloads-section"
import { asset } from "@/lib/asset"
import { useLanguage } from "@/components/language-provider"

const developers = [
  { name: { uk: "Несміян Світлана", en: "Nesmiian Svitlana" }, role: "" },
  { name: { uk: "Марюхна Дмитро", en: "Mariukhna Dmytro" }, role: "" },
  { name: { uk: "Бородін Марія", en: "Borodin Mariia" }, role: "" },
]

const screenshots = [
  { src: asset("/screenshots/home-screen.png"), captionKey: "screenshotCaption" as const },
]

export function HomeTab() {
  const { lang, t } = useLanguage()

  return (
    <div className="space-y-10">
      <section>
        <div className="mb-3 flex items-center gap-2">
          <span className="flex size-8 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
            <Info className="size-4" aria-hidden="true" />
          </span>
          <h2 className="text-section-title">{t.home.about}</h2>
        </div>
        <p className="text-body text-muted-foreground">{t.home.aboutText}</p>
      </section>

      <DownloadsSection />

      <section>
        <div className="mb-4 flex items-center gap-2">
          <span className="flex size-8 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
            <ImageIcon className="size-4" aria-hidden="true" />
          </span>
          <h2 className="text-section-title">{t.home.screenshots}</h2>
        </div>
        <div className="grid gap-4">
          {screenshots.map(({ src, captionKey }) => {
            const caption = t.home[captionKey]
            return (
              <figure key={src} className="overflow-hidden rounded-xl border border-border bg-card">
                <Image src={src} alt={caption} width={1600} height={1200} className="h-auto w-full" />
                <figcaption className="border-t border-border px-4 py-2 text-caption text-muted-foreground">
                  {caption}
                </figcaption>
              </figure>
            )
          })}
        </div>
      </section>

      <section>
        <div className="mb-3 flex items-center gap-2">
          <span className="flex size-8 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
            <FileText className="size-4" aria-hidden="true" />
          </span>
          <h2 className="text-section-title">{t.home.project}</h2>
        </div>
        <p className="text-body text-muted-foreground">{t.home.projectText}</p>
      </section>

      <section>
        <div className="mb-4 flex items-center gap-2">
          <span className="flex size-8 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
            <Users className="size-4" aria-hidden="true" />
          </span>
          <h2 className="text-section-title">{t.home.developers}</h2>
        </div>
        <div className="grid gap-4 sm:grid-cols-3">
          {developers.map(({ name, role }) => (
            <div key={name[lang]} className="rounded-xl border border-border bg-card p-4">
              <div className="mb-4 flex w-full aspect-4/3 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
                <div className="flex flex-col items-center gap-2 text-center">
                  <UserRound className="size-8" aria-hidden="true" />
                  <span className="text-entity-label">{t.home.developerPhoto}</span>
                </div>
              </div>
              <p className="text-center font-semibold">{name[lang]}</p>
              <p className="text-center text-caption text-muted-foreground">{role}</p>
            </div>
          ))}
        </div>
      </section>
    </div>
  )
}
