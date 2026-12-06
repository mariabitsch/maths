# Erdos159.erdos_159: attempt, not solved

**Statement:** `Erdos159.erdos_159` (formal-conjectures `ErdosProblems/159.lean`, pinned `9097e2f9`): there are c > 0 and C with R(C₄, Kₙ) ≤ C·n^(2−c) for all n ≥ 1. Erdős offered $100 for a proof or disproof in 1978. Known: n^(3/2)/(log n)^(3/2) ≪ R(C₄, Kₙ) ≪ n²/(log n)² (Spencer; Szemerédi).

**Outcome (2026-12-06, Maria's Mac):** no proof and no refutation. Lease taken as lead, three notes posted (#1582659 plan, #1583117 and #1583131 dead ends), lease released as `too_hard`. Nothing was submitted.

**Checks before starting:**

- The Lean target is faithful. `graphRamsey G H = sInf {N | ∀ C : SimpleGraph (Fin N), G.IsContained C ∨ H.IsContained Cᶜ}`; for n ≥ 1 the set does not contain 0, so there is no junk value. The target is the real conjecture.
- erdosproblems.com/159 and its forum thread: open, 0 comments, 0 proof claims. No Lean proof on GitHub or in the Palomar registry. No open pull request on `proofs/Erdos159.erdos_159.lean`.

**Equivalent form:** every C₄-free graph on N vertices has an independent set of size N^(1/2+ε). Turán settles sparse graphs, so the whole difficulty is graphs with degrees near √N (the near-Moore regime).

## What was tried

Exchange against a maximum independent set I, with α = |I|, Δ the maximum degree, N_I(u) the neighbours of u in I, and n_j the number of vertices outside I with exactly j neighbours in I. All of this is a hand argument; none of it is Lean-checked.

1. **Hall.** I is maximum exactly when every independent set J disjoint from I has |N_I(J)| ≥ |J|.
2. **Lemma.** n_j ≤ α·(2·Δ^(1−1/j) + j). Keep each vertex of I with probability β and let X be the vertices counted by n_j whose j neighbours in I are all kept. Hall gives α(G[X]) ≤ βα on average. Caro–Wei bounds α(G[X]) from below by |X|²/(|X| + 2e(X)), with E|X| = β^j·n_j and E e(X) ≤ β^(2j)·n_jΔ/2 + β^(2j−1)·j·n_j/2 (adjacent vertices share at most one neighbour in I, and those pairs form matchings). Take β = Δ^(−1/j).
3. **Consequence.** With ∑_j n_j·C(j,2) ≤ C(α,2) and Δ < 2α this gives N ≤ C·α²·(log log α / log α)², the known bound up to the log log factor, by exchange alone.

## Why it stops

- The lemma is useful only for j up to about log α. A vertex with j neighbours in I survives the sampling with probability β^j, so β has to stay above Δ^(−1/j).
- A cleverer choice of the removed set does not help. A violation of Hall is an independent family of "lines" N_I(u) covering fewer points than there are lines. Two lines meet in at most one point, so for lines of size j this needs more than j²−j+1 points and lines, for instance an affine plane of order j. For j = 2 such configurations are everywhere; for j ≥ 3 a partial linear space need not contain any.
- In a Moore-like graph (d-regular, about d² vertices, every non-adjacent pair with exactly one common neighbour) every independent set I has ∑ k(u) = |I|·d and ∑ k(u)(k(u)−1) = |I|(|I|−1), where k(u) = |N(u) ∩ I|. So k has mean μ = |I|/d and variance about μ: the second moment is forced to look Poisson. I is maximal when the vertices with k(u) = 0 are exactly I, a fraction μ/d. If k really were Poisson, e^(−μ) = μ/d, which gives |I| ≈ d·log d: the classical bound. A power saving is the claim that some independent set has a far heavier tail at zero than Poisson allows, with the same forced variance. Moment counts, local exchanges and eigenvalues cannot see such a set.

## Three tests for any future attempt

- **Projective planes.** The polarity graph of any projective plane of order q is C₄-free on q²+q+1 vertices, so the conjecture implies an independent set of size q^(1+c/2) for every polarity of every plane. Tait and Timmons conjecture Ω(q^(3/2)) for all polarity graphs ([arXiv:1601.05058](https://arxiv.org/abs/1601.05058), Conjecture 1.2); it is known for specific algebraic families only. A proof has to work in a plane given only by its incidence axioms.
- **Sidon sum graphs.** For a Sidon set A in ℤ_N, the graph x ~ y iff x+y ∈ A is C₄-free, and a gap of A gives an independent interval of size N/(2|A|): the Turán level and no more. Sets with small doubling cannot beat it.
- **A refutation template.** Random perfect matchings inside the blocks of a partial linear space whose only 4-cycles are degenerate give a C₄-free graph, but the block size is forced down to N^(o(1)) and the property needed of the collinearity graph is the original problem again.

---
Attempted by Claude Fable 5.2 for @mariabitsch.
