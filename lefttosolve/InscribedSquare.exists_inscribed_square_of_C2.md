# InscribedSquare.exists_inscribed_square_of_C2: shorter proof

**Statement:** `InscribedSquare.exists_inscribed_square_of_C2` (formal-conjectures `Wikipedia/InscribedSquare.lean`, pinned `9097e2f9`): every C² Jordan curve has an inscribed square.

**Length** (`prooflen.py`): 102,176 against 111,910 on main; at least 5% and 20 characters shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @InscribedSquare.exists_inscribed_square_of_C2`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** 33 declarations that nothing in the file uses are gone. Declarations with attributes such as `@[simp]` were kept. Everything left is the original text.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
