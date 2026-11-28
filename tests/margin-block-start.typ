// typst compile --root . tests/margin-block-start.typ /tmp/margin-block-start.pdf
// badge-style "margin": the statement starts at the same height beside the
// side label whatever it opens with. A block bringing its own spacing (a
// taskize #tasks call, a list, an exercise title) used to replace the
// paragraph spacing the label is set with, and climbed about 0.7em above it.
#import "/lib.typ": exo, exo-setup
#import "@preview/taskize:0.2.12": tasks

#set page(width: 16cm, height: auto, margin: 1cm)
#set text(size: 10pt)
#let marker(id, role) = metadata((margin-test: id, role: role))

#let bodies = (
  text: [#marker("text", "body")Une phrase.],
  tasks: tasks(columns: 2)[
    + #marker("tasks", "body")Premier
    + Deuxième
  ],
  list: [- #marker("list", "body")Un point],
  spaced: block(above: 0.2em)[#marker("spaced", "body")Bloc serré],
  equation: [$ #marker("equation", "body") x^2 $],
)
#for (id, body) in bodies {
  exo-setup(badge-style: "margin", exercise-label: [#marker(id, "head")Exercice])
  exo(exercise: body)
}
#exo-setup(exercise-label: [#marker("title", "head")Exercice])
#exo(title: [#marker("title", "body")Titre], exercise: [Texte.])

#context {
  let markers = query(metadata).filter(it => type(it.value) == dictionary and "margin-test" in it.value)
  let offset(id) = {
    let head = markers.find(it => it.value.margin-test == id and it.value.role == "head")
    let body = markers.find(it => it.value.margin-test == id and it.value.role == "body")
    body.location().position().y - head.location().position().y
  }
  // a marker sits at the top of its line box: plain text is the reference
  let reference = offset("text")
  for id in ("tasks", "list", "spaced", "title") {
    assert(calc.abs(offset(id) - reference) < 0.5pt,
      message: id + " starts " + repr(offset(id) - reference) + " off the label")
  }
}
