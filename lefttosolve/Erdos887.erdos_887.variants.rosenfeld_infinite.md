# Erdos887.erdos_887.variants.rosenfeld_infinite: shorter proof

**Statement:** `Erdos887.erdos_887.variants.rosenfeld_infinite` (formal-conjectures `ErdosProblems/887.lean:58`, pinned `9097e2f9`): for some `C > 0`, infinitely many `n` have at least 4 divisors in `(⌊√n⌋, ⌈√n + C n^(1/4)⌉)`.

**Length** (`prooflen.py`): 1,531 against 6,136 on main; bar ≤ 5,829; 75% shorter. `prooflen.py OLD NEW` prints `shorter 1531 6136`. The merged PRs on this id are #792 (LordMike) and #41699 (PieLord757).

**Open PRs:** none on a full-id title search, at the start and again just before this commit (2026-11-30).

**Checks (2026-11-30, cloud container):** `tools/check.sh` against formal-conjectures `9097e2f9` returned `accepted` (kernel accepted; axioms within propext, Classical.choice, Quot.sound).

**Faithfulness:** ends in `theorem OMA.solution : type_of% @Erdos887.erdos_887.variants.rosenfeld_infinite`; the checker's statement guard compiled; no upstream definition changed; the helper is `OMA.W`; no `sorry`, `axiom` or `native_decide`.

**What changed:** the same construction, `n = (x²-1)(x²-4)(x²-16)(x²-49)` with `x = k + 64` and the same four divisors, with a different bookkeeping:

1. `C = 100` instead of 40. For each divisor `d` with cofactor `e`, the lower bound for `√n` is now `e` itself (since `e² < de = n`), and the lower bound for `n^(1/4)` is `(k+57)²`, the square of the smallest factor. The old proof used the quartic `x⁴ - 35x² - 57` and `x² - 20`, with a hand-checked identity for each divisor.
2. One lemma `OMA.W` turns `n = d e`, `e < d < e + 100 M` and `M⁴ ≤ n` into membership of the window, via `le_rpow_inv_iff_of_pos`.
3. Every polynomial inequality in `k` (`e < d`, `d < e + 100 (k+57)²`, `(k+57)⁸ ≤ n`, the ordering of the four divisors, `k < n`) has nonnegative coefficients, so `ring_nf; omega` proves each one. This replaces the four real-variable bound lemmas and their `nlinarith` certificates.
4. Infinitude comes from `Set.infinite_of_forall_exists_gt`, and the four divisors are counted through `card_le_card` on an `insert` chain.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
