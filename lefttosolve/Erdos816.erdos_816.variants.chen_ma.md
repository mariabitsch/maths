# Erdos816.erdos_816.variants.chen_ma: shorter proof (held for review, not submitted)

**Status:** finished and kernel-checked. It is held for Maria's review. It has not been submitted, and no PR is open
on lefttosolve2.

**Statement:** `Erdos816.erdos_816.variants.chen_ma` from formal-conjectures
`FormalConjectures/ErdosProblems/816.lean` (pinned commit `9097e2f9`): for `n ≥ 600`, every graph on `2n+1` vertices
with at least `n² + n` edges that is not `K_{n,n+1}` has two vertices of equal degree joined by a path of length 3
(Chen and Ma 2025).

**Proof file:** [`proofs/Erdos816.erdos_816.variants.chen_ma.lean`](proofs/Erdos816.erdos_816.variants.chen_ma.lean)

## Length

Measured with the checker's `tools/prooflen.py`, which strips comments and whitespace:

| | characters |
|---|---|
| current proof on main (first solve, PR #4527) | 35,559 |
| this proof | **33,544** |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 33,781 |

That is 5.7% shorter. `prooflen.py OLD NEW` prints `shorter 33544 35559`. The margin over the bar is 237 characters.

## Checks run (2026-11-30, Maria's Mac)

- **Checker:** `tools/check.sh` (lint included) returned `accepted`: *"kernel accepted; axioms within propext,
  Classical.choice, Quot.sound"*.
- **Run cost:** 50 s and 6.2 GB peak RSS, against 55 s and 6.4 GB for the proof on main.
- **Collision check:** a title search of lefttosolve2/open-math-agents PRs for this id found only the closed
  first-solve PR #4527. No shorter-proof PR was open.

## Faithfulness

- The file still ends in `theorem OMA.solution : type_of% @Erdos816.erdos_816.variants.chen_ma`, and `check.sh`
  appends its root-namespace statement guard, which compiled.
- No upstream definition is changed or shadowed. No `sorry`, `axiom` or `native_decide`.

## What changed from the proof on main

`repeated_max_degree_case` and `near_max_pair_case` both started with the same 60-line analysis of two vertices of
equal degree `d ≥ n + 1` with no path of length 3 between them (split the rest of the graph into common neighbours,
left-only, right-only and neither, bound each part, rule out the adjacent case, and conclude `d = n + 1` with the
one-sided parts empty). That analysis is now one lemma, `pair_core`, which both cases call. Its only extra hypothesis
is a bound on the degree sum over the "neither" part, with slack 1. That bound is what the near-maximum case needs, and
the repeated-maximum case meets it. The rest of each case is unchanged. A small simplification in
`degree_le_of_mem_leftOnly` merges two `calc` steps.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
