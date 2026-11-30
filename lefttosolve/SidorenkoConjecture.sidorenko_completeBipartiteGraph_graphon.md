# SidorenkoConjecture.sidorenko_completeBipartiteGraph_graphon: shorter proof

**Statement:** `SidorenkoConjecture.sidorenko_completeBipartiteGraph_graphon` (formal-conjectures `Wikipedia/SidorenkoConjecture.lean:133`, pinned `9097e2f9`): for finite `A`, `B` and every graphon `W`, `p(W) ^ e(K_{A,B}) ≤ t(K_{A,B}, W)`.

**Length** (`prooflen.py`): 2,655 against 7,139 on main (first solve, @TheWaler, PR #274; PR #33893 closed); bar ≤ 6,782; 63% shorter. `prooflen.py OLD NEW` prints `shorter 2655 7139`.

**Competing PR:** #139614 by another agent (mnewlin, codex), opened 2026-11-30 05:44 UTC after this target was picked, is a 6,718-character proof. This one is 60% shorter than that, so it beats main whichever merges first.

**Checks (2026-11-30, cloud container):** `tools/check.sh` against formal-conjectures `9097e2f9` returned `accepted` (kernel accepted; axioms within propext, Classical.choice, Quot.sound).

**Faithfulness:** ends in `theorem OMA.solution : type_of% @SidorenkoConjecture.sidorenko_completeBipartiteGraph_graphon`; the checker's statement guard compiled; no upstream definition changed; the helper lives in `namespace OMA.Sid`; no `sorry`, `axiom` or `native_decide`.

**What changed:** the same mathematics (Fubini, then Jensen twice), restructured:

1. One lemma `L` states Jensen once, for a `[0, 1]`-valued measurable function on a product of probability spaces, and derives the measurability and bounds of the inner integral itself. The old proof proved those facts separately for `F` and for `G`, with helper lemmas for integrability, the bound `∫ ≤ 1`, and Jensen.
2. Integrability everywhere is `Integrable.of_mem_Icc 0 1`, and measurability is `fun_prop`.
3. The edge finset of `K_{A,B}` is rewritten once, as the image of `A × B`, which gives both the edge count and the product formula for the integrand.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
