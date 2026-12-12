# Kamil Tollinger – Web & PDF CV

Zdrojový kód osobního životopisu (web i PDF) dostupného online na adrese:
👉 **[https://ktollinger.github.io/](https://ktollinger.github.io/)**

## Architektura (Single Source of Truth)

Veškerá fakta životopisu (CS i EN) jsou uložena v jediném strukturovaném souboru `src/_data/cv.yaml`. Z tohoto jednoho zdroje se generují oba výstupy:

* **Web:** [Eleventy (11ty)](https://www.11ty.dev/) + Liquid šablony (`src/_includes/cv-content.liquid`) → statický web s Light/Dark módem
* **PDF (Visual & ATS):** [Typst](https://typst.app/) (`typst/visual.typ`, `typst/ats.typ`) → 4 PDF verze (`CS`, `EN`, `CS_ATS`, `EN_ATS`) + možnost cílených exportů podle tagů (`--input focus=crypto`)
* **Deployment:** Nativní [GitHub Pages](https://pages.github.com/) přes oficiální GitHub Actions (`actions/deploy-pages@v4`) – při každém pushi se automaticky přegenerují PDF i web

## Vývoj

### Požadavky
* Node.js 20+
* [Typst](https://typst.app/) (`brew install typst`)

### Instalace závislostí
```bash
pnpm install
```

### Lokální vývojový server (web)
```bash
pnpm start
```

### Generování PDF verzí (Typst)
Vygeneruje všechny 4 PDF varianty do `src/_assets/pdf/`:
```bash
pnpm run generate-pdf
```

### Cílený export PDF podle tagu (např. kryptografie)
```bash
typst compile --root . typst/visual.typ /tmp/CV_Crypto_EN.pdf --input lang=en --input focus=crypto
```

### Sestavení produkční verze webu
```bash
pnpm run build
```
