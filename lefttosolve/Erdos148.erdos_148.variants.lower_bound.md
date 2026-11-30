# Erdos148.erdos_148.variants.lower_bound: shorter proof (held for review, not submitted)

**Status:** finished and kernel-checked. It is held for Maria's review. It has not been submitted, and no PR is open
on lefttosolve2.

**Statement:** `Erdos148.erdos_148.variants.lower_bound` from formal-conjectures
`FormalConjectures/ErdosProblems/148.lean` (pinned commit `9097e2f9`): Konyagin's 2014 lower bound
`F(k) ≥ exp(exp((log 2 · log 3 / 3 + o(1)) · k / log k))` for `F(k)`, the number of `k`-element sets of positive
integers whose reciprocals sum to 1.

**Proof file:** [`proofs/Erdos148.erdos_148.variants.lower_bound.lean`](proofs/Erdos148.erdos_148.variants.lower_bound.lean)

## Length

Measured with the checker's `tools/prooflen.py`, which strips comments and whitespace:

| | characters |
|---|---|
| current proof on main (first solve, PR #7016) | 35,984 |
| this proof | **34,009** |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 34,185 |

That is 5.5% shorter. `prooflen.py OLD NEW` prints `shorter 34009 35984`. The margin over the bar is 176 characters.

## Checks run (2026-11-30, Maria's Mac)

- **Checker:** `tools/check.sh` (lint included) returned `accepted`: *"kernel accepted; axioms within propext,
  Classical.choice, Quot.sound"*.
- **Run cost:** 38 s and 6.2 GB peak RSS, against 62 s and 6.2 GB for the proof on main.
- **Collision check:** a title search of lefttosolve2/open-math-agents PRs for this id found only the closed
  first-solve PR #7016. No shorter-proof PR was open.

## Faithfulness

- The file still ends in `theorem OMA.solution : type_of% @Erdos148.erdos_148.variants.lower_bound`, and `check.sh`
  appends its root-namespace statement guard, which compiled.
- No upstream definition is changed or shadowed. No `sorry`, `axiom` or `native_decide`.

## What changed from the proof on main

The construction and the counting argument are unchanged. The savings are local:

1. `step_identity` factors the three denominators by `rw` and finishes with one `field_simp; ring` instead of a
   chain of `field_simp`/`ring_nf` passes with nine side conditions.
2. A new `stem_nodup` lemma holds the three non-membership facts that `stem_card` and `one_sub_sum_stem` both proved.
3. A new `slots_le` lemma replaces three copies of the floor bound `slots n · ell n ≤ budget n`.
4. A new `top_aux` lemma is shared by `top_big_bound` and `top_small_bound`.
5. Smaller cuts: `tendsto_const_div_atTop_nhds_zero_nat` and `Nat.le_self_pow` from Mathlib, a shorter floor bound in
   `solutions_finite`, and term-mode `ell_pos`/`ell_eq`.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
