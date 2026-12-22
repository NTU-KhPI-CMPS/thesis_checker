"use client"

import Image from "next/image"
import { FileText, Info, Users, ImageIcon } from "lucide-react"
import { DownloadsSection } from "@/components/downloads-section"
import { asset } from "@/lib/asset"
import { useLanguage } from "@/components/language-provider"

const developers = [
  { name: { uk: "Несміян Світлана", en: "Nesmiian Svitlana" }, role: "", src: asset("/developers/nesmiian-svitlana.webp") },
  { name: { uk: "Марюхна Дмитро", en: "Mariukhna Dmytro" }, role: "", src: asset("/developers/mariukhna-dmytro.webp") },
  { name: { uk: "Бородін Марія", en: "Borodin Mariia" }, role: "", src: asset("/developers/borodin-mariia.webp") },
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
          {developers.map(({ name, role, src }) => (
            <div key={name[lang]} className="rounded-xl border border-border bg-card p-4">
              <div className="mb-4 flex w-full aspect-1/1 items-center justify-center rounded-lg bg-secondary">
                <Image
                  src={src}
                  alt={name[lang]}
                  width={400}
                  height={400}
                  className="w-full h-full object-cover object-position-top rounded-lg"
                  priority
                />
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
