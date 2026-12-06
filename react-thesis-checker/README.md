# React Thesis Checker

React/Next.js web site for the Thesis Checker project.

## What this module does

- Provides the web interface for Thesis Checker
- Renders the home page with project description, screenshots and developers
- Uses Next.js App Router, TypeScript, Tailwind CSS and shadcn/ui

## Project structure

- `app/` - Next.js App Router pages and layouts
- `components/` - React components
- `components/ui/` - shadcn/ui components
- `lib/` - utility functions
- `public/` - static assets (icons, screenshots)

## Requirements

- Node.js 20+
- pnpm

## Install

From `react-thesis-checker/` run:

```bash
pnpm install
```

## Run (development)

```bash
pnpm dev
```

Dev server runs at http://localhost:3000.

## Build

```bash
pnpm build
```

## Run tests

No tests configured yet.

## Publication (GitHub Pages)

The site is published at https://ntu-khpi-cmps.github.io/thesis_checker/ (subpath `/thesis_checker`).

- Static build is published automatically on pushes to branch `main` with changes in `react-thesis-checker/**` or in file `.github/workflows/deploy-landing.yml` (workflow `Deploy landing page`). For pull-requests only the build runs, without deployment.
- Deployment can also be triggered manually via GitHub Actions (workflow_dispatch).
- In the repository, under Settings → Pages, the site source must be set to **GitHub Actions**.

Building static version locally:

```bash
cd react-thesis-checker
BASE_PATH=/thesis_checker pnpm build
```

Static files will appear in the `out/` folder. You can check locally via a static server with a subpath, e.g.:

```bash
npx serve out -l 3000
# open http://localhost:3000/thesis_checker/
```

Local development without prefix:

```bash
pnpm dev
# http://localhost:3000
```

