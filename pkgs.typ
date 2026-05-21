#import "lib/epigraph.typ": epigraph
#import "lib/table-multi-page.typ": table-multi-page
#import "@preview/codly:1.3.0": *
#import "@preview/subpar:0.2.2"
#import "@preview/thesist:1.0.2": flex-caption, subfigure-grid

#let subfigure-super(..args) = context {

  let numbering-format = if state("after-refs").get() { "A.1" } else { "1.1" }

  subpar.super(

    numbering: super => numbering(numbering-format, counter(heading).get().first(), super),

    numbering-sub-ref: (super, sub) => numbering(numbering-format+"a", counter(heading).get().first(), super, sub),

    gap: 1.5em,

    propagate-supplement: false,

    ..args

  )

}

#let paper-chapter(..args) = pad(left: -1cm,{
  show grid.cell.where(x: 1): it => {": " + it.body}
  grid(
    columns: 2,
    column-gutter: 0.5em,
    row-gutter: 0.975em + (0.975em * 0.5 + 2pt),
    align: (right, left),
    ..args
  )
})

#let print-paper(path, pages) = {
  set page(
    margin: 0pt,
    header: none, footer: none,
    width: auto, height: auto
  )
  set align(center + horizon)

  for i in range(1, pages + 1) {
    image(path, page: i)
    pagebreak()
  }
}