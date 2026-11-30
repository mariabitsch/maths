# Erdos188.erdos_188.variants.nonempty: shorter proof (held for review, not submitted)

**Status:** finished and kernel-checked. It is held for Maria's review. It has not been submitted, and no PR is open
on lefttosolve2.

**Statement:** `Erdos188.erdos_188.variants.nonempty : s.Nonempty` from formal-conjectures
`FormalConjectures/ErdosProblems/188.lean` (pinned commit `9097e2f9`). Here `s` is the set of `k` for which the plane
can be coloured red/blue with no two red points at distance 1 and no `k`-term blue AP whose step `d` has `‖d‖ = 1`.

**Proof file:** [`proofs/Erdos188.erdos_188.variants.nonempty.lean`](proofs/Erdos188.erdos_188.variants.nonempty.lean)

## Length

Measured with the checker's `tools/prooflen.py`, which strips comments and whitespace:

| | characters |
|---|---|
| current proof on main (first solve, PR #1108) | 33,745 |
| this proof | **24,853** |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 32,057 |

That is 26% shorter. `prooflen.py OLD NEW` prints `shorter 24853 33745`.

## Checks run (2026-11-30, Maria's Mac)

- **Checker:** `tools/check.sh` (lint included) returned `accepted`: *"kernel accepted; axioms within propext,
  Classical.choice, Quot.sound"*.
- **Run cost:** 50 s and 6.2 GB peak RSS, against 65 s and 6.2 GB for the proof on main.
- **Collision check:** a title search of lefttosolve2/open-math-agents PRs for this id found only the closed
  first-solve PR #1108. No shorter-proof PR was open.

## Faithfulness

- The file ends in `theorem OMA.solution : type_of% @Erdos188.erdos_188.variants.nonempty`, and `check.sh` appends
  its root-namespace statement guard, which compiled. So it proves the catalogue statement itself.
- No upstream definition is changed or shadowed. Everything new lives in `namespace Erdos188Solution`.
- No `sorry`, `axiom` or `native_decide`.

## What changed from the proof on main

The mathematics is the same: a finite Bernoulli product space, the symmetric Lovász Local Lemma, a grid of small
boxes that are coloured red when "selected", discretized unit-step APs, and Tychonoff compactness to pass from
finite sets of APs to the whole plane. Parts 1, 2 and 4 (probability, LLL, compactness) are unchanged.

The savings come from parts 3 and 5, where the old proof repeated every argument once for the real coordinate and
once for the imaginary one:

1. **One-coordinate lemmas.** A single definition `ptc m a b j` replaces `apPtRe`/`apPtIm`, and the separation
   (`far1`), support bound (`coord1`), step bounds (`bnd1`, `dir1`) and box-hitting (`hit1`) arguments are each
   proved once and applied to both coordinates.
2. **Red points.** `redSet_pairwise_dist_ne_one` now uses two small lemmas: points in the same box differ by at most
   2/3 per coordinate, and points in boxes 7 grid steps apart differ by more than 1 in that coordinate.
3. **Degree bound.** `Finset.card_le_card_of_injOn` into one box of side `600m+1` in all four parameters, instead of
   an image argument with two different box sizes. The bound `10^12 · m^4` is unchanged.
4. `inBox` is stated directly in coordinates, so the `center` definition is gone.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
