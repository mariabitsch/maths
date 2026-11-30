# Erdos481.erdos_481: shorter proof

**Statement:** `Erdos481.erdos_481` (formal-conjectures `ErdosProblems/481.lean`, pinned `9097e2f9`): if ∑ 1/aᵢ > 1, iterating A ↦ T(A) = (aᵢx + bᵢ) from A₁ = (1) eventually produces a repeated element (Klarner).

**Length** (`prooflen.py`): 3,074 against 8,143 on main (first solve); bar ≤ 7,735; 62% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id. Submitted as lefttosolve2/open-math-agents#145790.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos481.erdos_481`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** Same pairs (x, d) bookkeeping as the record (∑ 1/d = Sᵏ and x ≤ d(1 + kB)), but:

- The upper bound no longer needs the rearrangement lemma "m distinct positive integers have reciprocal sum ≤ Hₘ" (about 1,450 characters). Instead `pairs_bound` also tracks d ≤ Aᵏ with A = ∑ aᵢ, so every element lies in [1, X] with X = Aᵏ(1 + kB), and a Nodup list's reciprocal sum is at most harmonic X ≤ 1 + log X = 1 + k log A + log(1 + kB) ≤ 1 + kA + kB.
- The hand-written list lemmas give way to Mathlib's `List.sum_le_sum`, `List.sum_toFinset`, `List.sum_map_mul_left/right`, `List.sum_flatten` and `Fin.sum_univ_def`.
- The final contradiction Sᵏ ≤ (1 + kB)(1 + kB + kA) comes from `tendsto_pow_const_div_const_pow_of_one_lt 2`, instead of choosing k = 3m with explicit Bernoulli bounds.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
