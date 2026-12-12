// ATS-friendly CV template (strictly single-column, no photo, clean text layer)
// Usage: typst compile --root . typst/ats.typ src/_assets/pdf/Kamil_Tollinger_CV_CS_ATS.pdf --input lang=cs

#let data = yaml("../src/_data/cv.yaml")
#let lang = sys.inputs.at("lang", default: "cs")
#let focus = sys.inputs.at("focus", default: "all")

#let t(obj) = if type(obj) == dictionary { obj.at(lang) } else { obj }

#set document(
  title: data.person.name + " – CV ATS (" + upper(lang) + ")",
  author: data.person.name,
)

#set page(
  paper: "a4",
  margin: (top: 15mm, bottom: 15mm, left: 16mm, right: 16mm),
)

#set text(
  font: ("Arial", "Liberation Sans", "Helvetica Neue"),
  size: 9.5pt,
  fill: black,
  lang: lang,
)

#set par(leading: 0.55em, justify: false)
#set list(indent: 6pt, body-indent: 5pt, spacing: 3pt, marker: [-])

#let section-heading(title) = {
  v(9pt)
  block(breakable: false, sticky: true)[
    #text(size: 11pt, weight: "bold")[#upper(title)]
    #v(-5pt)
    #line(length: 100%, stroke: 0.6pt + black)
  ]
  v(3pt)
}

// --- HEADER ---
#text(size: 16pt, weight: "bold")[#data.person.name] \
#text(size: 10.5pt, weight: "semibold")[#t(data.person.role)] \
#v(2pt)
#set text(size: 9pt)
#t(data.person.location) | #data.person.phone | #data.person.email \
Web: #data.person.web.url | LinkedIn: #data.person.linkedin.url | GitHub: #data.person.github.url

// --- PROFILE ---
#section-heading(t(data.labels.profile))
#t(data.profile.summary)
#v(3pt)
#for item in data.profile.highlights [
  - #t(item)
]

// --- EXPERIENCE ---
#section-heading(t(data.labels.experience))
#for exp in data.experience [
  - *#exp.period | #t(exp.role)* – #t(exp.company)
]

// --- PROJECTS ---
#section-heading(t(data.labels.projects))
#for proj in data.projects {
  if focus == "all" or focus in proj.tags {
    block(breakable: proj.bullets.len() > 5, below: 7pt)[
      *#t(proj.name)*, #t(proj.client) (#proj.period) \
      #t(proj.summary)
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
#for group in data.skills [
  *#t(group.category):* #group.items.map(i => t(i)).join("; ") \
  #v(1.5pt)
]

// --- EDUCATION ---
#section-heading(t(data.labels.education))
#for edu in data.education [
  - #edu.period: *#t(edu.school)* – #t(edu.detail)
]

// --- TRAININGS ---
#section-heading(t(data.labels.trainings))
#for tr in data.trainings [
  - #t(tr.name) – #t(tr.meta)
]
