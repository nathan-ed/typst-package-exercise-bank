#import "../lib.typ": exo, exo-define, exam-score-table

#exo(id: "a", points: 5, exercise: [A])
#exo-define(id: "b", points: 5, exercise: [B])
#exo(id: "free", points: 0, exercise: [Practice])
#exo-define(id: "half", points: 0.5, exercise: [Bonus])
#exam-score-table("a", "b")
#exam-score-table("half", "free", "a")
#exo-define(id: "decimal", points: decimal("0.1"), exercise: [C])
#exam-score-table("decimal", "half")
#context {
  let tables = query(table)
  assert.eq(tables.len(), 3)
  let row(t) = {
    let n = t.columns.len()
    let cells = t.children.slice(n + 1, 2 * n)
    cells.slice(0, -1).map(c => c.body.text) + (cells.last().body.body.text,)
  }
  assert.eq(row(tables.last()), ("0.1", "0.5", "0.6"))
  assert.eq(row(tables.first()), ("5", "5", "10"))
  assert.eq(row(tables.at(1)), ("0.5", "0", "5", "5.5"))
}
