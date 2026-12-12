// Visual CV template for humans & recruiters
// Usage: typst compile --root . typst/visual.typ src/_assets/pdf/Kamil_Tollinger_CV_CS.pdf --input lang=cs

#let data = yaml("../src/_data/cv.yaml")
#let lang = sys.inputs.at("lang", default: "cs")
#let focus = sys.inputs.at("focus", default: "all")

#let t(obj) = if type(obj) == dictionary { obj.at(lang) } else { obj }

#let accent = rgb("#1e3a5f")
#let ink = rgb("#1f2937")
#let muted = rgb("#6b7280")
#let line-col = rgb("#d1d5db")
#let chip-bg = rgb("#f1f5f9")

#set document(
  title: data.person.name + " – CV (" + upper(lang) + ")",
  author: data.person.name,
)

#set page(
  paper: "a4",
  margin: (top: 12mm, bottom: 13mm, left: 15mm, right: 15mm),
  footer: context {
    set text(size: 7.5pt, fill: muted)
    grid(
      columns: (1fr, auto),
      [#data.person.name · #t(data.person.role)],
      [#counter(page).display("1 / 1", both: true)],
    )
  },
)

#set text(
  font: ("Inter", "Helvetica Neue", "Liberation Sans", "Arial"),
  size: 8.5pt,
  fill: ink,
  lang: lang,
)

#set par(leading: 0.52em, justify: false)
#set list(indent: 4pt, body-indent: 5pt, spacing: 2.5pt, marker: text(fill: accent, [•]))

#let section-heading(title) = {
  v(6pt)
  block(breakable: false, sticky: true)[
    #text(size: 9.8pt, weight: "bold", fill: accent, tracking: 0.4pt)[#upper(title)]
    #v(-5pt)
    #line(length: 100%, stroke: 0.8pt + accent)
  ]
  v(3pt)
}

// --- HEADER ---
#grid(
  columns: (1fr, auto),
  gutter: 14pt,
  align: (left + horizon, right + horizon),
  [
    #text(size: 20pt, weight: "bold", fill: accent)[#data.person.name]
    #v(-4pt)
    #text(size: 10.5pt, weight: "medium", fill: muted)[#t(data.person.role)]
    #v(4pt)
    #set text(size: 8.5pt, fill: ink)
    #t(data.person.location) #h(6pt) · #h(6pt)
    #link("tel:" + data.person.phone.replace(" ", ""))[#data.person.phone] #h(6pt) · #h(6pt)
    #link("mailto:" + data.person.email)[#data.person.email] \
    #v(2pt)
    #link(data.person.web.url)[#text(fill: accent)[#data.person.web.label]] #h(6pt) · #h(6pt)
    #link(data.person.linkedin.url)[#text(fill: accent)[#data.person.linkedin.label]] #h(6pt) · #h(6pt)
    #link(data.person.github.url)[#text(fill: accent)[#data.person.github.label]]
  ],
  box(
    width: 24mm,
    height: 24mm,
    radius: 50%,
    clip: true,
    stroke: 1.2pt + line-col,
    image(data.person.photo, width: 100%, height: 100%, fit: "cover"),
  ),
)

// --- PROFILE ---
#section-heading(t(data.labels.profile))
#t(data.profile.summary)
#v(3pt)
#for item in data.profile.highlights [
  - #t(item)
]

// --- EXPERIENCE ---
#section-heading(t(data.labels.experience))
#grid(
  columns: (24mm, 1fr),
  row-gutter: 4pt,
  column-gutter: 8pt,
  ..data.experience.map(exp => (
    text(weight: "bold", fill: accent, size: 8.5pt)[#exp.period],
    [
      #text(weight: "bold")[#t(exp.role)] #text(fill: muted)[— #t(exp.company)]
    ],
  )).flatten()
)

// --- PROJECTS ---
#section-heading(t(data.labels.projects))
#for proj in data.projects {
  if focus == "all" or focus in proj.tags {
    block(breakable: proj.bullets.len() > 5, below: 5.5pt)[
      #grid(
        columns: (1fr, auto),
        align: (left + bottom, right + bottom),
        [
          #text(size: 9.2pt, weight: "bold", fill: ink)[#t(proj.name)]
          #h(4pt)
          #text(size: 8.2pt, fill: muted)[· #t(proj.client)]
        ],
        box(fill: chip-bg, inset: (x: 5pt, y: 1.5pt), radius: 3pt)[
          #text(size: 7.8pt, weight: "semibold", fill: accent)[#proj.period]
        ],
      )
      #v(1.5pt)
      #text(size: 8.4pt)[#t(proj.summary)]
      #if proj.bullets.len() > 0 {
        v(1.5pt)
        for b in proj.bullets [
          - #t(b)
        ]
      }
    ]
  }
}

// --- SKILLS ---
#section-heading(t(data.labels.skills))
#grid(
  columns: (1fr, 1fr),
  column-gutter: 14pt,
  row-gutter: 4.5pt,
  ..data.skills.map(group => block(breakable: false)[
    #text(weight: "bold", size: 8.3pt, fill: accent)[#t(group.category): ]
    #text(size: 8pt)[#group.items.map(i => t(i)).join(" · ")]
  ])
)

// --- EDUCATION ---
#section-heading(t(data.labels.education))
#for edu in data.education [
  #grid(
    columns: (24mm, 1fr),
    column-gutter: 8pt,
    text(weight: "bold", fill: accent, size: 8.5pt)[#edu.period],
    [*#t(edu.school)* — #t(edu.detail)],
  )
]

// --- TRAININGS ---
#section-heading(t(data.labels.trainings))
#grid(
  columns: (1fr, 1fr),
  column-gutter: 14pt,
  row-gutter: 3.5pt,
  ..data.trainings.map(tr => [
    #set text(size: 8.3pt)
    #if tr.at("highlight", default: false) [
      *#t(tr.name)* #text(fill: muted, style: "italic")[— #t(tr.meta)]
    ] else [
      #t(tr.name) #text(fill: muted)[(#t(tr.meta))]
    ]
  ])
)
