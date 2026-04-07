#let contact(text: "", link: none) = {
  (text: text, link: link)
}

#let subSection(title: "", titleEnd: none, subTitle: none, subTitleEnd: none, content: []) = {
  (title: title, titleEnd: titleEnd, subTitle: subTitle, subTitleEnd: subTitleEnd, content: content)
}

#let section(title: "", content: subSection()) = {
  (title: title, content: content)
}

#let project(
  theme: rgb("#4273B0"),
  name: "",
  email: none,
  title: none,
  contact: ((text: [], link: "")),
  skills: (
    languages: ()
  ),
  main: (
    (title: "", content: [])
  ),
  sidebar: (),
  body) = {

  set text(size: 8.5pt, hyphenate: false)
  set par(leading: 0.42em, justify: true)
  set list(spacing: 0.14em)

  let backgroundTitle(content) = {
    block(above: 0.3em, below: 0.14em,
      align(center, box(fill: theme, text(white, size: 0.95em, weight: "bold", upper(content)), width: 1fr, inset: 0.2em))
    )
  }

  let secondaryTitle(content) = {
    text(weight: "bold", size: 0.92em, upper(content))
  }

  let italicColorTitle(content) = {
    text(weight: "bold", style: "italic", size: 0.88em, theme, content)
  }

  // Ensure we always have an array to safely call helpers like `map`.
  let ensureArray(value) = {
    if type(value) == array {
      value
    } else if value == none {
      ()
    } else {
      (value,)
    }
  }


  let formattedName = block(upper(text(1.72em, weight: "bold", theme, name)))

  let formattedTitle = block(upper(text(1.02em, gray.darken(50%), title)))

  let contactColumn = align(center)[
    #set text(size: 0.93em)
    #contact.map(c => {
      if c.link == none [
        #c.text
      ] else [
        #link(c.link, text(theme, c.text))
      ]
    }).join([ #text(theme, " • ") ])
  ]

  align(center)[
    #formattedName
    #formattedTitle
    #v(0.12em)
    #contactColumn
  ]
  
  v(-0.15em)

  let formattedLanguageSkills = [
    #text(skills.languages.join(" • "))
  ]

  let createLeftRight(left: [], right: none) = {
    if (right == none) { 
      align(start, text(left))
    } else {
      grid(
        columns: (1.45fr, 1fr),
        column-gutter: 0.5em,
        align(start, text(left)),
        align(end, right),
      )
    } 
  }

// let parseContentList(contentList) = {
//    if contentList.format == "bulletJoin" [
//      #text(contentList.content.join(" • "))
//    ] else if contentList.format == "bulletList" [
//      #contentList.content.map(c => list(c)).join()
//    ]
//  }

  let parseSubSections(subSections) = {
    ensureArray(subSections).map(raw => {
      // Allow callers to pass either subSection records or raw content lists/blocks.
      let s = if type(raw) == dictionary { 
        raw 
      } else { 
        (title: "", titleEnd: none, subTitle: none, subTitleEnd: none, content: raw) 
      }
      [
        #createLeftRight(
          left: secondaryTitle(s.title),
          right: if s.titleEnd != none { 
            italicColorTitle(s.titleEnd)
          }
        )
        #if s.subTitle != none or s.subTitleEnd != none [
          #text(
            top-edge: 0.2em,
            createLeftRight(
              left: italicColorTitle(s.subTitle),
              right: s.subTitleEnd
            ),
          )
        ]
        #s.content
        #v(0.2em)
      ]
    }).join()
  }

  let parseSection(section) = {
    ensureArray(section).map(m => {
      [
        #backgroundTitle(m.title)
        #v(0.12em)
        #parseSubSections(m.content)
      ]
    }).join()
  }

  let mainSection = block(inset: (left: 0.2em))[#parseSection(main)]
  let sidebarSection = block(inset: (right: 0.2em))[#parseSection(sidebar)]


  grid(
    columns: (0.95fr, 2.05fr),
    column-gutter: 1.5em,
    sidebarSection,
    mainSection,
  )

  // Main body.
  set par(justify: true)
  show: columns.with(4, gutter: 0.8em)

  // body
}
