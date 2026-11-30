# Erdos11.erdos_11.variants.granville_soundararajan: shorter proof (held for review, not submitted)

**Status:** finished and kernel-checked. It is held for Maria's review. It has not been submitted, and no PR is open
on lefttosolve2.

**Statement:** `Erdos11.erdos_11.variants.granville_soundararajan` from formal-conjectures
`FormalConjectures/ErdosProblems/11.lean` (pinned commit `9097e2f9`): *if* every odd `n > 1` is a squarefree number
plus a power of 2 (the hypothesis is `type_of% erdos_11.variants.all_odd`), then infinitely many primes `p` have
`2^p ≢ 2 (mod p²)`. It is a conditional result (Granville and Soundararajan 1998, Theorem 1), stated as such.

**Proof file:** [`proofs/Erdos11.erdos_11.variants.granville_soundararajan.lean`](proofs/Erdos11.erdos_11.variants.granville_soundararajan.lean)

## Length

Measured with the checker's `tools/prooflen.py`, which strips comments and whitespace:

| | characters |
|---|---|
| current proof on main (first solve, PR #3594) | 29,651 |
| this proof | **26,777** |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 28,168 |

That is 9.7% shorter. `prooflen.py OLD NEW` prints `shorter 26777 29651`.

## Checks run (2026-11-30, Maria's Mac)

- **Checker:** `tools/check.sh` (lint included) returned `accepted`: *"kernel accepted; axioms within propext,
  Classical.choice, Quot.sound"*.
- **Run cost:** 47 s of CPU and 6.2 GB peak RSS (the proof on main: 71 s wall, 6.2 GB). Wall time was 16 minutes
  because the Mac was busy with something else at the time, not because of the proof.
- **Collision check:** a title search of lefttosolve2/open-math-agents PRs for this id found only the closed
  first-solve PR #3594. No shorter-proof PR was open.

## Faithfulness

- The file still ends in `theorem OMA.solution : type_of% @Erdos11.erdos_11.variants.granville_soundararajan`, and
  `check.sh` appends its root-namespace statement guard, which compiled.
- No upstream definition is changed or shadowed. No `sorry`, `axiom` or `native_decide`.

## What changed from the proof on main

One lemma. `not_summable_prime_mod8_inv` (the reciprocals of primes `≡ 1 (mod 8)` diverge) took about 6,000
characters: it split the series into a head and a tail and dominated the twisted L-series by hand. It is now a
three-line corollary of a general lemma for any invertible residue class, `not_summable_primes_class`, which is
taken from the merged proof of `Erdos830.erdos_830.variants.erdos` on lefttosolve2 (in its shortened form from the
`claude/erdos830-shorter` branch). That lemma is about 3,000 characters. The rest of the file is unchanged.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
