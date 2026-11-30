# Erdos1182.erdos_1182.variants.f_lower: shorter proof

**Statement:** `Erdos1182.erdos_1182.variants.f_lower` (formal-conjectures `ErdosProblems/1182.lean`, pinned `9097e2f9`): `A n^{3/2} (log n)^{1/2} < f(n)` for large `n` (BEFRS 1980, Theorem 2).

**Length** (`prooflen.py`): 55,829 against 58,967 on main (first solve, PR #3262); bar ≤ 56,019; 5.3% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound), 53 s and 5.9 GB against 88 s and 6.0 GB on main. Title search: only the closed first-solve PR.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos1182.erdos_1182.variants.f_lower`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** seven unused lemmas removed (`g_zero_le_one`, `deg_sum_real`, `exists_ge_avg`, `delNbr_subset_erase`, `starCliques_block_of_adj`, `exists_disjoint_sets`, `sOf_le'`); in `asymp`, `n/4 ≤ ⌊n/2⌋` is one cast plus `linarith`.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
