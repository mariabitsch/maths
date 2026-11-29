import FormalConjectures.Wikipedia.RegularPrimes

-- Problem: Infinite Regular Primes — not isRegularPrime 37 (shorter proof)
-- Upstream: formal-conjectures FormalConjectures/Wikipedia/RegularPrimes.lean:45 (declaration RegularPrimes.not_isRegularPrime_37)
-- Credit: @mariabitsch, proof written by Claude Opus 5.5 (first solve: @chris01-dev; previous record: @futurum-dev)

/-!
# 37 is irregular: a direct certificate, without Kummer's criterion

Write `K = ℚ(ζ)` with `ζ` a primitive 37-th root of unity and `R = 𝓞 K = ℤ[ζ]`.
We show that `37` divides the class number of `K`.

* `al` is an explicit element `α ∈ R`. The identities `α * κ = 149 ^ 37` and `κ * x + α * y = 1`
  (checked by the kernel as polynomial identities modulo the 37-th cyclotomic polynomial) make
  `(α)` and `(κ)` coprime ideals whose product is a 37-th power, so `(α) = J ^ 37` for an ideal `J`.
* If the class number were prime to `37`, then `J = (β)` would be principal and `α = u * β ^ 37`
  for a unit `u`.
* By Kronecker's theorem `u / conj u` is a root of unity, so `u = ± ζ ^ m * conj u`.  Hence, with
  `s : ζ ↦ ζ ^ 2` and `c : ζ ↦ ζ⁻¹`, the unit cancels from
  `s α * (c α) ^ 2` versus `s (c α) * α ^ 2`: their quotient is a `37`-th power in `K`.
* Reducing modulo the prime `(223, ζ - 2)` (note `223 ∣ 2 ^ 37 - 1`) and raising to the power
  `(223 - 1) / 37 = 6` gives an equality in `ZMod 223` which is false by direct computation.

What changed from the previous record: the large certificate numbers are no longer written out.
`κ` is computed as the product of the other 35 conjugates of `α` in `ℤ[x] / (x ^ 37 - 1)`, `y` as
`(1 - κ x) κ / 149 ^ 37`, and the quotients by the cyclotomic polynomial as `drop 37` of
`(x - 1) * P`. The kernel evaluates these and checks the identities exactly as before. The ideal
step uses Mathlib's `exists_eq_pow_of_mul_eq_pow_of_coprime` and
`Ideal.IsPrincipal.of_isPrincipal_pow_of_coprime` instead of a hand-made ideal power bound.
-/

namespace OMA.Irr37

open NumberField

/-- Horner evaluation of an integer coefficient list at `z`. -/
def ev {A : Type*} [CommRing A] (z : A) : List ℤ → A
  | [] => 0
  | a :: L => (a : A) + z * ev z L

/-- Horner evaluation over `ℤ`, for kernel computation. -/
def evZ (r : ℤ) : List ℤ → ℤ
  | [] => 0
  | a :: L => a + r * evZ r L

def padd : List ℤ → List ℤ → List ℤ
  | [], M => M
  | a :: L, [] => a :: L
  | a :: L, b :: M => (a + b) :: padd L M

def psmul (c : ℤ) : List ℤ → List ℤ
  | [] => []
  | a :: L => (c * a) :: psmul c L

def pmul : List ℤ → List ℤ → List ℤ
  | [], _ => []
  | a :: L, M => padd (psmul a M) (0 :: pmul L M)

lemma ev_padd {A : Type*} [CommRing A] (z : A) :
    ∀ L M : List ℤ, ev z (padd L M) = ev z L + ev z M
  | [], M => by simp [padd, ev]
  | a :: L, [] => by simp [padd, ev]
  | a :: L, b :: M => by
    simp only [padd, ev, ev_padd z L M, Int.cast_add]
    ring

lemma ev_psmul {A : Type*} [CommRing A] (z : A) (c : ℤ) :
    ∀ L : List ℤ, ev z (psmul c L) = (c : A) * ev z L
  | [] => by simp [psmul, ev]
  | a :: L => by
    simp only [psmul, ev, ev_psmul z c L, Int.cast_mul]
    ring

