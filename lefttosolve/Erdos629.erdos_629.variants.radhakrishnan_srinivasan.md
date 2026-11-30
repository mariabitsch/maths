# Erdos629.erdos_629.variants.radhakrishnan_srinivasan: shorter proof (held for review, not submitted)

**Status:** finished and kernel-checked. It is held for Maria's review. It has not been submitted, and no PR is open
on lefttosolve2.

**Statement:** `Erdos629.erdos_629.variants.radhakrishnan_srinivasan` from formal-conjectures
`FormalConjectures/ErdosProblems/629.lean` (pinned commit `9097e2f9`): there is `c > 0` with
`c · 2^k · √(k / log k) ≤ n(k)` for all large `k`, where `n(k)` is the fewest vertices of a bipartite graph with list
chromatic number above `k`.

**Proof file:** [`proofs/Erdos629.erdos_629.variants.radhakrishnan_srinivasan.lean`](proofs/Erdos629.erdos_629.variants.radhakrishnan_srinivasan.lean)

## Length

Measured with the checker's `tools/prooflen.py`, which strips comments and whitespace:

| | characters |
|---|---|
| current proof on main (first solve, PR #4502) | 26,803 |
| this proof | **22,838** |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 25,463 |

That is 14.8% shorter. `prooflen.py OLD NEW` prints `shorter 22838 26803`.

## Checks run (2026-11-30, Maria's Mac)

- **Checker:** `tools/check.sh` (lint included) returned `accepted`: *"kernel accepted; axioms within propext,
  Classical.choice, Quot.sound"*.
- **Run cost:** 50 s and 6.1 GB peak RSS, against 75 s and 6.1 GB for the proof on main.
- **Collision check:** a title search of lefttosolve2/open-math-agents PRs for this id found only the closed
  first-solve PR #4502. No shorter-proof PR was open.

## Faithfulness

- The file still ends in `theorem OMA.solution : type_of% @Erdos629.erdos_629.variants.radhakrishnan_srinivasan`, and
  `check.sh` appends its root-namespace statement guard, which compiled.
- No upstream definition is changed or shadowed. No `sorry`, `axiom` or `native_decide` (the one match for those words
  is the template comment at the top of the file).

## What changed from the proof on main

The proof on main went through the full `property_b` variant, `m(k) ≤ n(k) ≤ 2·m(k)`, where `m(k)` is the fewest edges
of a `k`-uniform hypergraph with chromatic number 3. That needed a minimal-edge-count hypergraph, a lemma extracting
a sub-hypergraph of chromatic number exactly 3, and the upper bound. Only `m(k) ≤ n(k)` was used, and only through one
non-2-colourable hypergraph.

The new proof goes straight there. It takes the smallest bipartite graph that is not `k`-choosable (one exists
because the complete `k`-uniform hypergraph on `2k − 1` points gives one) and turns it into a `k`-uniform hypergraph
that is not 2-colourable, with at most `n(k)` edges. Then it applies the Radhakrishnan–Srinivasan bound (`rs_core`,
unchanged) to that hypergraph. `property_b_extract_three`, `property_b_min_le`, `property_b_min_attains` and
`property_b_main` are gone. `property_b_finite_witness` and `property_b_from_bipartite` now return
"not 2-colourable" instead of "chromatic number 3". The probabilistic part (`rs_*`) is untouched.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
