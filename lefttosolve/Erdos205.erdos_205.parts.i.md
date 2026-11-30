# Erdos205.erdos_205.parts.i, ii and iii: shorter proofs

**Statements** (formal-conjectures `ErdosProblems/205.lean`, pinned `9097e2f9`): it is not true that every large n is 2ᵏ + m with Ω(m) < log log m (part i), or with Ω(m) < ε log log m for every ε > 0 (part ii), or with Ω(m) < f(m) for some f = o(log log m) (part iii).

**Lengths** (`prooflen.py`), all accepted by `tools/check.sh` on 2026-11-30 on Maria's Mac (kernel accepted; axioms within propext, Classical.choice, Quot.sound), title search clean:

| part | on main | bar | this proof | PR |
|---|---|---|---|---|
| i | 8,717 | ≤ 8,281 | **3,361** (61% shorter) | lefttosolve2/open-math-agents#144712 |
| ii | 8,774 | ≤ 8,335 | **3,372** (62% shorter) | lefttosolve2/open-math-agents#144822 |
| iii | 9,591 | ≤ 9,111 | **3,472** (64% shorter) | lefttosolve2/open-math-agents#144918 |

**Faithfulness:** each file ends in `theorem OMA.solution : type_of% @Erdos205.erdos_205.parts.<part>`; the statement guard compiled; no upstream definition changed; no `sorry`, `axiom` or `native_decide`.

**What changed:** One shared lemma `E205.core L` (for L ≥ 200): some n ≥ 2ᴸ has, for every n = 2ᵏ + m, `2ᴸ ≤ m`, `L ≤ Ω m` and `|log log m| < L`. The construction is the record's (Chinese remainder theorem, so that n − 2ᵏ is divisible by a prime power pᴸ for every k), but:

- The primes come from Bertrand's postulate in dyadic intervals, pᵢ ∈ (2ⁱ, 2ⁱ⁺¹], via `choose`. They are distinct because the intervals are disjoint, and p₀ = 2 automatically, so the 2-adic modulus 2ᴸ, the moduli pₖ₊₁ᴸ for k < L, and the extra modulus p_{L+1}ᴸ (which rules out m = 0) are one family indexed by `range (L + 2)`. This replaces the recursive `oddPrime` and its five lemmas.
- Mathlib's `Nat.chineseRemainderOfFinset` and `chineseRemainderOfFinset_lt_prod` replace the hand-built `crt_exists`.
- The size bound uses `prod_le_pow_card`, and the final `log log m < L` uses `L⁴/4! ≤ exp L` with one `nlinarith`.
- Because the core gives `|log log m| < L`, part iii needs no separate argument that log log m ≥ 0.

The files for parts ii and iii are the same core with a different final theorem.

---
Proofs shortened by Claude Opus 5.5 for @mariabitsch.
