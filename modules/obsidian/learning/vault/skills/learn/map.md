# Knowledge map

A knowledge map is a prerequisite graph: the concepts between where the learner is and the goal's target, and which concepts each one needs. `Maps/<goal>.md` holds the data. `Maps/<goal>.canvas` draws it for Obsidian, and is always regenerated from the data.

## Building

Work back from the target: what must someone understand to understand it? Repeat for each answer until you reach concepts the learner says they already know. Aim for 8 to 20 concepts, each small enough to explain in one note. Show the list with its prerequisites and ask the learner to cut, add, or rename. Name concepts the way the field names them.

## Data

```markdown
---
goal: "[[Goals/<goal>]]"
target: "[[<concept>]]"
updated: YYYY-MM-DD
---

| Concept       | Requires      | Status   | Level   | Last probed                  |
| ------------- | ------------- | -------- | ------- | ---------------------------- |
| [[Ownership]] |               | solid    | apply   | [[Sessions/2026-10-18 rust]] |
| [[Borrowing]] | [[Ownership]] | shaky    | explain | [[Sessions/2026-10-18 rust]] |
| [[Lifetimes]] | [[Borrowing]] | untested |         |                              |
```

Status is one of `untested`, `assumed`, `gap`, `shaky`, `solid` (see [probing.md](probing.md)). A concept is on the **frontier** when it is not `solid` and every concept it requires is `solid` or `assumed`.

## Canvas

Write `Maps/<goal>.canvas` with the `json-canvas` skill. The rules below are what this map adds to the format.

- **Nodes**: one text node per concept, text `[[Concept]]` then a line `<status> · <level>`. ID is the concept name in kebab case.
- **Edges**: one per prerequisite, from the prerequisite's right side to the dependent's left side, arrow at the dependent.
- **Layout**: a concept's column is its depth, the longest chain of prerequisites beneath it. `x = depth × 360`. Within a column, `y = row × 120`. Nodes 260 × 80. The target sits alone in the last column.
- **Color** by status: `gap` "1" (red), `shaky` "3" (yellow), `solid` "4" (green), `assumed` "5" (cyan), `untested` no color. A frontier concept gets "6" (purple) whatever its status, and `frontier` appended to its text.
