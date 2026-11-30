# Erdos743.erdos_743.variants.stars_or_paths: shorter proof

**Statement:** `Erdos743.erdos_743.variants.stars_or_paths` (formal-conjectures `ErdosProblems/743.lean:115`, pinned `9097e2f9`): if each `T k`, for `2 ≤ k ≤ n`, is a star or a path on `k` vertices, then `T 2, …, T n` pack edge-disjointly into `K_n` (Gyárfás–Lehel, Zaks–Liu).

**Length** (`prooflen.py`): 2,774 against 9,162 on main (current record, PR #38891); bar ≤ 8,703; 70% shorter. `prooflen.py OLD NEW` prints `shorter 2774 9162`.

**Checks (2026-11-30, cloud container):** `tools/check.sh` against formal-conjectures `9097e2f9` returned `accepted` (kernel accepted; axioms within propext, Classical.choice, Quot.sound). Title search on lefttosolve2/open-math-agents: only closed PRs (#1182, #19605, #38891), no open PR.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos743.erdos_743.variants.stars_or_paths`; the checker's statement guard compiled; no upstream definition changed; helpers live in `namespace OMA.E743`; no `sorry`, `axiom` or `native_decide`.

**What changed:** same construction (two disjoint triangles of `K_n`, the largest tree of each parity takes the outer layer of its triangle, recursion on the rest), restructured:

1. The star and path cases share one inductive step. Each case only supplies an embedding of the top tree, a new corner `s'`, and the fact that its edges lie in the triangle but miss the smaller one. The old proof wrote the whole step twice.
2. The packing function is `Function.update f (M + 1) g` on all of `ℕ`, instead of a dependent `if` on a subtype, so the bookkeeping lemmas for it are gone.
3. The triangle is read through a permutation `φ` of `Fin n`, so the odd orders use `pk` with `φ = Fin.revPerm` directly. This removes `map_comp_adj`, `map_iso_adj` and the separate `Fin.rev` reasoning in the final assembly.
4. The star embedding is `s + Equiv.swap c 0 x`; disjointness goes through Mathlib's `disjoint_edgeSet` and `disjoint_left`.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
