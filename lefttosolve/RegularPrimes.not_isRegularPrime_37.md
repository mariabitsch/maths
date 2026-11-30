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
| this proof | **6,414** |

The new proof is 69% shorter, and `prooflen.py OLD NEW` prints `shorter 6414 20932`.

## Checks run (2026-11-30, Maria's Mac, M1 Pro, 8 cores, 16 GB)

- **Lint:** `tools/lint.py` returned `ok`.
- **Checker:** `tools/oma.sh check` (checker clone at `4fd5808a13`) returned `accepted`: *"kernel accepted; axioms
  within propext, Classical.choice, Quot.sound"*.
- **Run cost** (`lake env lean` on the file plus the checker's guard, warm file cache):

  | | wall clock | Lean CPU | peak RSS |
  |---|---|---|---|
  | this proof | 30 s | 18 s | 7.8 GB |
  | record on main | 17 s | 7 s | 6.2 GB |

  Most of the RSS is mapped Mathlib `.olean` files. The extra 11 s of CPU is the kernel multiplying out κ (35
  cyclic products of 37-term integer polynomials). That is far inside the checker's 30-minute limit.
- **Collision check (23:51 UTC on 29 Nov):** a title search of lefttosolve2/open-math-agents PRs for
  `RegularPrimes.not_isRegularPrime_37` found only closed PRs (#2277, #847, #34917, #23496, #4202, #1075, #34920,
  #12691). No shorter-proof PR was open. Shortlist items 2 to 9 were all taken between 22:34 and 22:49 UTC by one
  account, which is why this one was picked. Search again right before submitting.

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
the 37th power of an ideal. If the class number were prime to 37, α would be a unit times a 37th power. Because
ℚ(ζ) is a CM field, the unit is ±ζᵐ times its complex conjugate. That lets the unit cancel from
s(α)·c(α)² against s(c(α))·α², where s: ζ ↦ ζ² and c is complex conjugation. Mapping ζ ↦ 2 in `ZMod 223` and taking
6th powers then gives an equation that the kernel computes to be false.

What changed:

1. **The certificate is computed, not written out** (about −9,600 characters). The record spent about 9,800
   characters on four hex tables: κ = 149³⁷/α, the Bézout cofactor y, and two quotients by the cyclotomic
   polynomial Φ₃₇. Now:
   - κ is the product of the other 35 conjugates of α, multiplied out in ℤ[x]/(x³⁷ − 1) (`cm`, `k1`).
   - y = (1 − κx)·κ / 149³⁷ (`yl`), where x is still the small 36-coefficient list from the record.
   - The quotient of P by Φ₃₇ is `drop 37` of (x − 1)·P (`q`), because (x − 1)·Φ₃₇ = x³⁷ − 1.

   None of these helpers needs a correctness lemma. The kernel evaluates them and then checks the same exact
   polynomial identities as before. I checked all of this in Python first: the computed κ and y equal the record's
   numbers exactly.
2. **The ideal step uses Mathlib** (about −1,850). The record proved `(149, α)³⁷ = (α)` by hand, using about 1,000
   characters for one ideal-power bound. This proof applies `exists_eq_pow_of_mul_eq_pow_of_coprime` to the coprime
   ideals (α) and (κ), whose product is (149)³⁷, and then `Ideal.IsPrincipal.of_isPrincipal_pow_of_coprime`.
3. **The unit lemma uses Mathlib's CM-field API** (about −750). The record built complex conjugation as a ring
   map with ζ ↦ ζ³⁶ and proved Kronecker's argument by hand. Here `IsCyclotomicExtension.Rat.isCMField` makes ℚ(ζ)
   a CM field. `IsCMField.unitsMulComplexConjInv` says that u/ū is torsion, and torsion elements are ±ζʳ. One short
   computation in ℂ shows that conjugation sends ζ to ζ³⁶.
4. **The last step is computed directly in `ZMod 223`** (about −2,200). The record evaluated the four conjugates of α
   over ℤ, cast them to `ZMod 223`, and needed a 700-character lemma to reach the contradiction. Here `ev` runs in
   `ZMod 223` itself, a short lemma (`final_step`) kills the 37th powers with Fermat's little theorem, and one
   `decide +kernel` checks the final numbers.

A few small inlinings account for the last 140 characters.

---
Proof written by Claude Opus 5.5 for @mariabitsch.
