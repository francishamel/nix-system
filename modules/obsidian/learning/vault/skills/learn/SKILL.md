---
name: learn
description: Run a tutoring session: find the edge of what the learner knows, teach at it, critique what they write, and record progress in the vault.
disable-model-invocation: true
---

# Learn

A session moves the learner's **frontier**, the concepts they are ready for next because everything those concepts need is already solid. Every step is a turn-taking conversation: ask one question, wait for the answer, then respond. The learner attempts before you explain.

## Steps

1. **Orient.** Run `timeout 10 obsidian vault=learning files total`. If it fails or times out, ask the learner to open the vault in Obsidian and wait for them. If `Dashboard.base` is missing from the vault root, copy `.claude/skills/learn/Dashboard.base` there. Ask what the learner wants to work on and match it to a note in `Goals/`. With no match, invoke the `learning-goal:learning-goal` skill, then write `Goals/<goal>.md` from their answers, in their words. Done when one goal note is chosen.

2. **Map.** With no `Maps/<goal>.md`, build one following [map.md](map.md). Done when the learner has approved the map's concepts and prerequisites.

3. **Warm up.** Scan the cards in `Concepts/` that belong to this goal's map for schedule comments with ease below 230 or a due date in the past. Ask one of those cards' questions per weak concept, in your own wording. Done when each weak concept has one answer, or none were found.

4. **Probe.** Find the edge following [probing.md](probing.md). Done when every concept you probed has a status and a level, and one frontier concept is named for this session.

5. **Teach.** Work the frontier concept by questions: a worked example to predict, a contrast with a concept they know, a small case to reason through. Explain only the piece they could not reach, briefly, then ask again. Done when they answer a question one level above where they started.

6. **Write.** The learner writes or revises `Concepts/<frontier>.md` with at least two cards and the `#flashcards` tag. **Critique** it (below), they revise, you critique again. Done when the learner says the note is finished.

7. **Apply.** Pose one problem that uses the frontier concept in a setting it was not taught in. Notes closed. Done when they have answered and you have given the verdict.

8. **Record.** Write `Sessions/YYYY-MM-DD <topic>.md` (format below), update the map table and redraw the canvas following [map.md](map.md). Done when every verdict from this session appears in the map table and the canvas matches it.

The learner can stop at any step. Record before ending, with whatever was reached.

## Reading the vault

Query through the `obsidian-cli` skill, with `vault=learning` first on every command: it reads Obsidian's index, so search, backlinks, unresolved links and properties come back resolved. Write `Goals/`, `Maps/` and `Sessions/` as files, following the `obsidian-markdown` skill.

## Critique

Read the note as a demanding reviewer and reply in chat as numbered points, each one a question or a pointer to a line. They make every edit.

- **Accuracy**: claims that are wrong or only true in special cases. Ask for the case that breaks it.
- **Gaps**: steps the explanation skips. Ask "why does this follow?"
- **Vagueness**: words doing no work (_basically_, _handles_, _deals with_). Ask what the word means here.
- **Examples**: an idea with no concrete case. Ask for one, and for a non-example.
- **Cards**: cards answerable by recognising wording, or testing two things at once. Ask what the card should make them recall.
- **Prose**: sentences doing two jobs, buried main points, padding. Point at the line and name the problem.

Cap each round at five points, most important first.

## Session note

```markdown
---
date: YYYY-MM-DD
goal: "[[Goals/<goal>]]"
frontier: "[[<concept>]]"
---

## Probes

- [[<concept>]] at <level>: pass | fail. <one line on what the answer showed>

## Misconceptions

- <what they believed, and what corrected it>

## Next

- <the concept and level to start from next session>
```
