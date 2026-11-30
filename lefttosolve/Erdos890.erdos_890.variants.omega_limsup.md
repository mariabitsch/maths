# Erdos890.erdos_890.variants.omega_limsup: shorter proof

**Statement:** `Erdos890.erdos_890.variants.omega_limsup` (formal-conjectures `ErdosProblems/890.lean:80`, pinned `9097e2f9`): `limsup ω(n) · log log n / log n = 1` in `EReal`.

**Length** (`prooflen.py`): 3,708 against 8,484 on main (first solve, @mucoucah, PR #1138); bar ≤ 8,059; 56% shorter. `prooflen.py OLD NEW` prints `shorter 3708 8484`.

**Open PRs:** none on a full-id title search, at the start and again just before this commit (2026-11-30).

**Checks (2026-11-30, cloud container):** `tools/check.sh` against formal-conjectures `9097e2f9` returned `accepted` (kernel accepted; axioms within propext, Classical.choice, Quot.sound).

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos890.erdos_890.variants.omega_limsup`; the checker's statement guard compiled; no upstream definition changed; the helpers are `OMA.om`, `OMA.split`, `OMA.up` and `OMA.low`; no `sorry`, `axiom` or `native_decide`.

**What changed:**

1. Upper bound: the same split of the prime factors at `y = (log n)^a`. It's now stated as `ω(n) log y ≤ y log y + log n`, so the final step is one `field_simp; nlinarith` instead of a calc chain.
2. Lower bound: the witnesses are `lcmUpto N` instead of the primorial. Mathlib's Chebyshev API then gives `ω = π(N)` (`primeFactors_lcmUpto`), `log n = ψ(N)` (`psi_eq_log_lcmUpto`), `ψ(N) ≤ π(N) log N` and `ψ(N) ≥ N log 2 - log (N+1)` directly. That replaces the old proof's hand-made bounds `2^π(N) ≤ n ≤ N^π(N)`. The needed `ψ(N) ≥ N^c` comes from `log N = o(N)` and `N^(1-c) → ∞`.
3. The `EReal` limsup assembly is a single `le_antisymm` with the density lemmas, and the casts are normalised once with `simp only [← EReal.coe_*]`.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
