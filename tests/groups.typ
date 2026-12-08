// Regression fixture for exo-group. Asserted by tests/check-groups.sh.
#import "../lib.typ": *

#set page(paper: "a5", margin: 1.5cm)
#set text(lang: "fr", size: 9pt)

#exo-setup(exercise-label: "Exercice", group-style: "range", group-outlined: true)

#outline(title: [Sommaire])

= Équations

#exo-group[Premier degré]
#exo(exercise: [CHK-ex-a])
#exo(exercise: [CHK-ex-b])

#exo-group[Problèmes]
#exo(exercise: [CHK-ex-c])
#exo(exercise: [CHK-ex-d])
#exo(exercise: [CHK-ex-e])

= Systèmes

#exo-group[Seul]
#exo(exercise: [CHK-ex-f])

// group-reset: numbering restarts at the group; letter style
#exo-setup(group-style: "letter", group-reset: true, group-outlined: false)
#exo-group[Hors sommaire]
#exo(exercise: [CHK-ex-g])

// letters restart with the numbering
#exo-reset-counter()
#exo-group[Nouvelle série]
#exo(exercise: [CHK-ex-h])
