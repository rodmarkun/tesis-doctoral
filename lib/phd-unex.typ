/*
  Some code fragments and functions have been imported from the ThesIST template:
  https://typst.app/universe/package/thesist/
*/

#import "@preview/linguify:0.4.2": *
#import "@preview/thesist:1.0.2": set-figure-numbering
#import "@preview/suboutline:0.3.0": suboutline
#import "@preview/hydra:0.6.2": hydra

// Keywords of the document, to be used in the abstract
#let _keywords = state("keywords", "Palabras más importantes o descriptivas, separadas por comas")
// Flag for showing subfigures with the correct numbering, depending if it is a chapter or an appendix
#let after-refs = state("after-refs", none)


/*
 Function for showing an outline at the start of each chapter
*/
#let minitoc(depth) = [
  // Forces the heading of the outline to not appear in the main table of contents
  #set heading(outlined: false, level: 2)
  #set block(sticky: false, breakable: true)

  // Adjustments for the title of the outline
  #show heading: it => {
    text(size: 14.4pt, it.body)
    v(10pt, weak: true)
    line(length: 100%, stroke: .4pt) // The line after the title of the outline
    v(10pt, weak: true)
  }

  // Changes to the spacing around each entry
  #show outline.entry: it => pad(x: 24pt, it)
  #show outline.entry: set text(size: 10.95pt, weight: "regular")
  #show outline.entry.where(level: 2): strong // Sections are shown in bold text

  #show outline: it => {
    it
    v(10pt, weak: true)
    line(length: 100%, stroke: .4pt) // Adds another line at the end of the outline
    v(12pt)
  }

  #suboutline(title: linguify("contents"), depth: depth, indent: auto, target: heading.where(outlined: true))
]


