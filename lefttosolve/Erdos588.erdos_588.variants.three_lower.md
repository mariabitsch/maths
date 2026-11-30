# Erdos588.erdos_588.variants.three_lower: shorter proof (held for review, not submitted)

**Status:** finished and kernel-checked. It is held for Maria's review. It has not been submitted, and no PR is open
on lefttosolve2.

**Statement:** `Erdos588.erdos_588.variants.three_lower` from formal-conjectures
`FormalConjectures/ErdosProblems/588.lean` (pinned commit `9097e2f9`): for every `ε > 0` and all large `n`,
`(1/6 − ε) n² ≤ f₃(n)`, where `f₃(n)` is the most lines containing exactly three points of an `n`-point set with no
four collinear (the Burr–Grünbaum–Sloane / Füredi–Palásti construction).

**Proof file:** [`proofs/Erdos588.erdos_588.variants.three_lower.lean`](proofs/Erdos588.erdos_588.variants.three_lower.lean)

## Length

Measured with the checker's `tools/prooflen.py`, which strips comments and whitespace:

| | characters |
|---|---|
| current proof on main (first solve, PR #644) | 27,240 |
| this proof | **24,561** |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 25,878 |

That is 9.8% shorter. `prooflen.py OLD NEW` prints `shorter 24561 27240`.

## Checks run (2026-11-30, Maria's Mac)

- **Checker:** `tools/check.sh` (lint included) returned `accepted`: *"kernel accepted; axioms within propext,
  Classical.choice, Quot.sound"*.
- **Run cost:** 58 s and 6.1 GB peak RSS, against 69 s and 6.1 GB for the proof on main.
- **Collision check:** a title search of lefttosolve2/open-math-agents PRs for this id found only the closed
  first-solve PR #644. No shorter-proof PR was open.

## Faithfulness

- The file still ends in `theorem OMA.solution : type_of% @Erdos588.erdos_588.variants.three_lower`, and `check.sh`
  appends its root-namespace statement guard, which compiled.
- No upstream definition is changed or shadowed. No `sorry`, `axiom` or `native_decide` (the one match for those words
  is the template comment at the top of the file).

## What changed from the proof on main

The proof on main also proved the matching upper bound `f₃(n) ≤ n²/6`, which a lower-bound statement does not need. The
upper bound came from a double count of point pairs on 3-point lines, and its only other use was to show the set of line
counts is bounded above, so that `sSup` behaves. The crude bound "at most `n²` lines, one per ordered pair of points"
is enough for that. So:

1. `linesWithPointsFor_three_upper` now proves finiteness and the `n²` bound (lines are images of point pairs)
   instead of the pair double count.
2. `numLinesWithPointsMax_three_upper` and the upper half of `numLinesWithPointsMax_three_bounds` are gone.
3. The construction and the lower-bound count (`card_zeroSum_triples_ge`, `numLinesWithPointsMax_three_lower_nat`)
   are unchanged.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
