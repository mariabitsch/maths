# Erdos36.minimum_overlap.variants.lower.haugland_1996: shorter proof

**Statement:** `Erdos36.minimum_overlap.variants.lower.haugland_1996` (formal-conjectures `ErdosProblems/36.lean`, pinned `9097e2f9`): Haugland's 1996 lower bound for the minimum-overlap constant.

**Length** (`prooflen.py`): 18,187 against 19,631 on main (first solve); bar ≤ 18,649; 7.4% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos36.minimum_overlap.variants.lower.haugland_1996`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`. The two `decide +kernel` certificates are unchanged.

**What changed:** `blocks` now indexes directly from 1 (`1 + b(x−1) + r`), so the shift of the partition from `[1, 2n]` to `[0, 2n)` goes away together with `shiftDown` and `overlap_shiftDown`. `wave_zero` splits the sum with `Ico_union_Ico_eq_Ico` and `sum_Ico_add'` instead of a hand bijection. The two cases of `corr_interval` share one closing tactic.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
