# Erdos771.erdos_771.variants.alon_freiman_upper: shorter proof

**Statement:** `Erdos771.erdos_771.variants.alon_freiman_upper` (formal-conjectures `ErdosProblems/771.lean`, pinned `9097e2f9`): Alon and Freiman's bound f(n) ≤ (1/2 + o(1)) n / log n.

**Length** (`prooflen.py`): 116,655 against 127,253 on main; at least 5% and 20 characters shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos771.erdos_771.variants.alon_freiman_upper`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** 40 declarations that nothing in the file uses are gone. Declarations with attributes such as `@[simp]` were kept. Everything left is the original text.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