lemma ev_pmul {A : Type*} [CommRing A] (z : A) :
    ∀ L M : List ℤ, ev z (pmul L M) = ev z L * ev z M
  | [], M => by simp [pmul, ev]
  | a :: L, M => by
    simp only [pmul, ev, ev_padd, ev_psmul, ev_pmul z L M, Int.cast_zero]
    ring

lemma map_ev {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B) (z : A) :
    ∀ L : List ℤ, f (ev z L) = ev (f z) L
  | [] => by simp [ev]
  | a :: L => by simp [ev, map_ev f z L]

lemma ev_cast {A : Type*} [CommRing A] (r : ℤ) :
    ∀ L : List ℤ, ev (r : A) L = ((evZ r L : ℤ) : A)
  | [] => by simp [ev, evZ]
  | a :: L => by simp [ev, evZ, ev_cast r L]

def phi : List ℤ :=
  [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
   1, 1, 1, 1, 1]

lemma ev_phi {A : Type*} [CommRing A] (z : A) : ev z phi = ∑ i ∈ Finset.range 37, z ^ i := by
  simp only [phi, ev, Finset.sum_range_succ, Finset.sum_range_zero, Int.cast_one]
  ring

/- ### The certificate -/

def al : List ℤ :=
  [128, -23, 87, 40, 60, 38, 12, 24, 48, 35, 115, 8, 39, 54, 107, 37, 146, -68, 180, 73, 18, 108,
   -43, 59, 155, 49, 96, 46, -38, 145, 20, 55, 65, 44, 21, 102]

/-- Multiplication in `ℤ[x] / (x ^ 37 - 1)`, for computing the certificate. -/
def cm (p s : List ℤ) : List ℤ := padd ((pmul p s).take 37) ((pmul p s).drop 37)

/-- `κ = 149 ^ 37 / α`, the product of the conjugates of `α` other than `α` itself. -/
def k1 : List ℤ :=
  (List.range 35).foldl (fun p j => cm p ((List.range 37).map fun k => al.getD (k * (j + 2) % 37) 0)) [1]

def xl : List ℤ :=
  [-131, -29, -40, 110, -174, 162, -278, 78, -56, -67, -101, 115, -83, 97, -134, -70, -94, 48,
   -107, 180, -180, 49, -104, 7, -67, 24, 21, -48, 39, -185, 59, -81, 1, -52, 119, -151]

/-- `y = (1 - κ x) / α = (1 - κ x) κ / 149 ^ 37`. -/
def yl : List ℤ :=
  let t := cm (padd [1] (psmul (-1) (cm k1 xl))) k1
  t.map fun c => (c - t.getD 36 0) / 149 ^ 37

/-- The quotient of `P` by `Φ₃₇` when `P ≡ r` with `r` constant, times `Φ₃₇`. -/
def q (P : List ℤ) : List ℤ := pmul phi ((pmul [-1, 1] P).drop 37)

lemma cert1 : pmul al k1 = padd [149 ^ 37] (q (pmul al k1)) := by decide +kernel

lemma cert2 : padd (pmul k1 xl) (pmul al yl) = padd [1] (q (padd (pmul k1 xl) (pmul al yl))) := by
  decide +kernel

lemma cert3 : evZ 2 phi = 223 * 616318177 := by decide +kernel

def NA : ℤ := evZ (2 ^ 2) al * evZ (2 ^ 36) al ^ 2

def NB : ℤ := evZ ((2 ^ 2) ^ 36) al * evZ 2 al ^ 2

lemma cert4 : NA % 223 ≠ 0 ∧ NB % 223 ≠ 0 ∧ (NA ^ 6 - NB ^ 6) % 223 ≠ 0 := by decide +kernel

/- ### Ideals -/

