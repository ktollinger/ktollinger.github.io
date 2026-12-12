// Modern two-column visual CV template with tinted right sidebar
// Usage: typst compile --root . --font-path typst/fonts typst/visual.typ src/_assets/pdf/Kamil_Tollinger_CV_CS.pdf --input lang=cs

#let data = yaml("../src/_data/cv.yaml")
#let lang = sys.inputs.at("lang", default: "cs")
#let focus = sys.inputs.at("focus", default: "all")

#let t(obj) = if type(obj) == dictionary { obj.at(lang) } else { obj }

// Palette harmonized with ktollinger.github.io (hue 198)
#let accent = rgb("#1b5e7a")
#let accent-soft = rgb("#e6f0f4")
#let ink = rgb("#1e293b")
#let heading-ink = rgb("#0f172a")
#let muted = rgb("#64748b")
#let sidebar-bg = rgb("#f3f6f8")
#let sidebar-border = rgb("#dce4ea")
#let divider = rgb("#e2e8f0")

#let contact-label = if lang == "cs" { "Kontakt" } else { "Contact" }

#set document(
  title: data.person.name + " – CV (" + upper(lang) + ")",
  author: data.person.name,
)

#set page(
  paper: "a4",
  margin: (top: 13mm, bottom: 13mm, left: 14mm, right: 8mm),
  background: {
    // Full-height tinted right sidebar (66mm wide)
    place(top + right)[
      #box(
        width: 66mm,
        height: 100%,
        fill: sidebar-bg,
        stroke: (left: 0.6pt + sidebar-border),
      )
    ]
    // Subtle full-width top accent bar
    place(top + left)[
      #rect(width: 100%, height: 3.5pt, fill: accent)
    ]
  },
  footer: context {
    set text(size: 7.2pt, fill: muted)
    grid(
      columns: (122mm, 13mm, 53mm),
      align(left)[#data.person.name · #t(data.person.role)],
      [],
      align(right)[#counter(page).display("1 / 1", both: true)],
    )
  },
)

#set text(
  font: "Inter",
  size: 8.4pt,
  fill: ink,
  lang: lang,
)

#set par(leading: 0.62em, justify: false)

#let main-heading(title) = {
  v(10pt)
  block(breakable: false, sticky: true)[
    #text(size: 9.2pt, weight: "bold", fill: accent, tracking: 0.8pt)[#upper(title)]
    #v(-4pt)
    #stack(
      dir: ltr,
      rect(width: 18mm, height: 1.4pt, fill: accent),
      rect(width: 100% - 18mm, height: 0.5pt, fill: divider),
    )
  ]
  v(4pt)
}

#let side-heading(title) = {
  v(9pt)
  block(breakable: false, sticky: true)[
    #text(size: 8.2pt, weight: "bold", fill: accent, tracking: 0.7pt)[#upper(title)]
    #v(-4.5pt)
    #line(length: 100%, stroke: 0.6pt + sidebar-border)
  ]
  v(3pt)
}

#let icon(svg-path) = box(
  baseline: 18%,
  width: 8.5pt,
  height: 8.5pt,
  image(
    bytes(
      "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='#1b5e7a' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'>"
        + svg-path
        + "</svg>"
    ),
    format: "svg",
    width: 8.5pt,
    height: 8.5pt,
  ),
)

#let ic-pin = icon("<path d='M20 10c0 6-8 12-8 12s-8-6-8-12a8 8 0 0 1 16 0Z'/><circle cx='12' cy='10' r='3'/>")
#let ic-phone = icon("<path d='M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.127.96.361 1.903.7 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0 1 22 16.92z'/>")
#let ic-mail = icon("<rect width='20' height='16' x='2' y='4' rx='2'/><path d='m22 7-8.97 5.7a1.94 1.94 0 0 1-2.06 0L2 7'/>")
#let ic-globe = icon("<circle cx='12' cy='12' r='10'/><path d='M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20'/><path d='M2 12h20'/>")
#let ic-linkedin = icon("<path d='M16 8a6 6 0 0 1 6 6v7h-4v-7a2 2 0 0 0-2-2 2 2 0 0 0-2 2v7h-4v-7a6 6 0 0 1 6-6z'/><rect width='4' height='12' x='2' y='9'/><circle cx='4' cy='4' r='2'/>")
#let ic-github = icon("<path d='M15 22v-4a4.8 4.8 0 0 0-1-3.5c3 0 6-2 6-5.5.08-1.25-.27-2.48-1-3.5.28-1.15.28-2.35 0-3.5 0 0-1 0-3 1.5-2.64-.5-5.36-.5-8 0C6 2 5 2 5 2c-.3 1.15-.3 2.35 0 3.5A5.403 5.403 0 0 0 4 9c0 3.5 3 5.5 6 5.5-.39.49-.68 1.05-.85 1.65-.17.6-.22 1.23-.15 1.85v4'/><path d='M9 18c-4.51 2-5-2-7-2'/>")

