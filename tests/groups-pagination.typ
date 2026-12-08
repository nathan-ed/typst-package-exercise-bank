// Compile on both the minimum Typst version and the latest one, e.g.:
// typst compile --root . --input filler=145 tests/groups-pagination.typ output.pdf
#import "../lib.typ": exo, exo-group, exo-setup

#let filler = int(sys.inputs.at("filler", default: "145"))
#let badge = sys.inputs.at("badge", default: "box")
#let style = sys.inputs.at("style", default: "rule")
#let long = sys.inputs.at("long", default: "false") == "true"
#let w = int(sys.inputs.at("width", default: "240"))
#set page(width: w * 1pt, height: 220pt, margin: 20pt)
#set text(size: 10pt)
#exo-setup(group-outlined: true, group-style: style, badge-style: badge)
#outline(title: [Contents])
#pagebreak()
#block(height: filler * 1pt)[Filler]
#exo-group[#metadata(none) <group-title> Group title]
#exo(exercise: [
  #metadata(none) <exercise-start> Exercise start.
  #if long {
    for i in range(27) [#parbreak() Line #i]
    [#parbreak() #metadata(none) <exercise-end> Exercise end.]
  }
])

#context {
  // The group title also appears in the outline; use the occurrence in the body.
  let title = query(<group-title>).last().location().page()
  let start = locate(<exercise-start>).page()
  let bookmark = query(heading.where(supplement: [Exercise group])).first().location().page()
  assert.eq(title, start, message: "The exercise starts on a different page from the group title")
  assert.eq(bookmark, title, message: "The outline heading points to the wrong page")
  if long {
    assert(locate(<exercise-end>).page() > start, message: "The exercise should remain breakable")
  }
}
