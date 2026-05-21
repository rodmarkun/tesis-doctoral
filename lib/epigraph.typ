// MIT License

// Copyright (c) 2024 IANYEYZ

// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:

// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.

// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

#let stroke-pattern = (
  top: 0pt,
  right: 0pt,
  left: 0pt,
  bottom: 0.5pt
)
#let epigraph-position = (
  align: alignment.top + alignment.right,
  dx: 0pt,
  dy: 15pt
)

#let epigraph-box(w, doc) = {[
  #box(width: w)[
    #doc
  ]
]}
#let epigraph-quote-box(doc) = {[
  #box(stroke: stroke-pattern)[
    #doc
    #v(10pt)
  ]
]}

#let epigraph(source: "", source-style: emph, width: 40%, position: epigraph-position, doc) = {
  show quote.where(block: true): it => [
    #place(position.align)[
      #move(dx: position.dx, dy: position.dy)[
        #epigraph-box(width)[
          #epigraph-quote-box[#align(left, it.body)]
          #v(-15pt)
          #align(alignment.right)[#source-style(it.attribution)] \
        ]
      ]
    ]
  ]
  quote(block: true, attribution: source)[#doc]
}