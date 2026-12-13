# Pravidla pro repozitář `~/repos/webcv`

## Single Source of Truth (`src/_data/cv.yaml`)
- Veškerá fakta životopisu (CS i EN) žijí **výhradně** v `src/_data/cv.yaml`.
- Nikdy nepřidávej text životopisu napevno do Liquid šablon (`src/index.liquid`, `src/en/index.liquid`, `src/_includes/cv-content.liquid`) ani do Typst šablon (`typst/*.typ`).

## Generování výstupů
- **PDF (Visual & ATS):** Spouštěj `pnpm run generate-pdf` (volá `typst compile --root . --font-path typst/fonts`). Nepoužívej Headless Chrome.
- **Web:** Spouštěj `pnpm run build` / `pnpm start` (Eleventy čte `src/_data/cv.yaml` přes `js-yaml`).
- **Fonty:** Používej výhradně přibalené fonty v `typst/fonts/` (`Inter`) přes `--font-path typst/fonts`, aby lokální a CI buildy byly 100% shodné.
- **CI/CD:** GitHub Actions (`.github/workflows/eleventy.yml`) automaticky generuje PDF i web při každém pushi do `main`.
