# Green14.green_14_lower_bound_brown_landman_robertson: shorter proof

**Statement:** `Green14.green_14_lower_bound_brown_landman_robertson` (formal-conjectures `GreensOpenProblems/14.lean`, pinned `9097e2f9`): `r^(2 − 1/log log r) = O(W(3, r))`, the Brown–Landman–Robertson lower bound for the off-diagonal van der Waerden numbers.

**Length** (`prooflen.py`): 12,517 against 21,015 on main (first solve, #1658); bar ≤ 19,964; 40% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id. Submitted as lefttosolve2/open-math-agents#142876.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Green14.green_14_lower_bound_brown_landman_robertson`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** The mathematics is the record's: a Lovász-local-lemma style induction for a random red/blue colouring (red with probability 16 log r / r) gives W(3, r) ≫ (r / log r)², and `log_comparison` turns that into the stated bound. The shortening:

- The bridge between the problem's `Finset (Icc 1 N)` progressions and index form is two small lemmas: `ap_mem` (a coloured AP gives `a, d > 0` with all `a + j·d` coloured) and `mk_ap` (an injective `Fin k` family `a + j·d` is an AP, via `encard_image`). The old `monoAP_iff_indices`, `not_mem_iff`, `guarantee_mono` and `W_gt_of_not_mem` go away: the colouring already works for every `m ≤ n`, so `n < W` follows from `csInf_mem` directly.
- Van der Waerden's nonemptiness applies Hales–Jewett with the problem's own `Fin 2` colouring.
- The red and blue progression families are one `disjSum` with colours `Sum.elim 0 1`, which replaces `tags`, `apEdge` and `tagSum`; the colouring space is `V → Fin 2`, so no Bool translation is needed.
- `prob_step` is folded into `avoid`, the covering uses `Finset.subset_erase` and an antitonicity lemma for `good`, and the per-vertex cost bound uses `sum_le_card_nsmul`.

The analytic part (`budget`, `scale`, `log_comparison`) is the record's, unchanged.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
