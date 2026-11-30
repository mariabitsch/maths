# DirichletDivisorProblem.divisor_error_dirichlet: shorter proof

**Statement:** `DirichletDivisorProblem.divisor_error_dirichlet` (formal-conjectures `Wikipedia/DirichletDivisorProblem.lean:70`, pinned `9097e2f9`): Dirichlet's bound `Δ(x) = O(√x)`, where `Δ(x) = D(x) - x log x - (2γ - 1) x` and `D(x) = ∑_{n ≤ x} d(n)`.

**Length** (`prooflen.py`): 2,643 against 6,006 on main (first solve, @jlgmaarav, PR #408); bar ≤ 5,705; 56% shorter. `prooflen.py OLD NEW` prints `shorter 2643 6006`.

**Open PRs:** none on a full-id title search, at the start and again just before this commit (2026-11-30).

**Checks (2026-11-30, cloud container):** `tools/check.sh` against formal-conjectures `9097e2f9` returned `accepted` (kernel accepted; axioms within propext, Classical.choice, Quot.sound).

**Faithfulness:** ends in `theorem OMA.solution : type_of% @DirichletDivisorProblem.divisor_error_dirichlet`; the checker's statement guard compiled; no upstream definition changed; the helper is `OMA.hyp`; no `sorry`, `axiom` or `native_decide`.

**What changed:** the same mathematics (the hyperbola method with the Euler–Mascheroni bounds), restructured:

1. `D(N) = ∑_{a ≤ N} ⌊N/a⌋` now comes from Mathlib's `ArithmeticFunction.sum_Ioc_sigma0_eq_sum_div`, which replaces the hand-written summation swap.
2. The hyperbola identity `2 ∑_{a ≤ y} ⌊N/a⌋ = ∑_{a ≤ N} ⌊N/a⌋ + y²` uses the indicator `[b ≤ N/a]`, whose row sums are `N/a` for every `a`. One pointwise identity (`split_ifs <;> nlinarith`) and one `sum_comm` then do all the counting. The old proof counted four double sums separately.
3. The real estimate bounds everything in terms of `y = ⌊√N⌋`: the floors cost at most `y`, `x (log (y+1) - log y) ≤ 4y`, and `y² ≤ x < (y+1)²`. A single `nlinarith` closes both sides of `|Δ(x)| ≤ 13 √x`, which replaces the old chain of named auxiliary quantities.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
