# Erdos304.erdos_304.variants.upper_1950: shorter proof

**Statement:** `Erdos304.erdos_304.variants.upper_1950` (formal-conjectures `ErdosProblems/304.lean`, pinned `9097e2f9`): N(b) ≪ log b / log log b for Egyptian-fraction lengths (Erdős 1950).

**Length** (`prooflen.py`): 6,510 against 6,933 on main (first solve); bar ≤ 6,586; 6% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id. Submitted as lefttosolve2/open-math-agents#146903.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos304.erdos_304.variants.upper_1950`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** A light golf of the record: `open Real Finset`, a one-line injectivity proof, the final cardinality bound merged into the closing `Nat.sInf_le` chain, `disjoint_left` as a term, and shorter positivity steps. The mathematics is unchanged.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
