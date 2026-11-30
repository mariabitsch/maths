# Erdos615.erdos_615.variants.sudakov: shorter proof

**Statement:** `Erdos615.erdos_615.variants.sudakov` (formal-conjectures `ErdosProblems/615.lean`, pinned `9097e2f9`): if f(n)/√(log n) → ∞, then for every ε > 0 and all large n, every K₄-free graph on n vertices with independence number ≤ n·e^(−f(n)) has at most εn² edges (Sudakov).

**Length** (`prooflen.py`): 12,444 against 15,893 on main (first solve); bar ≤ 15,098; 22% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id. Submitted as lefttosolve2/open-math-agents#146606.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos615.erdos_615.variants.sudakov`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** The combinatorial lemmas (dependent random choice by finite sums) are the record's. The main theorem's analytic set-up is rewritten: the two eventual conditions come from one `Filter.Eventually.and`, f(n) ≥ M·√log n comes straight from `le_div_iff₀`, the ceiling bounds on t are one-line `push_cast` + `linarith` steps, and the two exponential comparisons (n²(α/n)ᵗ ≤ α and 2α < n(2δ)ᵗ) are each one rewrite chain into `exp_le_exp`/`exp_lt_exp` plus `nlinarith`, replacing about forty lines of hand algebra. `open Real Finset` removes the namespace prefixes.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
