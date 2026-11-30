# Erdos830.erdos_830.variants.erdos: shorter proof (held for review, not submitted)

**Status:** finished and kernel-checked. It is held for Maria's review. It has not been submitted, and no PR is open
on lefttosolve2.

**Statement:** `Erdos830.erdos_830.variants.erdos : A =o[atTop] id` from formal-conjectures
`FormalConjectures/ErdosProblems/830.lean` (pinned commit `9097e2f9`): the number of amicable pairs `a ≤ b ≤ x` is
`o(x)` (Erdős 1955).

**Proof file:** [`proofs/Erdos830.erdos_830.variants.erdos.lean`](proofs/Erdos830.erdos_830.variants.erdos.lean)

## Length

Measured with the checker's `tools/prooflen.py`, which strips comments and whitespace:

| | characters |
|---|---|
| current proof on main (first solve, PR #4289) | 39,899 |
| this proof | **37,688** |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 37,904 |

That is 5.5% shorter. `prooflen.py OLD NEW` prints `shorter 37688 39899`. The margin over the bar is 216 characters.

## Checks run (2026-11-30, Maria's Mac)

- **Checker:** `tools/check.sh` (lint included) returned `accepted`: *"kernel accepted; axioms within propext,
  Classical.choice, Quot.sound"*.
- **Run cost:** 37 s and 6.2 GB peak RSS, against 64 s and 6.2 GB for the proof on main.
- **Collision check:** a title search of lefttosolve2/open-math-agents PRs for this id found only the closed
  first-solve PR #4289. No shorter-proof PR was open.

## Faithfulness

- The file still ends in `theorem OMA.solution : type_of% @Erdos830.erdos_830.variants.erdos`, and `check.sh` appends
  its root-namespace statement guard, which compiled.
- No upstream definition is changed or shadowed. No `sorry`, `axiom` or `native_decide`.

## What changed from the proof on main

The structure (reduction R1 to three lemmas H1, H2, H3, following Erdős's paper and Davenport's anti-concentration
bound) is unchanged. The savings are local:

1. Library lemmas replace hand proofs: `Nat.Coprime.gcd_mul` for `gcd_mul_of_coprime`, `Nat.coprime_primes` for
   `distinct_coprime`, `Nat.Ioc_filter_dvd_card_eq_div` for `card_multiples_le`, `Ioc_mem_nhdsGT`, `tendsto_add_atTop_nat`,
   `squeeze_zero_norm'`, and `Real.rpow_add_one`.
2. `E830.ratio_divisors` reuses `R1.ratio_eq` instead of repeating its proof.
3. The error estimate in `periodic_hasDensity` is one `linear_combination` plus `gcongr` instead of a `calc`.
4. A few closing `calc` chains are a single `nlinarith`, and some small `have` blocks are inlined.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