/-- If the class number is prime to `n` and `(a) (k) = (l) ^ n` with `(a), (k)` coprime, then `a` is a
unit times an `n`-th power. -/
lemma key_ideal {R : Type*} [CommRing R] [IsDedekindDomain R] [Fintype (ClassGroup R)] (n : ℕ)
    (h : Nat.Coprime n (Fintype.card (ClassGroup R))) (l a k x y : R)
    (h1 : a * k = l ^ n) (h2 : k * x + a * y = 1) :
    ∃ (b : R) (u : Rˣ), a = u * b ^ n := by
  obtain ⟨I, hI⟩ := exists_eq_pow_of_mul_eq_pow_of_coprime
    ((Ideal.isCoprime_span_singleton_iff _ _).2 ⟨y, x, by linear_combination h2⟩)
    (by rw [Ideal.span_singleton_mul_span_singleton, h1, Ideal.span_singleton_pow] :
      Ideal.span {a} * Ideal.span {k} = Ideal.span {l} ^ n)
  obtain ⟨b, rfl⟩ := (Ideal.IsPrincipal.of_isPrincipal_pow_of_coprime h ⟨⟨a, hI.symm⟩⟩).principal
  rw [Ideal.submodule_span_eq, Ideal.span_singleton_pow,
    Ideal.span_singleton_eq_span_singleton] at hI
  obtain ⟨u, hu⟩ := hI.symm
  exact ⟨b, u, by rw [← hu, mul_comm]⟩

/- ### The cyclotomic ring -/

section Cyc

variable {K : Type*} [Field K] [NumberField K] [IsCyclotomicExtension {37} ℚ K] {ζ : K}

/-- Ring homomorphisms out of `ℤ[ζ]` are given by roots of the 37-th cyclotomic polynomial. -/
lemma exists_hom (hζ : IsPrimitiveRoot ζ 37) {S : Type*} [CommRing S] (y : S)
    (hy : ∑ i ∈ Finset.range 37, y ^ i = 0) : ∃ f : 𝓞 K →+* S, f hζ.toInteger = y := by
  have : Fact (Nat.Prime 37) := ⟨by norm_num⟩
  have hmin : minpoly ℤ hζ.integralPowerBasis.gen = Polynomial.cyclotomic 37 ℤ := by
    rw [hζ.integralPowerBasis_gen, Polynomial.cyclotomic_eq_minpoly hζ (by norm_num)]
    exact (minpoly.algebraMap_eq RingOfIntegers.coe_injective hζ.toInteger).symm
  have h0 : Polynomial.aeval y (minpoly ℤ hζ.integralPowerBasis.gen) = 0 := by
    rw [hmin, Polynomial.cyclotomic_prime]
    simpa using hy
  refine ⟨(hζ.integralPowerBasis.lift y h0 : 𝓞 K →ₐ[ℤ] S), ?_⟩
  have h := hζ.integralPowerBasis.lift_gen y h0
  rw [hζ.integralPowerBasis_gen] at h
  exact h

