import Image from "next/image"
import { FileText, Info, Users, ImageIcon, UserRound } from "lucide-react"
import { DownloadsSection } from "@/components/downloads-section"
import { asset } from "@/lib/asset"

const developers = [
  { name: "Несміян Світлана", role: "" },
  { name: "Марюхна Дмитро", role: "" },
  { name: "Бородін Марія", role: "" },
]

const screenshots = [
  { src: asset("/screenshots/home-screen.png"), caption: "Головний екран - завантаження документа" },
]

export function HomeTab() {
  return (
    <div className="space-y-10">
      <section>
        <div className="mb-3 flex items-center gap-2">
          <span className="flex size-8 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
            <Info className="size-4" aria-hidden="true" />
          </span>
          <h2 className="text-lg font-bold">Опис</h2>
        </div>
        <p className="leading-relaxed text-muted-foreground">
          Thesis Checker - це застосунок для автоматичної перевірки форматування дипломних та
          курсових робіт. Він аналізує .docx документ і знаходить невідповідності вимогам оформлення,
          заощаджуючи час на ручну вичитку.
        </p>
      </section>

      <DownloadsSection />

      <section>
        <div className="mb-4 flex items-center gap-2">
          <span className="flex size-8 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
            <ImageIcon className="size-4" aria-hidden="true" />
          </span>
          <h2 className="text-lg font-bold">Вставки з додатку</h2>
        </div>
        <div className="grid gap-4">
          {screenshots.map(({ src, caption }) => (
            <figure key={src} className="overflow-hidden rounded-xl border border-border bg-card">
              <Image src={src} alt={caption} width={1600} height={1200} className="h-auto w-full" />
              <figcaption className="border-t border-border px-4 py-2 text-sm text-muted-foreground">
                {caption}
              </figcaption>
            </figure>
          ))}
        </div>
      </section>

      <section>
        <div className="mb-3 flex items-center gap-2">
          <span className="flex size-8 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
            <FileText className="size-4" aria-hidden="true" />
          </span>
          <h2 className="text-lg font-bold">Що собою являє проєкт</h2>
        </div>
        <p className="leading-relaxed text-muted-foreground">
          Проєкт перевіряє документ за кількома чекерами: шрифт (назва і розмір), міжрядкові
          інтервали та відступи, вирівнювання абзаців і заголовків, а також інші правила оформлення.
          За результатами аналізу користувач отримує звіт про помилки та підказки, як їх виправити.
        </p>
      </section>

      <section>
        <div className="mb-4 flex items-center gap-2">
          <span className="flex size-8 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
            <Users className="size-4" aria-hidden="true" />
          </span>
          <h2 className="text-lg font-bold">Розробники</h2>
        </div>
        <div className="grid gap-4 sm:grid-cols-3">
          {developers.map(({ name, role }) => (
            <div key={name} className="rounded-xl border border-border bg-card p-4">
              <div className="mb-4 flex aspect-[4/3] items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
                <div className="flex flex-col items-center gap-2 text-center">
                  <UserRound className="size-8" aria-hidden="true" />
                  <span className="text-xs font-medium">Фото розробника</span>
                </div>
              </div>
              <p className="text-center font-semibold">{name}</p>
              <p className="text-center text-sm text-muted-foreground">{role}</p>
            </div>
          ))}
        </div>
      </section>
    </div>
  )
}
