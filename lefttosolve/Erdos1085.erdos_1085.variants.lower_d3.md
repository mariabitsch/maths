# Erdos1085.erdos_1085.variants.lower_d3: shorter proof

**Statement:** `Erdos1085.erdos_1085.variants.lower_d3` (formal-conjectures `ErdosProblems/1085.lean`, pinned `9097e2f9`): the three-dimensional unit-distance lower bound `f₃(n) ≫ n^{4/3} log log n`.

**Length** (`prooflen.py`): 17,850 against 18,817 on main (first solve); bar ≤ 17,876; 5.1% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos1085.erdos_1085.variants.lower_d3`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** same construction, tightened in place. The bound on `∑ 1/a²` uses Mathlib's `sum_Ioo_inv_sq_le` (only `≤ 2` is needed). Coprimality in the CRT step uses `Nat.coprime_primes`. The pair count uses `card_biUnion_le_card_mul` and the fibre count is one term. Repeated `field_simp`/`linear_combination` branches in `unroll_bij` are merged, and a few `calc` chains and an unused hypothesis are gone.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
