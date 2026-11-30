# Erdos53.erdos_53.variants.upper: shorter proof

**Statement:** `Erdos53.erdos_53.variants.upper` (formal-conjectures `ErdosProblems/53.lean`, pinned `9097e2f9`): arbitrarily large sets A with |sums and products| ≤ exp(c (log|A|)² / log log|A|) (Erdős–Szemerédi).

**Length** (`prooflen.py`): 7,034 against 7,902 on main (first solve); bar ≤ 7,506; 11% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id. Submitted as lefttosolve2/open-math-agents#146122.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos53.erdos_53.variants.upper`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide` (the one "sorry" in the file is in the upstream header comment).

**What changed:** The construction and all lemmas are the record's. The final theorem is restructured: k is used as `#Q` directly, one bound 16^(N+2) ≤ k⁴ serves both the size of A and the prime bound, the primes' bound is a one-term proof, and the two closing inequalities are one `le_trans` with `exact_mod_cast`. `open Finset Real` removes the repeated namespace prefixes. This is a modest golf, not a new argument.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
