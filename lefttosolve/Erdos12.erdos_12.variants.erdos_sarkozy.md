# Erdos12.erdos_12.variants.erdos_sarkozy: shorter proof

**Statement:** `Erdos12.erdos_12.variants.erdos_sarkozy` (formal-conjectures `ErdosProblems/12.lean:106`, pinned `9097e2f9`): for every `f : ℕ → ℕ` tending to infinity there is a good set `A` (infinite, no distinct `a, b, c` with `a ∣ b + c` and `b, c > a`) with `N / f N < |A ∩ [1, N]|` for infinitely many `N`.

**Length** (`prooflen.py`): 3,608 against 5,290 on main (merged PRs #931 by @michielkosters, the first solve, and #39716 by @PieLord757); bar ≤ 5,025; 32% shorter. `prooflen.py OLD NEW` prints `shorter 3608 5290`.

**Open PRs:** none on a full-id title search, at the start and again just before this commit (2026-11-30).

**Checks (2026-11-30, cloud container):** `tools/check.sh` against formal-conjectures `9097e2f9` returned `accepted` (kernel accepted; axioms within propext, Classical.choice, Quot.sound).

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos12.erdos_12.variants.erdos_sarkozy`; the checker's statement guard compiled; no upstream definition changed; no helper lemmas; no `sorry`, `axiom` or `native_decide`.

**What changed:**

1. A new construction. Choose `C B` with `B < f b` for `b ≥ C B`, set `M y = max y (C (2 * y!))`, `x 0 = 2`, `x (k+1) = 1 + 2 (x k)! M (x k)`, and take block `k` to be `{(x k)! t + 1 : M ≤ t < 2M}`. Each block sits strictly between `x k` and `x (k+1)`, so blocks are ordered.
2. Goodness becomes four short cases on which blocks `b` and `c` lie in. Later blocks are `1 mod a`, because `a ≤ x (k+1)` divides `(x (k+1))!`. Both later gives `a ∣ 2`. One in `a`'s block gives `a ∣ b + 1` with `a < b + 1 < 2a`. Both in `a`'s block forces `b + c = 3a`, hence `(x k)! ∣ 1`.
3. Density at `N = 2 (x k)! M`: block `k` alone gives `M` elements (an injective image of `Ico M 2M`), and `f N > 2 (x k)!` because `N ≥ M ≥ C (2 (x k)!)`.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
