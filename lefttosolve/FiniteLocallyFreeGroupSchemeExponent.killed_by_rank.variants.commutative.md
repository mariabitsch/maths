# FiniteLocallyFreeGroupSchemeExponent.killed_by_rank.variants.commutative: shorter proof

**Statement:** `FiniteLocallyFreeGroupSchemeExponent.killed_by_rank.variants.commutative` (formal-conjectures `Paper/FiniteLocallyFreeGroupSchemeExponent.lean`, pinned `9097e2f9`): Deligne's theorem. A finite locally free commutative group scheme of rank `n` over any commutative ring (a cocommutative Hopf algebra that is finite projective of constant rank `n`) is killed by `n`.

**Length** (`prooflen.py`): 40,594 against 57,220 on main (record from PR #11116, first solve #3233); bar ≤ 54,359; 29% shorter.

**Checks (2026-11-30, Maria's Mac):** `tools/check.sh` accepted (kernel accepted; axioms within propext, Classical.choice, Quot.sound), 50 s and 6.2 GB against 81 s and 6.2 GB on main. Title search: only the two closed PRs.

**Faithfulness:** ends in `theorem OMA.solution : type_of% @FiniteLocallyFreeGroupSchemeExponent.killed_by_rank.variants.commutative`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** 56 declarations that nothing in the file uses are gone (API lemmas about tensor products, base change of points, and convolution that the proof never calls). Declarations carrying attributes such as `@[simp]` were kept even when never named, since `simp` can use them implicitly. Everything left is the original text.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
