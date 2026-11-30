# Erdos829.variants.mordell: shorter proof

**Statement:** `Erdos829.variants.mordell` (formal-conjectures `ErdosProblems/829.lean`, pinned `9097e2f9`): the number of representations of n as a sum of two cubes is unbounded (`limsup (sumRep cubes n) = ⊤`).

**Length** (`prooflen.py`): 2,910 against 6,944 on main (first solve, #1886); bar ≤ 6,596; 58% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search: no open PR on this id. Submitted as lefttosolve2/open-math-agents#144036.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos829.variants.mordell`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** Same mathematics as the record (two tangent steps on x³ + y³ = c, as in Hardy and Wright; ratios fall by at most a factor 8, so starting at ratio 4·8ᴷ gives K + 1 distinct points). The shortening:

- `double_step` keeps `u = x(x³+2y³)` and `v = y(2x³+y³)` as atoms. The cube identity is one `linear_combination (u³+v³)³ * e` over ℤ after `zify`, with `e : u³ − v³ = (x³+y³)(x³−y³)³`; the four ordering facts are short `nlinarith` calls and the two ratio bounds are `Nat.mul_lt_mul''` / `Nat.mul_le_mul` between `ring` rewrites.
- `many` uses `nlinarith` for the ratio bookkeeping and drops the `0 < n` invariant: the final step takes N = n itself, since the smallest-ratio point (a, b) already has a ≥ 4·8ᴹ > M. So `frequently_rep` and its rescaling by (M+1)³ go away, and `rep_lower` is inlined.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
