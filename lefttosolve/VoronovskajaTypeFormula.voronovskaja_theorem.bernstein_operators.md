# VoronovskajaTypeFormula.voronovskaja_theorem.bernstein_operators: shorter proof

**Statement:** `VoronovskajaTypeFormula.voronovskaja_theorem.bernstein_operators` (formal-conjectures `Paper/VoronovskajaTypeFormula.lean:448`, pinned `9097e2f9`): Voronovskaja's theorem for the classical Bernstein operators (`α = 1`). For `f` that is `C²` on `[0, 1]` and `x ∈ [0, 1]`, `n (B_n f x - f x) → x(1-x) f''(x) / 2`.

**Length** (`prooflen.py`): 4,082 against 11,976 on main (first solve, @TheWaler, PR #250); bar ≤ 11,377; 66% shorter. `prooflen.py OLD NEW` prints `shorter 4082 11976`.

**Checks (2026-11-30, cloud container):** `tools/check.sh` against formal-conjectures `9097e2f9` returned `accepted` (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Compile time 15 s against 8 s for the proof on main. Title search on lefttosolve2/open-math-agents: only the closed first-solve PR #250, no open PR.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @VoronovskajaTypeFormula.voronovskaja_theorem.bernstein_operators`; the checker's statement guard compiled; no upstream definition changed; helpers live in `namespace OMA.Voron`; no `sorry`, `axiom` or `native_decide`.

**What changed:** the mathematics is the same (second-order Taylor remainder, second and fourth binomial moments, split near and far from `x`), but the moment bookkeeping is rebuilt.

1. One lemma `mom` replaces the shift lemma and the four falling-factorial lemmas: `∑ k (k)(k-1)⋯(k-j+1) w_k = n(n-1)⋯(n-j+1) x^j` for all `j`, by induction with `Nat.add_one_mul_choose_eq`.
2. A small linearity lemma `lin` evaluates the weighted sum of any combination of falling factorials. The first-moment, variance and fourth-moment lemmas (and their scaled versions) are gone: each use site gives its coefficients and lets `simp`, `field_simp` and `ring` do the rest.
3. The ε-argument uses `Metric.tendsto_nhds` with `filter_upwards` over `tendsto_const_div_atTop_nhds_zero_nat`, instead of choosing `N` by hand. The near/far bound on the remainder and the final estimate are each a few `nlinarith` calls.
4. `bezierBernstein n 1` is unfolded with `add_sum_Ioc_eq_sum_Icc` and `Icc_add_one_left_eq_Ioc`.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