// --- MAIN COLUMN CONTENT ---
#let main-col = [
  #set list(
    indent: 2pt,
    body-indent: 5pt,
    spacing: 3.6pt,
    marker: text(fill: accent, size: 4.5pt, baseline: -1.1pt)[●],
  )

  // Header
  #text(size: 21pt, weight: "bold", fill: heading-ink, tracking: -0.4pt)[#data.person.name]
  #v(-3pt)
  #text(size: 9.8pt, weight: "semibold", fill: accent)[#t(data.person.role)]

  // Profile
  #main-heading(t(data.labels.profile))
  #t(data.profile.summary)
  #v(4pt)
  #for item in data.profile.highlights [
    - #t(item)
  ]

  // Experience
  #main-heading(t(data.labels.experience))
  #grid(
    columns: (19mm, 1fr),
    row-gutter: 5pt,
    column-gutter: 6pt,
    ..data.experience.map(exp => (
      text(size: 8pt, weight: "semibold", fill: accent)[#exp.period],
      [
        #text(weight: "semibold", fill: heading-ink)[#t(exp.role)] \
        #text(size: 7.9pt, fill: muted)[#t(exp.company)]
      ],
    )).flatten()
  )

  // Selected Projects
  #main-heading(t(data.labels.projects))
  #for proj in data.projects {
    if focus == "all" or focus in proj.tags {
      block(breakable: proj.bullets.len() > 4, above: 8pt, below: 9pt)[
        #grid(
          columns: (1fr, auto),
          column-gutter: 6pt,
          align: (left + horizon, right + horizon),
          [
            #text(size: 9.2pt, weight: "bold", fill: heading-ink)[#t(proj.name)]
            #h(3pt)
            #text(size: 8pt, fill: muted)[· #t(proj.client)]
          ],
          box(fill: accent-soft, inset: (x: 5.5pt, y: 2pt), radius: 3pt)[
            #text(size: 7.4pt, weight: "semibold", fill: accent)[#proj.period]
          ],
        )
        #v(3pt)
        #text(size: 8.3pt)[#t(proj.summary)]
        #if proj.bullets.len() > 0 {
          v(3.5pt)
          for b in proj.bullets [
            - #t(b)
          ]
        }
      ]
    }
  }
]

// --- RIGHT SIDEBAR CONTENT ---
#let side-col = [
  #set text(size: 7.8pt)
  #set par(leading: 0.56em)
  #set list(
    indent: 1pt,
    body-indent: 4pt,
    spacing: 2.8pt,
    marker: text(fill: accent, size: 6pt, baseline: -0.5pt)[▪],
  )

  // Portrait
  #align(center)[
    #box(
      width: 28mm,
      height: 28mm,
      radius: 50%,
      clip: true,
      stroke: 2pt + white,
      image(data.person.photo, width: 100%, height: 100%, fit: "cover"),
    )
  ]
  #v(2pt)

  // Contact
  #side-heading(contact-label)
  #grid(
    columns: (11pt, 1fr),
    row-gutter: 4.5pt,
    column-gutter: 3pt,
    align: (center + horizon, left + horizon),
    ic-pin, [#t(data.person.location)],
    ic-phone, [#link("tel:" + data.person.phone.replace(" ", ""))[#data.person.phone]],
    ic-mail, [#link("mailto:" + data.person.email)[#data.person.email]],
    ic-globe, [#link(data.person.web.url)[#text(fill: accent)[#data.person.web.label]]],
    ic-linkedin, [#link(data.person.linkedin.url)[#text(fill: accent)[#data.person.linkedin.label]]],
    ic-github, [#link(data.person.github.url)[#text(fill: accent)[#data.person.github.label]]],
  )

  // Skills
  #side-heading(t(data.labels.skills))
  #for group in data.skills {
    block(breakable: false, below: 6.5pt)[
      #text(size: 7.8pt, weight: "bold", fill: heading-ink)[#t(group.category)]
      #v(2pt)
      #for item in group.items [
        - #t(item)
      ]
    ]
  }

  // Education
  #side-heading(t(data.labels.education))
  #for edu in data.education {
    block(breakable: false, below: 5pt)[
      #text(size: 7.5pt, weight: "semibold", fill: accent)[#edu.period] \
      #text(weight: "semibold", fill: heading-ink)[#t(edu.school)] \
      #text(fill: muted)[#t(edu.detail)]
    ]
  }

  // Trainings
  #side-heading(t(data.labels.trainings))
  #for tr in data.trainings {
    block(breakable: false, below: 5.5pt)[
      #if tr.at("highlight", default: false) [
        #text(weight: "semibold", fill: heading-ink)[#t(tr.name)] \
        #text(size: 7.3pt, fill: accent, style: "italic")[#t(tr.meta)]
      ] else [
        #text(fill: ink)[#t(tr.name)] \
        #text(size: 7.3pt, fill: muted)[#t(tr.meta)]
      ]
    ]
  }
]

// Render two-column page grid (14 + 122 + 13 + 53 + 8 = 210mm)
#grid(
  columns: (122mm, 53mm),
  column-gutter: 13mm,
  main-col,
  side-col,
)