/-- An endomorphism of `ℤ[ζ]` sending `ζ` to `ζ⁻¹` is complex conjugation in every embedding. -/
lemma conj_compat (hζ : IsPrimitiveRoot ζ 37) (c : 𝓞 K →+* 𝓞 K)
    (hc : c hζ.toInteger = hζ.toInteger ^ 36) (τ : K →+* ℂ) (v : 𝓞 K) :
    τ (algebraMap (𝓞 K) K (c v)) = (starRingEnd ℂ) (τ (algebraMap (𝓞 K) K v)) := by
  have hz : τ ζ ^ 37 = 1 := by rw [← map_pow, hζ.pow_eq_one, map_one]
  have hn : ‖τ ζ‖ = 1 := Complex.norm_eq_one_of_pow_eq_one hz (by norm_num)
  have hne : τ ζ ≠ 0 := by
    intro h
    rw [h, norm_zero] at hn
    exact zero_ne_one hn
  have h1 : τ ζ * (starRingEnd ℂ) (τ ζ) = 1 := by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, hn]
    simp
  have hgen : τ ζ ^ 36 = (starRingEnd ℂ) (τ ζ) := by
    apply mul_left_cancel₀ hne
    rw [h1, ← pow_succ', hz]
  have key : ((τ.comp (algebraMap (𝓞 K) K)).comp c).toIntAlgHom =
      ((starRingEnd ℂ).comp (τ.comp (algebraMap (𝓞 K) K))).toIntAlgHom := by
    apply hζ.integralPowerBasis.algHom_ext
    rw [hζ.integralPowerBasis_gen]
    change τ (algebraMap (𝓞 K) K (c hζ.toInteger)) =
      (starRingEnd ℂ) (τ (algebraMap (𝓞 K) K hζ.toInteger))
    rw [hc, map_pow, map_pow]
    exact hgen
  exact DFunLike.congr_fun key v

/-- Kummer's lemma on units, in the weak form needed here. -/
lemma unit_lemma (hζ : IsPrimitiveRoot ζ 37) (c : 𝓞 K →+* 𝓞 K)
    (hc : c hζ.toInteger = hζ.toInteger ^ 36) (u : (𝓞 K)ˣ) :
    ∃ (e : 𝓞 K) (m : ℕ), (e = 1 ∨ e = -1) ∧ (u : 𝓞 K) = e * hζ.toInteger ^ m * c u := by
  have hcu : c (u : 𝓞 K) * c ((u⁻¹ : (𝓞 K)ˣ) : 𝓞 K) = 1 := by
    rw [← map_mul, Units.mul_inv, map_one]
  obtain ⟨w, hw⟩ : ∃ w : 𝓞 K, w = u * c ((u⁻¹ : (𝓞 K)ˣ) : 𝓞 K) := ⟨_, rfl⟩
  have hu : (u : 𝓞 K) = w * c u := by
    rw [hw, mul_assoc, mul_comm (c _) (c _), hcu, mul_one]
  have hnorm : ∀ τ : K →+* ℂ, ‖τ (algebraMap (𝓞 K) K w)‖ = 1 := by
    intro τ
    rw [hw, map_mul, map_mul, norm_mul, conj_compat hζ c hc τ, RCLike.norm_conj, ← norm_mul,
      ← map_mul, ← map_mul, Units.mul_inv, map_one, map_one, norm_one]
  obtain ⟨n, hn, hpow⟩ := NumberField.Embeddings.pow_eq_one_of_norm_eq_one K ℂ
    (RingOfIntegers.isIntegral_coe w) hnorm
  have hfin : IsOfFinOrder (algebraMap (𝓞 K) K w) := isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, hpow⟩
  obtain ⟨r, -, hr⟩ := hζ.exists_pow_or_neg_mul_pow_of_isOfFinOrder (by decide) hfin
  rcases hr with hr | hr
  · refine ⟨1, r, Or.inl rfl, ?_⟩
    have hwr : w = hζ.toInteger ^ r := RingOfIntegers.coe_injective (by rw [hr, map_pow]; rfl)
    rw [one_mul, ← hwr]
    exact hu
  · refine ⟨-1, r, Or.inr rfl, ?_⟩
    have hwr : w = -hζ.toInteger ^ r :=
      RingOfIntegers.coe_injective (by rw [hr, map_neg, map_pow]; rfl)
    rw [neg_one_mul, ← hwr]
    exact hu

end Cyc

/- ### The final computation in `ZMod 223` -/

lemma final_step [Fact (Nat.Prime 223)] (U2 U4 b1 b2 b3 b4 t e A B : ZMod 223)
    (he : e = 1 ∨ e = -1)
    (hA : A = (e * t ^ 2 * U4) * b3 ^ 37 * (U2 * b2 ^ 37) ^ 2)
    (hB : B = U4 * b4 ^ 37 * (e * t * U2 * b1 ^ 37) ^ 2) (hA0 : A ≠ 0) (hB0 : B ≠ 0) :
    A ^ 6 = B ^ 6 := by
  have he2 : e ^ 2 = 1 := by rcases he with rfl | rfl <;> norm_num
  have hX0 : b4 * b1 ^ 2 ≠ 0 := by
    intro h
    apply hB0
    rw [hB]
    linear_combination (U4 * b4 ^ 36 * e ^ 2 * t ^ 2 * U2 ^ 2 * (b1 ^ 2) ^ 36) * h
  have hY0 : b3 * b2 ^ 2 ≠ 0 := by
    intro h
    apply hA0
    rw [hA]
    linear_combination (e * t ^ 2 * U4 * b3 ^ 36 * U2 ^ 2 * (b2 ^ 2) ^ 36) * h
  have hX : (b4 * b1 ^ 2) ^ 222 = 1 := ZMod.pow_card_sub_one_eq_one hX0
  have hY : (b3 * b2 ^ 2) ^ 222 = 1 := ZMod.pow_card_sub_one_eq_one hY0
  have hA6 : A ^ 6 = (e ^ 2) ^ 3 * (t ^ 2 * U4 * U2 ^ 2) ^ 6 * (b3 * b2 ^ 2) ^ 222 := by
    rw [hA]
    ring
  have hB6 : B ^ 6 = (e ^ 2) ^ 6 * (t ^ 2 * U4 * U2 ^ 2) ^ 6 * (b4 * b1 ^ 2) ^ 222 := by
    rw [hB]
    ring
  rw [hA6, hB6, he2, hX, hY, one_pow, one_pow]

theorem main {K : Type*} [Field K] [NumberField K] [IsCyclotomicExtension {37} ℚ K]
    [Fintype (ClassGroup (𝓞 K))] : ¬ Nat.Coprime 37 (Fintype.card (ClassGroup (𝓞 K))) := by
  intro hcop
  have : Fact (Nat.Prime 223) := ⟨by norm_num⟩
  have hζK := IsCyclotomicExtension.zeta_spec 37 ℚ K
  obtain ⟨ζ, hζdef⟩ : ∃ ζ : 𝓞 K, ζ = hζK.toInteger := ⟨_, rfl⟩
  have hζR : IsPrimitiveRoot ζ 37 := hζdef ▸ hζK.toInteger_isPrimitiveRoot
  have hsum : ∀ j : ℕ, Nat.Coprime j 37 → ∑ i ∈ Finset.range 37, (ζ ^ j) ^ i = 0 :=
    fun j hj => (hζR.pow_of_coprime j hj).geom_sum_eq_zero (by norm_num)
  have hphi : ev ζ phi = 0 := by
    rw [ev_phi]
    exact hζR.geom_sum_eq_zero (by norm_num)
  -- the three ring homomorphisms
  obtain ⟨s, hs⟩ := exists_hom hζK (ζ ^ 2) (hsum 2 (by decide))
  obtain ⟨c, hc⟩ := exists_hom hζK (ζ ^ 36) (hsum 36 (by decide))
  obtain ⟨r, hr⟩ : ∃ r : ℤ, r = 2 := ⟨2, rfl⟩
  obtain ⟨φ, hφ⟩ := exists_hom hζK ((r : ℤ) : ZMod 223) (by
    rw [← ev_phi, ev_cast, hr, cert3, ZMod.intCast_zmod_eq_zero_iff_dvd]
    exact ⟨616318177, by norm_num⟩)
  rw [← hζdef] at hs hc hφ
  -- the ideal certificate
  have h1 : ev ζ al * ev ζ k1 = (149 : 𝓞 K) ^ 37 := by
    have h := congrArg (ev ζ) cert1
    rw [ev_pmul, ev_padd, q, ev_pmul, hphi] at h
    rw [h]
    simp only [ev, mul_zero, add_zero, zero_mul, Int.cast_pow, Int.cast_ofNat]
  have h2 : ev ζ k1 * ev ζ xl + ev ζ al * ev ζ yl = 1 := by
    have h := congrArg (ev ζ) cert2
    rw [ev_padd, ev_pmul, ev_pmul, ev_padd, q, ev_pmul, hphi] at h
    rw [h]
    simp only [ev, mul_zero, add_zero, zero_mul, Int.cast_one]
  obtain ⟨b, u, hab⟩ := key_ideal 37 hcop (149 : 𝓞 K) (ev ζ al) (ev ζ k1) (ev ζ xl) (ev ζ yl)
    h1 h2
  obtain ⟨e, m, he, hu⟩ := unit_lemma hζK c (by rw [← hζdef]; exact hc) u
  rw [← hζdef] at hu
  -- values of the four conjugates of `α` in `ZMod 223`
  have hval : ∀ (ψ : 𝓞 K →+* ZMod 223) (q : ℤ), ψ ζ = (q : ZMod 223) →
      ψ (ev ζ al) = ((evZ q al : ℤ) : ZMod 223) := by
    intro ψ q hq
    rw [map_ev, hq, ev_cast]
  have v1 : φ (ev ζ al) = ((evZ r al : ℤ) : ZMod 223) := hval φ r hφ
  have v2 : φ (c (ev ζ al)) = ((evZ (r ^ 36) al : ℤ) : ZMod 223) :=
    hval (φ.comp c) (r ^ 36) (by simp [hc, hφ])
  have v3 : φ (s (ev ζ al)) = ((evZ (r ^ 2) al : ℤ) : ZMod 223) :=
    hval (φ.comp s) (r ^ 2) (by simp [hs, hφ])
  have v4 : φ (s (c (ev ζ al))) = ((evZ ((r ^ 2) ^ 36) al : ℤ) : ZMod 223) :=
    hval ((φ.comp s).comp c) ((r ^ 2) ^ 36) (by simp [hs, hc, hφ])
  -- the unit relation in `ZMod 223`
  have hE : φ e = 1 ∨ φ e = -1 := by rcases he with rfl | rfl <;> simp
  have hsE : φ (s e) = φ e := by rcases he with rfl | rfl <;> simp
  have hU1 : φ u = φ e * (r : ZMod 223) ^ m * φ (c u) := by
    have h := congrArg φ hu
    rw [map_mul, map_mul, map_pow, hφ] at h
    exact h
  have hU3 : φ (s u) = φ e * ((r : ZMod 223) ^ m) ^ 2 * φ (s (c u)) := by
    have h := congrArg (fun z => φ (s z)) hu
    simp only [map_mul, map_pow, hs, hφ, hsE] at h
    rw [h]
    ring
  have hA : φ (s (ev ζ al)) * φ (c (ev ζ al)) ^ 2 =
      (φ e * ((r : ZMod 223) ^ m) ^ 2 * φ (s (c u))) * φ (s b) ^ 37 *
        (φ (c u) * φ (c b) ^ 37) ^ 2 := by
    rw [← hU3]
    conv_lhs => rw [hab]
    simp only [map_mul, map_pow]
  have hB : φ (s (c (ev ζ al))) * φ (ev ζ al) ^ 2 =
      φ (s (c u)) * φ (s (c b)) ^ 37 *
        (φ e * (r : ZMod 223) ^ m * φ (c u) * φ b ^ 37) ^ 2 := by
    rw [← hU1]
    conv_lhs => rw [hab]
    simp only [map_mul, map_pow]
  -- conclusion
  obtain ⟨c1, c2, c3⟩ := cert4
  rw [v3, v2] at hA
  rw [v4, v1] at hB
  subst hr
  have hNA : ((NA : ℤ) : ZMod 223) =
      ((evZ (2 ^ 2) al : ℤ) : ZMod 223) * ((evZ (2 ^ 36) al : ℤ) : ZMod 223) ^ 2 := by
    rw [NA, Int.cast_mul, Int.cast_pow]
  have hNB : ((NB : ℤ) : ZMod 223) =
      ((evZ ((2 ^ 2) ^ 36) al : ℤ) : ZMod 223) * ((evZ 2 al : ℤ) : ZMod 223) ^ 2 := by
    rw [NB, Int.cast_mul, Int.cast_pow]
  have hA' := hNA.trans hA
  have hB' := hNB.trans hB
  have hA0 : ((NA : ℤ) : ZMod 223) ≠ 0 := by
    rw [Ne, ZMod.intCast_zmod_eq_zero_iff_dvd]
    exact fun h => c1 (Int.emod_eq_zero_of_dvd h)
  have hB0 : ((NB : ℤ) : ZMod 223) ≠ 0 := by
    rw [Ne, ZMod.intCast_zmod_eq_zero_iff_dvd]
    exact fun h => c2 (Int.emod_eq_zero_of_dvd h)
  have hfin := final_step _ _ _ _ _ _ _ _ _ _ hE hA' hB' hA0 hB0
  apply c3
  apply Int.emod_eq_zero_of_dvd
  have h6 : (((NA ^ 6 - NB ^ 6 : ℤ)) : ZMod 223) = 0 := by
    rw [Int.cast_sub, Int.cast_pow, Int.cast_pow, hfin, sub_self]
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ 223).mp h6

end OMA.Irr37

theorem OMA.solution : type_of% @RegularPrimes.not_isRegularPrime_37 := by
  intro h
  have inst : IsCyclotomicExtension {37} ℚ (CyclotomicField 37 ℚ) :=
    CyclotomicField.instIsCyclotomicExtensionSingletonNatSetOfCharZero 37 ℚ
  exact OMA.Irr37.main h
