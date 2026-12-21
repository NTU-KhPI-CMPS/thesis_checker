import type { Metadata, Viewport } from 'next'
import './globals.css'
import { asset } from '@/lib/asset'
import { uk } from '@/lib/i18n/uk'
import { LanguageProvider } from '@/components/language-provider'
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

const langInitScript = `(function() {
  try {
    var key = "thesis-checker-lang";
    var raw = localStorage.getItem(key);
    var lang = "uk";
    if (raw === "uk" || raw === "en") {
      lang = raw;
    }
    document.documentElement.lang = lang;
  } catch (e) {}
})();`

export const metadata: Metadata = {
  title: 'Thesis Checker',
  description: uk.description,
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
        <script id="lang-init" data-next-head dangerouslySetInnerHTML={{ __html: langInitScript }} />
      </head>
      <body className="antialiased">
        <LanguageProvider>
          <ThemeProvider>{children}</ThemeProvider>
        </LanguageProvider>
      </body>
    </html>
  )
}
