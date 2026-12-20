import type { Metadata, Viewport } from 'next'
import './globals.css'
import { asset } from '@/lib/asset'
import { ThemeProvider } from '@/components/theme-provider'

const themeInitScript = `(function() {
  try {
    var key = "thesis-checker-theme";
    var raw = localStorage.getItem(key);
    var stored = "system";
    if (raw === "system" || raw === "light" || raw === "dark") {
      stored = raw;
    }
    var theme = stored;
    if (theme === "system") {
      theme = window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
    }
    var html = document.documentElement;
    html.style.colorScheme = theme;
    if (theme === "dark") {
      html.classList.add("dark");
    } else {
      html.classList.remove("dark");
    }
  } catch (e) {}
})();`

export const metadata: Metadata = {
  title: 'Thesis Checker',
  description: 'Перевірка форматування дипломної роботи: шрифт, інтервали, вирівнювання та інше',
  generator: 'v0.app',
  icons: {
    icon: [
      {
        url: asset('/icon-light-32x32.png'),
        media: '(prefers-color-scheme: light)',
      },
      {
        url: asset('/icon-dark-32x32.png'),
        media: '(prefers-color-scheme: dark)',
      },
      {
        url: asset('/icon.svg'),
        type: 'image/svg+xml',
      },
    ],
    apple: asset('/web_icon.png'),
  },
}

export const viewport: Viewport = {
  colorScheme: 'light dark',
  themeColor: [
    { media: '(prefers-color-scheme: light)', color: 'white' },
    { media: '(prefers-color-scheme: dark)', color: 'black' },
  ],
}

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode
}>) {
  return (
    <html lang="uk" className="bg-background" suppressHydrationWarning>
      <head>
        <script id="theme-init" data-next-head dangerouslySetInnerHTML={{ __html: themeInitScript }} />
      </head>
      <body className="antialiased">
        <ThemeProvider>{children}</ThemeProvider>
      </body>
    </html>
  )
}
