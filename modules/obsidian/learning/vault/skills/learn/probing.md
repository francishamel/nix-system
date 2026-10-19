# Probing

Probing finds the **edge**: the boundary between what the learner can do and what they cannot yet. It is a binary search on two axes. Ask one question per probe; wait for the answer.

## Levels

Each concept has a ladder of levels, lowest first:

1. **recall**: state it.
2. **explain**: say why it works, in their own words.
3. **apply**: use it on a new case.
4. **analyse**: find where it breaks, or compare it with a neighbour.
5. **create**: design something with it, or teach it.

## Across the map

Take the longest prerequisite chain from a root to the goal's target. Pick the middle concept and probe it at **explain**.

- Pass: mark it `solid` and its untested prerequisites `assumed`. Search the half toward the target.
- Fail: mark it `gap`. Search the half toward the roots.

Stop when you reach a concept that failed whose prerequisites all passed or are assumed. That is a frontier concept. Repeat for other chains only if the learner has time; one frontier per session is enough.

An `assumed` concept is cheap to verify later. When a later answer contradicts it, probe it directly.

## Within a concept

Start at **explain**. Pass: go one level up. Fail: go one level down. The highest level passed is the concept's level. Stop after a pass followed by a fail on the next level.

- `solid`: passed **apply** or above.
- `shaky`: passed **explain**, failed **apply**.
- `gap`: failed **explain**.

## Writing the probe

Aim one level above the highest level passed: hard enough to fail, close enough to reach. Ground it in a concrete case. Ask it so the answer has to be produced, not picked: no multiple choice, no yes/no. When an answer is partly right, ask one follow-up on the wrong part before giving a verdict.
