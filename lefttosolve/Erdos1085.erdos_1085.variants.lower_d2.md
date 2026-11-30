# Erdos1085.erdos_1085.variants.lower_d2: shorter proof

**Statement:** `Erdos1085.erdos_1085.variants.lower_d2` (formal-conjectures `ErdosProblems/1085.lean`, pinned `9097e2f9`): Erdős's planar lower bound for unit distances, `f₂(n) > n^{1 + c / log log n}` for large `n`.

**Length** (`prooflen.py`): 17,216 against 18,131 on main (first solve); bar ≤ 17,224; 5.0% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos1085.erdos_1085.variants.lower_d2`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** same construction, tightened in place. `prime_supply` no longer returns the unused witness `∃ i ≤ k^5, p ∣ i²+1`. A shared `ne_two` lemma replaces two copies of the parity argument. Mathlib lemmas take over hand proofs: `abs_le_of_sq_le_sq'` for the coordinate bounds, `card_biUnion_le_card_mul` for the pair count, `Nat.not_dvd_of_pos_of_lt` for the divisibility side conditions, and `pow_sub_mul_pow` for splitting `2^k`. A few `calc` chains became single terms.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
