import { Download, Package, BookOpen } from "lucide-react"

const RELEASES_URL = "https://github.com/<ВСТАВИТИ>/releases"

export function DownloadsSection() {
  return (
    <section>
      <div className="mb-4 flex items-center gap-2">
        <span className="flex size-8 items-center justify-center rounded-lg bg-secondary text-secondary-foreground">
          <Download className="size-4" aria-hidden="true" />
        </span>
        <h2 className="text-lg font-bold">Завантаження</h2>
      </div>
      <div className="grid gap-4 md:grid-cols-2">
        <a
          href="#"
          onClick={(e) => e.preventDefault()}
          className="flex items-center gap-4 rounded-2xl bg-primary p-5 text-primary-foreground transition-colors hover:bg-primary/90 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2"
        >
          <span className="flex size-12 shrink-0 items-center justify-center rounded-xl bg-white/15">
            <Package className="size-6" aria-hidden="true" />
          </span>
          <div className="flex-1">
            <p className="font-bold">Завантажити додаток</p>
          </div>
          <Download className="size-5 shrink-0" aria-hidden="true" />
        </a>
        <a
          href="#"
          onClick={(e) => e.preventDefault()}
          className="flex items-center gap-4 rounded-2xl border border-border bg-card p-5 text-foreground transition-colors hover:bg-muted/50 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2"
        >
          <span className="flex size-12 shrink-0 items-center justify-center rounded-xl bg-muted">
            <BookOpen className="size-6 text-foreground" aria-hidden="true" />
          </span>
          <div className="flex-1">
            <p className="font-bold">Завантажити інструкцію</p>
            <p className="text-sm text-muted-foreground">Короткий посібник користувача</p>
          </div>
          <Download className="size-5 shrink-0 text-muted-foreground" aria-hidden="true" />
        </a>
      </div>
    </section>
  )
}
