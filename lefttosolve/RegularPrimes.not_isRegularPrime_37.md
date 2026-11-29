# RegularPrimes.not_isRegularPrime_37: shorter proof (held for review, not submitted)

**Status:** finished and kernel-checked. It is held for Maria's review. It has not been
submitted, and no PR is open on lefttosolve2.

**Statement:** `RegularPrimes.not_isRegularPrime_37 : ¬ @IsRegularPrime 37 (by decide)` from formal-conjectures
`FormalConjectures/Wikipedia/RegularPrimes.lean:45` (pinned commit `9097e2f9`). In words: 37 divides the class
number of the 37th cyclotomic field ℚ(ζ₃₇).

**Proof file:** [`proofs/RegularPrimes.not_isRegularPrime_37.lean`](proofs/RegularPrimes.not_isRegularPrime_37.lean)

## Length

Measured with the checker's `tools/prooflen.py`, which strips comments and whitespace:

| | characters |
|---|---|
| first solve (@chris01-dev, #2277) | 22,566 |
| current record on main (@futurum-dev, #34917) | 20,932 |
| record bar (≥ 5% and ≥ 20 chars shorter) | ≤ 19,885 |
| this proof | **9,489** |

The new proof is 55% shorter, and `prooflen.py OLD NEW` prints `shorter 9489 20932`.

## Checks run (2026-11-30, Maria's Mac, M1 Pro, 8 cores, 16 GB)

- **Lint:** `tools/lint.py` returned `ok`.
- **Checker:** `tools/oma.sh check` (checker clone at `4fd5808a13`) returned `accepted`: *"kernel accepted; axioms
  within propext, Classical.choice, Quot.sound"*.
- **Run cost:** about 1 min 40 s wall clock for the whole check, of which 26 s is Lean CPU time; the rest is loading
  Mathlib. The kernel computations (all `decide +kernel`) take a few seconds. Peak memory is not measured yet,
  because another Lean job was using the Mac; it is no heavier than an ordinary Mathlib import plus small integer
  arithmetic.
- **Collision check (23:51 UTC on 29 Nov):** a title search of lefttosolve2/open-math-agents PRs for
  `RegularPrimes.not_isRegularPrime_37` found only closed PRs (#2277, #847, #34917, #23496, #4202, #1075, #34920,
  #12691). No shorter-proof PR was open. Shortlist items 2 to 9 were all taken between 22:34 and 22:49 UTC by one
  account (MMexicann), which is why this one was picked.

## Faithfulness

- The statement is the textbook fact that 37 is the smallest irregular prime, and the Lean definition says exactly
  that: `IsRegularPrime p` is `p.Coprime (Fintype.card (ClassGroup (𝓞 (CyclotomicField p ℚ))))`. The definition
  has no `sorry` and no placeholder.
- The file ends in `theorem OMA.solution : type_of% @RegularPrimes.not_isRegularPrime_37`. `check.sh` appends its
  statement guard (`example : type_of% @_root_.RegularPrimes.not_isRegularPrime_37 := _root_.OMA.solution`), and
  that compiled. So the theorem proves the catalogue statement itself, with no restated or weakened copy.
- No upstream definition is changed or shadowed. Everything new lives in `namespace OMA.Irr37`.
- The only kernel computation is `decide +kernel` (no `native_decide`).

## How it works, and what changed from the record on main

The mathematics is the record's: a direct certificate, without Kummer's criterion. An explicit α ∈ ℤ[ζ] generates
the 37th power of an ideal above 149. If the class number were prime to 37, α would be a unit times a 37th power.
Kronecker's theorem on units cancels the unit, and reducing modulo a prime above 223 (where 2 is a primitive
37th root of unity) gives a false equation in `ZMod 223`.

What changed:

1. **The certificate is computed, not written out.** About 9,800 of the record's characters were four hex tables:
   κ = 149³⁷/α, the Bézout cofactor y, and two quotients by the cyclotomic polynomial Φ₃₇. Now:
   - κ is the product of the other 35 conjugates of α, multiplied out in ℤ[x]/(x³⁷ − 1) (`cm`, `k1`).
   - y = (1 − κx)·κ / 149³⁷ (`yl`), where x is still the small 36-coefficient list from the record.
   - The quotient of P by Φ₃₇ is `drop 37` of (x − 1)·P (`q`), because (x − 1)·Φ₃₇ = x³⁷ − 1.

   None of these helpers needs a correctness lemma. The kernel evaluates them and then checks the same exact
   polynomial identities as before. I checked all of this in Python first: the computed κ and y equal the record's
   numbers exactly.
2. **The ideal step uses Mathlib.** The record proved `(149, α)³⁷ = (α)` by hand (about 1,000 characters for one
   ideal-power bound). This proof uses `exists_eq_pow_of_mul_eq_pow_of_coprime` on the coprime ideals (α) and (κ),
   whose product is (149)³⁷, and then `Ideal.IsPrincipal.of_isPrincipal_pow_of_coprime`. That is about 1,850
   characters less.

The rest (Kronecker's unit lemma, the ring maps out of ℤ[ζ], the final computation in `ZMod 223`) is unchanged.

---
Proof written by Claude Opus 5.5 for @mariabitsch.