/*
 Function to set the document according to the official template for Bachelor or Master's Thesis at the School of Technology of Cáceres (UEx)
*/
#let phd-unex(
  // Language of the document
  lang: "es",
  font: "New Computer Modern",
  // Flag that indicates if each chapter should include an outline
  show-minitoc: true,
  // Depth of the outline of each chapter
  minitoc-depth: 2,
  // Author of the thesis
  author: "Estudiante", 
  // Studies of the author for the thesis
  program: "Nombre del Programa de Doctorado (ID)",
  // Title of the thesis
  title: "Título trabajo fin de estudios", 
  // Keywords of the thesis
  keywords: "Palabras más importantes o descriptivas, separadas por comas",
  // Year of presentation of the thesis
  year: datetime.today().year(),
  // Tutor of the thesis
  director: "Director",
  // Flag to indicate if the tutor is female and change the title in the cover
  is-director-female: false,
  // Co-tutor of the thesis, if any
  codirector: "",
  // Flag to indicate if the cotutor is female and change the title in the cover
  is-codirector-female: false,
  body
) = {
  // The meta-data of the document is updated with the provided information
  set document(
    author: author, 
    title: title, 
    description: "Tesis doctoral Universidad de Extremadura",
    keywords: keywords
  )

  context{
    // The keywords are updated to be used later in the abstract
    _keywords.update(keywords)
    // The flag is updated to indicate the appendices have not been reached yet
    after-refs.update(false)
  }

  // Layout of the document
  set page(
    paper: "a4",
    margin: (
      // base margin + header height + header separation
      top: 2.5cm + 12.0pt + 19.8738pt,
      bottom: 2.5cm + 30pt, // base margin + footer height
      inside: 3.5cm,
      outside: 2.5cm
    ),
    header-ascent: 19.8738pt, // The header separation is set
    footer-descent: 30pt - 1em // The footer is separated, removing the size of the font from its total height
  )

  // The language of the document is set
  let lang-data = toml("resources/lang.toml")
  set-database(lang-data)

  set text(
    lang: lang,
    font: font,
    size: 12pt,
    hyphenate: false
  )

  // Automatic labels for referencing each level of heading
  show heading.where(level: 1): set heading(supplement: [Chapter]) if lang == "en"
  show heading.where(level: 1): set heading(supplement: [Capítulo]) if lang == "es"
  show heading.where(level: 3): set heading(supplement: [Subsection]) if lang == "en"
  show heading.where(level: 3): set heading(supplement: [Subsección]) if lang == "es"
  // Subsubsections are not numbered 
  show heading.where(level: 4): set heading(numbering: none, outlined: false)

  show pagebreak.where(to: "odd"): set page(header: none, footer: none)

  // %%%%%%%%%%%%%%% HEADINGS %%%%%%%%%%%%%%%
  // Each heading has a different style depending on its level
  show heading.where(level: 1): set block(above: auto, below: auto)
  show heading.where(
    level: 1, // Headings of level 1 define the chapters
  ): it => {
    // For every new chapter, a page break is added
    pagebreak(to: "odd", weak: true)
    v(50pt)
    set par(first-line-indent: 0em)

    if it.numbering != none {
      block(
        sticky: false,
        [
          // If the numbering is set, the chapter number is displayed with the title
          #text(size: 24.88pt, it.supplement + " " + counter(heading).display().replace(".",""))
          #v(20pt)
          #text(size: 24.88pt, it.body)
        ]
      )
      v(40pt)
      // A table of contents is shown for the chapter
      if show-minitoc {
        minitoc(minitoc-depth)
      }

    } else {
      // If not, only the title is displayed
      text(size: 24.88pt, it)
      v(40pt)
    }
  }

  // Make figure and equation numbering reset on every chapter
  show heading.where(level: 1): it => {
    it
    counter(figure.where(kind: image)).update(0)
    counter(figure.where(kind: table)).update(0)
    counter(figure.where(kind: raw)).update(0)
    counter(figure.where(kind: "algorithm")).update(0)
    counter(math.equation).update(0)
    counter(footnote).update(0)
  }

  // The vertical space of each section heading is determined by the x-height of the font: https://en.wikipedia.org/wiki/X-height

  // Headings of level 2 define the sections
  show heading.where(level: 2): set text(size: 17.28pt)
  show heading.where(level: 2): it => context{
    let ex = measure([x]).height
    set block(
      above: 3.5 * ex, 
      below: 2.3 * ex
    )
    it
  }

  // Headings of level 3 define the subsections
  show heading.where(level: 3): set text(size: 14.4pt)
  show heading.where(level: 3): it => context{
    let ex = measure([x]).height
    set block(
      above: 3.25 * ex, 
      below: 1.5 * ex
    )
    it
  }

  // Headings of level 4 define the subsubsections
  show heading.where(level: 4): it => context{
    let ex = measure([x]).height
    set block(
      above: 3.25 * ex, 
      below: 1.5 * ex
    )
    it
  }

  // Figure separation from the text
  show figure.where(kind: image): set block(below: 20pt)
  show figure.where(kind: table): set block(above: 20pt)
  show table: set par(justify: false) // Remove text justification inside tables
  show figure: set place(clearance: 20pt)
  // For numbering each figure and table depending on the chapter
  show: set-figure-numbering.with(new-format: "1.1")
  // For showing URLs in blue color
  show link: set text(rgb("0000FF"))


  // %%%%%%%%%%%%%%% COVER %%%%%%%%%%%%%%%
  page(
    align(center, {
      set text(lang: "es")
      image("resources/marcauex.svg", alt: "Universidad de Extremadura")
      text(size: 17.28pt,smallcaps[Tesis Doctoral])
      show std.title: set text(size: 20.74pt, weight: "bold")
      show std.title: set block(spacing: 1.5cm)
      std.title()
      text(size: 17.28pt,smallcaps(author))
      v(1.5cm, weak: true)
      text(size: 17.28pt,smallcaps("Programa de Doctorado en " + program))
      v(1fr)
      if codirector.trim() != "" {
        if is-director-female and is-codirector-female {
          [Con la conformidad de las directoras #linebreak()]
        } else {
          [Con la conformidad de los directores #linebreak()]
        }
      } else {
        if is-director-female {
          [Con la conformidad de la directora #linebreak()]
        } else {
          [Con la conformidad del director #linebreak()]
        }
      }
      strong(
        director + if codirector.trim() != "" {" y " + codirector}
      )
      v(1cm, weak: true)
      text(
        size: 12pt, 
        "Esta tesis cuenta con la autorización de" 
        + if is-director-female{" la directora"} else{"l director"}
        + if codirector.trim() != "" {
          " y codirector" + if is-codirector-female{"a"}
        } 
        + " de la misma y de la Comisión Académica del programa. Dichas autorizaciones constan en el Servicio de la Escuela Internacional de Doctorado de la Universidad de Extremadura."
      )
      v(1cm, weak: true)
      strong[#year]
      v(1fr)
    })
  )

  pagebreak(to: "odd")

  // %%%%%%%%%%%%%%% BACK COVER %%%%%%%%%%%%%%%
  page(
    align(center, {
      set text(lang: "es")
      image("resources/marcauex.svg", alt: "Universidad de Extremadura")
      text(size: 17.28pt,smallcaps[Tesis Doctoral])
      v(1.5cm, weak: true)
      text(size: 20.74pt, weight: "bold", title)
      v(1.5cm, weak: true)
      text(size: 17.28pt,smallcaps(author))
      v(1.5cm, weak: true)
      text(size: 17.28pt,smallcaps("Programa de Doctorado en " + program))
      v(1fr)
      text(size: 17.28pt,strong[#year])
      v(1fr)
    })
  )

  pagebreak(to: "odd")

  // The paragraphs are justified and separated with 1.5 interline
  set par(
    justify: true,
    leading: 0.975em,
    spacing: 0.975em + 8pt
  )

  // Show the outline entries for the figures and tables, not showing the source if specified
  // https://forum.typst.app/t/figure-outline-customization-number-caption-in-typst-0-13/2686/12
  show outline.entry: it => context {
    if it.element.has("kind") {
      show link: l => pad(left: 1.5em, l)
      let loc = it.element.location()
      let entry-number = it.prefix().children.at(2) + "."

      set block(above: 2em) if counter(figure.where(kind: it.element.kind)).at(loc).first() == 1

      // Links of the table of contents are shown with black color
      show link: set text(rgb("000000"))

      link(loc,
        it.indented(
          entry-number,
          it.inner()
        )
      )
    } else {
      it
    }
  }

  // State for certain captions that show a short description inside the outline
  let in-outline = state("in-outline", none)
  in-outline.update(false)
  show outline: it => {
    in-outline.update(true)
    it
    in-outline.update(false)
  }

  // Initialization of the code highlighting
  import "@preview/codly:1.3.0": codly-init, codly
  import "@preview/codly-languages:0.1.8": *

  show: codly-init.with()
  codly(zebra-fill: none, fill: luma(240), languages: codly-languages)

  // Rule for showing $ in each line for shell commands
  show raw.where(lang: "sh"): it => {
    codly(number-format: _ => {align(top,"$")})
    it
    codly(number-format: numbering.with("1"))
  }

  // Rule for positioning table captions on top
  show figure.where(
    kind: table
  ): set figure.caption(position: top)

  // Rest of the document
  body
}


/*
 Function to show the keywords in the abstract
*/
#let show-keywords() = {context _keywords.get()}


/*
 Function to show the outlines of the document
*/
#let table-of-contents(
  tables: true,
  figures: true
) = {
  {
    // Mark with bold font each chapter in the outline
    show outline.entry.where(
      level: 1,
    ): it => {
      v(25pt, weak: true)
      strong(it)
    }

    // Table of contents
    outline(
      title: [#linguify("table_of_contents")],
      indent: auto,
      depth: 3
    )
  }

  if tables {
    // List of tables
    outline(
      title: [#linguify("list_of_tables")],
      target: figure.where(kind: table),
    )
  }

  if figures {
    // List of figures
    outline(
      title: [#linguify("list_of_figures")],
      target: figure.where(kind: image),
    )
  }
}


/*
 Function to show the header in each chapter
*/
#let header() = context{
  let supplement = heading.supplement
  // Checks whether there is a chapter heading in the current page
  let check-first-heading = query(heading.where(level: 1))
              .find(h => h.location().page() == here().page())

  // If there is no chapter heading, then the header is shown
  if check-first-heading == none {
    set text(style: "oblique")
    show text: upper
    if calc.even(here().page()) {
      align(
        left, 
        hydra(1, display: (_, it) => {
          if it.numbering != none {
            // The chapter label is shown for the left mark
            it.supplement + [ ] + numbering(it.numbering, ..counter(heading).at(it.location())) + [ ]
          }
          it.body
        })
      )
    } else {
      align(right, hydra(2, skip-starting: false))
    }
    v(5pt, weak: true)
    line(length: 100%, stroke: 0.4pt)
  }
}


/*
 Function to start the appendices and change the arrangement of chapters accordingly
*/
#let appendices(
  appendices-page: true,
  lang: "es",
  body
) = [
  #if appendices-page {
    // Removes the page and heading numbering
    set page(numbering:none)
    set heading(numbering: none, supplement: none)

    // Cover page for the appendices
    align(center + horizon)[
      #context {
        if text.lang == "en" {
          heading(level: 1)[Appendices]
        } else {
          heading(level: 1)[Anexos]
        }
      }
      #v(90pt)
    ]
  }

  #pagebreak(to: "odd")

  #set heading(numbering: "A.1.")
  #show: set-figure-numbering.with(new-format: "A.1")
  // The flag is updated to indicate the new numbering of subfigures inside appendices
  #context{
    after-refs.update(true)
  }
  // Changes the label of chapters
  #show heading.where(level: 1): set heading(supplement: [Appendix]) if lang == "en"
  #show heading.where(level: 1): set heading(supplement: [Anexo]) if lang == "es"
  // Appendices start from 'A'
  #counter(heading).update(0)

  #body
]