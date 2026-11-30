# Green14.green_14_lower_bound_li_shu: shorter proof

**Statement:** `Green14.green_14_lower_bound_li_shu` (formal-conjectures `GreensOpenProblems/14.lean`, pinned `9097e2f9`): `(r / log r)² = O(W(3, r))`, Li and Shu's lower bound for the off-diagonal van der Waerden numbers.

**Length** (`prooflen.py`): 11,213 against 19,688 on main (first solve, #1645); bar ≤ 18,703; 43% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id. Submitted as lefttosolve2/open-math-agents#143088.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Green14.green_14_lower_bound_li_shu`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** This is the Brown–Landman–Robertson proof in this folder without its last step (`log_comparison`); see `Green14.green_14_lower_bound_brown_landman_robertson.md` for the changes, which are the same here.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
