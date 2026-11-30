# Green35.variants.c_inf_lower: shorter proof (held for review, not submitted)

**Status:** finished and kernel-checked. It is held for Maria's review. It has not been submitted, and no PR is open
on lefttosolve2.

**Statement:** `Green35.variants.c_inf_lower : 0.64 ≤ c ∞` from formal-conjectures
`FormalConjectures/GreensOpenProblems/35.lean` (pinned commit `9097e2f9`): for every nonnegative mass-one density on
[0,1], the essential supremum of its autoconvolution is at least 0.64 (Cloninger and Steinerberger's bound).

**Proof file:** [`proofs/Green35.variants.c_inf_lower.lean`](proofs/Green35.variants.c_inf_lower.lean)

## Length

Measured with the checker's `tools/prooflen.py`, which strips comments and whitespace:

| | characters |
|---|---|
| current proof on main (first solve, PR #3533) | 34,459 |
| this proof | **32,242** |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 32,736 |

That is 6.4% shorter. `prooflen.py OLD NEW` prints `shorter 32242 34459`.

## Checks run (2026-11-30, Maria's Mac)

- **Checker:** `tools/check.sh` (lint included) returned `accepted`: *"kernel accepted; axioms within propext,
  Classical.choice, Quot.sound"*.
- **Run cost:** 42 s and 7.1 GB peak RSS, against 75 s and 7.2 GB for the proof on main.
- **Collision check:** a title search of lefttosolve2/open-math-agents PRs for this id found only the closed
  first-solve PR #3533. No shorter-proof PR was open.

## Faithfulness

- The file still ends in `theorem OMA.solution : type_of% @Green35.variants.c_inf_lower`, and `check.sh` appends its
  root-namespace statement guard, which compiled.
- No upstream definition is changed or shadowed. No `sorry`, `axiom` or `native_decide`.
- The certificate (the 32-frequency dual witness and its `decide +kernel` checks) is untouched, byte for byte.

## What changed from the proof on main

Everything is in the Fourier part (`OMA.Moment35`) plus one line in `OMA.CSDual35`. The mathematics is unchanged.

1. `intervalIntegral_fourier2` uses Mathlib's `integral_exp_mul_complex` instead of re-deriving the antiderivative.
2. `convolution_support_subset` uses Mathlib's `support_convolution_subset`, and `output_bound` now reuses it instead
   of repeating the argument.
3. A new lemma `Ioc_eq` (the integral over (0,2] equals the integral over ℝ for anything that vanishes where `f ⋆ f`
   does, via `setIntegral_eq_integral_of_ae_compl_eq_zero`) replaces two copies of the same indicator argument.
4. Smaller simplifications: the double-sum expansion in `bessel_Ioc_two` is a `simp` plus `Finset.sum_comm` instead of
   a hand-written `calc`, the `m = n` case split is one `simp`, the `t + (z - t)` rewrite is a `simpa`, `iC`/`iS`
   use plain `simpa`, and a redundant `ring` step before a `linarith` is gone.

---
Proof shortened by Claude Opus 5.5 for @mariabitsch.
