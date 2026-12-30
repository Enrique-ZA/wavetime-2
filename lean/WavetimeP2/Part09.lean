import Mathlib

/-!
# Wavetime Paper 2 — Part 09

Shared-strand spatial nonlocality versus local wave propagation.

The module formalizes:

1. a conserved shared-strand charge with a zero-tick, distance-independent update;
2. the two-knot shared-strand singlet and its non-separability;
3. the shared-strand singlet distribution, exact anti-correlation, and
   no-signaling marginals;
4. the finite local-hidden-variable CHSH bound, the exact shared-strand
   violation at canonical angles, and the universal Tsirelson bound;
5. the bundled distinction between local wave propagation and nonlocal shared
   strand updates.
-/

namespace WavetimeP2
open scoped BigOperators

/-! ## 1. Shared-strand zero-tick spatial constraint -/

/-- Conservation of the total shared-strand charge split across two endpoints. -/
def strandConserved (qA qB Qtot : ℤ) : Prop :=
  qA + qB = Qtot

/-- A zero-tick shared-strand update shifting endpoint A by `Δ` and
instantaneously compensating endpoint B. -/
def strandUpdateA (qA qB Δ : ℤ) : ℤ × ℤ :=
  (qA + Δ, qB - Δ)

/-- A patch-local zero-tick update leaves the distant endpoint unchanged. -/
def localZeroTickUpdateA (qA qB Δ : ℤ) : ℤ × ℤ :=
  (qA + Δ, qB)

/-- The shared-strand update preserves the conserved charge, changes endpoint B
by `-Δ` in zero ticks, and changes it strictly whenever `Δ ≠ 0`. -/
theorem sharedStrand_zeroTick_update (qA qB Qtot Δ : ℤ)
    (h : strandConserved qA qB Qtot) :
    strandConserved (strandUpdateA qA qB Δ).1 (strandUpdateA qA qB Δ).2 Qtot ∧
      (strandUpdateA qA qB Δ).2 = qB - Δ ∧
      (Δ ≠ 0 → (strandUpdateA qA qB Δ).2 ≠ qB) := by
  unfold strandConserved at h ⊢
  unfold strandUpdateA at ⊢
  constructor
  · omega
  · constructor
    · rfl
    · intro hΔ hEq
      apply hΔ
      omega

/-- The zero-tick endpoint update is independent of the spatial separation
`D : ℕ`. -/
theorem sharedStrand_distance_independent (D : ℕ) (qA qB Qtot Δ : ℤ)
    (h : strandConserved qA qB Qtot) :
    strandConserved (strandUpdateA qA qB Δ).1 (strandUpdateA qA qB Δ).2 Qtot ∧
      (strandUpdateA qA qB Δ).2 = qB - Δ := by
  unfold strandConserved at h ⊢
  unfold strandUpdateA at ⊢
  constructor
  · omega
  · rfl

/-- No patch-local zero-tick update that leaves `qB` unchanged at positive
spatial separation `D ≥ 1` can preserve the strand invariant under a nonzero
shift at `A`. -/
theorem sharedStrand_incompat_with_zeroTick_local (D : ℕ) (_hD : 1 ≤ D)
    (qA qB Qtot Δ : ℤ) (hcons : strandConserved qA qB Qtot) (hΔ : Δ ≠ 0) :
    ¬ strandConserved
      (localZeroTickUpdateA qA qB Δ).1
      (localZeroTickUpdateA qA qB Δ).2
      Qtot := by
  intro hnew
  unfold strandConserved at hcons hnew
  unfold localZeroTickUpdateA at hnew
  omega

/-! ## 2. Non-separability of the shared-strand singlet -/

/-- The integer two-knot singlet amplitude table. -/
def singletState (i j : Fin 2) : ℤ :=
  if i = (0 : Fin 2) ∧ j = (1 : Fin 2) then 1
  else if i = (1 : Fin 2) ∧ j = (0 : Fin 2) then -1
  else 0

/-- Real form of the singlet amplitude table. -/
def singletStateR (i j : Fin 2) : ℝ :=
  (singletState i j : ℝ)

/-- A two-knot state is a product state if its amplitude factorizes. -/
def isProductState (ψ : Fin 2 → Fin 2 → ℝ) : Prop :=
  ∃ (u v : Fin 2 → ℝ), ∀ i j, ψ i j = u i * v j

/-- Every product state has zero determinant. -/
theorem productState_det_zero {ψ : Fin 2 → Fin 2 → ℝ}
    (h : isProductState ψ) :
    ψ 0 0 * ψ 1 1 - ψ 0 1 * ψ 1 0 = 0 := by
  rcases h with ⟨u, v, huv⟩
  rw [huv 0 0, huv 1 1, huv 0 1, huv 1 0]
  ring

/-- The shared-strand singlet is not a product state. -/
theorem singlet_not_productState : ¬ isProductState singletStateR := by
  intro h
  have hdet := productState_det_zero h
  norm_num [singletStateR, singletState] at hdet

/-! ## 3. Shared-strand joint distribution, anti-correlation, no-signaling -/

/-- Encoded spin values: `true ↦ +1`, `false ↦ -1`. -/
def spinSign : Bool → ℝ :=
  fun b => if b then 1 else -1

/-- Shared-strand singlet measurement probability at relative orientation
difference `θA - θB`. -/
noncomputable def strandProb (θA θB : ℝ) (a b : Bool) : ℝ :=
  (1 - spinSign a * spinSign b * Real.cos (θA - θB)) / 4

/-- Shared-strand correlation function. -/
noncomputable def strandCorr (θA θB : ℝ) : ℝ :=
  ∑ a : Bool, ∑ b : Bool, spinSign a * spinSign b * strandProb θA θB a b

/-- Marginal probability for endpoint B. -/
noncomputable def strandMarginalB (θA θB : ℝ) (b : Bool) : ℝ :=
  ∑ a : Bool, strandProb θA θB a b

/-- Marginal probability for endpoint A. -/
noncomputable def strandMarginalA (θA θB : ℝ) (a : Bool) : ℝ :=
  ∑ b : Bool, strandProb θA θB a b

theorem strandProb_nonneg (θA θB : ℝ) (a b : Bool) :
    0 ≤ strandProb θA θB a b := by
  have hcos : -1 ≤ Real.cos (θA - θB) := Real.neg_one_le_cos _
  have hcosle : Real.cos (θA - θB) ≤ 1 := Real.cos_le_one _
  cases a <;> cases b <;> simp [strandProb, spinSign] <;> nlinarith

theorem strandProb_sum_one (θA θB : ℝ) :
    (∑ a : Bool, ∑ b : Bool, strandProb θA θB a b) = 1 := by
  simp [strandProb, spinSign]
  ring

theorem strandCorr_eq_neg_cos (θA θB : ℝ) :
    strandCorr θA θB = -Real.cos (θA - θB) := by
  unfold strandCorr
  simp [strandProb, spinSign]
  ring

theorem strandProb_matched_anticorrelated (θ : ℝ) :
    strandProb θ θ true true = 0 ∧
      strandProb θ θ false false = 0 ∧
      strandProb θ θ true false = 1 / 2 ∧
      strandProb θ θ false true = 1 / 2 := by
  simp [strandProb, spinSign]
  norm_num

theorem strand_no_signaling_B (θA θB : ℝ) (b : Bool) :
    strandMarginalB θA θB b = 1 / 2 := by
  cases b <;> simp [strandMarginalB, strandProb, spinSign] <;> ring

theorem strand_no_signaling_A (θA θB : ℝ) (a : Bool) :
    strandMarginalA θA θB a = 1 / 2 := by
  cases a <;> simp [strandMarginalA, strandProb, spinSign] <;> ring

/-! ## 4. CHSH bound, shared-strand violation, Tsirelson bound -/

/-- The CHSH linear combination of four correlation values. -/
def chshCombo (E : ℝ → ℝ → ℝ) (a a' b b' : ℝ) : ℝ :=
  E a b + E a b' + E a' b - E a' b'

theorem chsh_det_local_bound (A0 A1 B0 B1 : ℝ)
    (hA0 : |A0| ≤ 1) (hA1 : |A1| ≤ 1)
    (hB0 : |B0| ≤ 1) (hB1 : |B1| ≤ 1) :
    |A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1| ≤ 2 := by
  have hB0' := abs_le.mp hB0
  have hB1' := abs_le.mp hB1
  have hB0sq : B0 ^ 2 ≤ 1 := by nlinarith [hB0'.1, hB0'.2, sq_nonneg B0]
  have hB1sq : B1 ^ 2 ≤ 1 := by nlinarith [hB1'.1, hB1'.2, sq_nonneg B1]
  have hprod : 0 ≤ (1 - B0 ^ 2) * (1 - B1 ^ 2) := by positivity
  have h1nonneg : 0 ≤ 1 + B0 * B1 := by nlinarith [hB0sq, hB1sq, sq_nonneg (B0 + B1)]
  have h1sq : (B0 + B1) ^ 2 ≤ (1 + B0 * B1) ^ 2 := by
    have hid : (1 + B0 * B1) ^ 2 - (B0 + B1) ^ 2 = (1 - B0 ^ 2) * (1 - B1 ^ 2) := by ring
    linarith
  have h1 : |B0 + B1| ≤ 1 + B0 * B1 := abs_le_of_sq_le_sq h1sq h1nonneg
  have h2nonneg : 0 ≤ 1 - B0 * B1 := by nlinarith [hB0sq, hB1sq, sq_nonneg (B0 - B1)]
  have h2sq : (B0 - B1) ^ 2 ≤ (1 - B0 * B1) ^ 2 := by
    have hid : (1 - B0 * B1) ^ 2 - (B0 - B1) ^ 2 = (1 - B0 ^ 2) * (1 - B1 ^ 2) := by ring
    linarith
  have h2 : |B0 - B1| ≤ 1 - B0 * B1 := abs_le_of_sq_le_sq h2sq h2nonneg
  have hsum : |B0 + B1| + |B0 - B1| ≤ 2 := by linarith
  have h1' : |A0 * (B0 + B1)| ≤ |B0 + B1| := by
    rw [abs_mul]
    exact mul_le_of_le_one_left (abs_nonneg (B0 + B1)) hA0
  have h2' : |A1 * (B0 - B1)| ≤ |B0 - B1| := by
    rw [abs_mul]
    exact mul_le_of_le_one_left (abs_nonneg (B0 - B1)) hA1
  have hsplit : A0 * B0 + A0 * B1 + A1 * B0 - A1 * B1
      = A0 * (B0 + B1) + A1 * (B0 - B1) := by ring
  rw [hsplit]
  calc
    |A0 * (B0 + B1) + A1 * (B0 - B1)|
        ≤ |A0 * (B0 + B1)| + |A1 * (B0 - B1)| := abs_add_le _ _
    _ ≤ |B0 + B1| + |B0 - B1| := add_le_add h1' h2'
    _ ≤ 2 := hsum

theorem chsh_lhv_mixture_bound {Λ : Type*} [Fintype Λ]
    (w : Λ → ℝ) (A B : ℝ → Λ → ℝ)
    (hw0 : ∀ l, 0 ≤ w l) (hw1 : ∑ l, w l = 1)
    (hA : ∀ x l, |A x l| ≤ 1) (hB : ∀ y l, |B y l| ≤ 1)
    (a a' b b' : ℝ) :
    |chshCombo (fun x y => ∑ l, w l * A x l * B y l) a a' b b'| ≤ 2 := by
  let C : Λ → ℝ := fun l =>
    A a l * B b l + A a l * B b' l + A a' l * B b l - A a' l * B b' l
  have hcombo : chshCombo (fun x y => ∑ l, w l * A x l * B y l) a a' b b'
      = ∑ l, w l * C l := by
    simp only [chshCombo]
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro l _
    simp only [C]
    ring
  have hbound : |∑ l, w l * C l| ≤ ∑ l, |w l * C l| := Finset.abs_sum_le_sum_abs _ _
  have hterm : ∀ l, |w l * C l| ≤ 2 * w l := by
    intro l
    have hl := chsh_det_local_bound (A a l) (A a' l) (B b l) (B b' l)
      (hA a l) (hA a' l) (hB b l) (hB b' l)
    rw [abs_mul, abs_of_nonneg (hw0 l)]
    have := mul_le_mul_of_nonneg_left hl (hw0 l)
    linarith
  have hsum : ∑ l, |w l * C l| ≤ ∑ l, 2 * w l := Finset.sum_le_sum (fun l _ => hterm l)
  have hsum2 : ∑ l, 2 * w l = 2 := by
    rw [← Finset.mul_sum, hw1]
    ring
  rw [hcombo]
  exact hbound.trans (hsum.trans (le_of_eq hsum2))

theorem chsh_strand_value :
    chshCombo strandCorr 0 (Real.pi / 2) (Real.pi / 4) (-(Real.pi / 4)) =
      -2 * Real.sqrt 2 := by
  rw [chshCombo]
  rw [strandCorr_eq_neg_cos (0) (Real.pi / 4),
      strandCorr_eq_neg_cos (0) (-(Real.pi / 4)),
      strandCorr_eq_neg_cos (Real.pi / 2) (Real.pi / 4),
      strandCorr_eq_neg_cos (Real.pi / 2) (-(Real.pi / 4))]
  have h1 : Real.cos (0 - Real.pi / 4) = Real.sqrt 2 / 2 := by
    rw [zero_sub, Real.cos_neg, Real.cos_pi_div_four]
  have h2 : Real.cos (0 - -(Real.pi / 4)) = Real.sqrt 2 / 2 := by
    rw [zero_sub, neg_neg, Real.cos_pi_div_four]
  have h3 : Real.cos (Real.pi / 2 - Real.pi / 4) = Real.sqrt 2 / 2 := by
    have harg : Real.pi / 2 - Real.pi / 4 = Real.pi / 4 := by ring
    rw [harg, Real.cos_pi_div_four]
  have h4 : Real.cos (Real.pi / 2 - -(Real.pi / 4)) = -(Real.sqrt 2 / 2) := by
    have harg : Real.pi / 2 - -(Real.pi / 4) = Real.pi - Real.pi / 4 := by ring
    rw [harg, Real.cos_pi_sub, Real.cos_pi_div_four]
  rw [h1, h2, h3, h4]
  ring

theorem chsh_strand_violates_bell :
    |chshCombo strandCorr 0 (Real.pi / 2) (Real.pi / 4) (-(Real.pi / 4))| =
        2 * Real.sqrt 2 ∧
      2 < 2 * Real.sqrt 2 := by
  rw [chsh_strand_value]
  constructor
  · rw [show (-2 * Real.sqrt 2) = -(2 * Real.sqrt 2) by ring,
      abs_neg, abs_of_nonneg (by positivity)]
  · have hsqrt : (1 : ℝ) < Real.sqrt 2 := by
      have hsq : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
      nlinarith [Real.sqrt_nonneg 2, sq_nonneg (Real.sqrt 2 - 1)]
    linarith

theorem strand_not_lhv {Λ : Type*} [Fintype Λ]
    (w : Λ → ℝ) (A B : ℝ → Λ → ℝ)
    (hw0 : ∀ l, 0 ≤ w l) (hw1 : ∑ l, w l = 1)
    (hA : ∀ x l, |A x l| ≤ 1) (hB : ∀ y l, |B y l| ≤ 1)
    (hrep : ∀ x y, strandCorr x y = ∑ l, w l * A x l * B y l) : False := by
  have hbound := chsh_lhv_mixture_bound w A B hw0 hw1 hA hB
    0 (Real.pi / 2) (Real.pi / 4) (-(Real.pi / 4))
  have hviol := chsh_strand_violates_bell.1
  have hrep_combo :
      chshCombo strandCorr 0 (Real.pi / 2) (Real.pi / 4) (-(Real.pi / 4)) =
        chshCombo (fun x y => ∑ l, w l * A x l * B y l)
          0 (Real.pi / 2) (Real.pi / 4) (-(Real.pi / 4)) := by
    simp [chshCombo, hrep]
  rw [← hrep_combo, hviol] at hbound
  have hlt := chsh_strand_violates_bell.2
  linarith

/-! ## 5. Universal Tsirelson bound -/

private lemma sqrt_sum_le_two_sqrt_two (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : x + y = 4) :
    Real.sqrt x + Real.sqrt y ≤ 2 * Real.sqrt 2 := by
  have hx' : (Real.sqrt x) ^ 2 = x := Real.sq_sqrt hx
  have hy' : (Real.sqrt y) ^ 2 = y := Real.sq_sqrt hy
  have hsq : (Real.sqrt x + Real.sqrt y) ^ 2 ≤ (2 * Real.sqrt 2) ^ 2 := by
    have hprod : Real.sqrt x * Real.sqrt y ≤ 2 := by
      nlinarith [sq_nonneg (Real.sqrt x - Real.sqrt y), hx', hy', h]
    have htwosq : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    nlinarith [hx', hy', hprod, h, htwosq]
  have hnn : 0 ≤ 2 * Real.sqrt 2 := by positivity
  exact le_of_sq_le_sq hsq hnn

private lemma abs_dot_le_sqrt (a0 a1 b0 b1 : ℝ) (ha : a0 ^ 2 + a1 ^ 2 = 1) :
    |a0 * b0 + a1 * b1| ≤ Real.sqrt (b0 ^ 2 + b1 ^ 2) := by
  have hsq : (a0 * b0 + a1 * b1) ^ 2 ≤ b0 ^ 2 + b1 ^ 2 := by
    have hid : b0 ^ 2 + b1 ^ 2 - (a0 * b0 + a1 * b1) ^ 2 =
        (a0 * b1 - a1 * b0) ^ 2 := by
      rw [show b0 ^ 2 + b1 ^ 2 =
          (a0 ^ 2 + a1 ^ 2) * (b0 ^ 2 + b1 ^ 2) by rw [ha]; ring]
      ring
    nlinarith [sq_nonneg (a0 * b1 - a1 * b0)]
  have hnn : 0 ≤ Real.sqrt (b0 ^ 2 + b1 ^ 2) := Real.sqrt_nonneg _
  have hsq2 : (a0 * b0 + a1 * b1) ^ 2 ≤ (Real.sqrt (b0 ^ 2 + b1 ^ 2)) ^ 2 := by
    rw [Real.sq_sqrt (by positivity)]
    exact hsq
  exact abs_le_of_sq_le_sq hsq2 hnn

theorem chsh_strand_tsirelson_bound (θA θA' θB θB' : ℝ) :
    |chshCombo strandCorr θA θA' θB θB'| ≤ 2 * Real.sqrt 2 := by
  have hrewrite : chshCombo strandCorr θA θA' θB θB'
      = -( (Real.cos θA * Real.cos θB + Real.sin θA * Real.sin θB)
        + (Real.cos θA * Real.cos θB' + Real.sin θA * Real.sin θB')
        + (Real.cos θA' * Real.cos θB + Real.sin θA' * Real.sin θB)
        - (Real.cos θA' * Real.cos θB' + Real.sin θA' * Real.sin θB')) := by
    rw [chshCombo]
    rw [strandCorr_eq_neg_cos θA θB, strandCorr_eq_neg_cos θA θB',
        strandCorr_eq_neg_cos θA' θB, strandCorr_eq_neg_cos θA' θB']
    rw [Real.cos_sub θA θB, Real.cos_sub θA θB',
        Real.cos_sub θA' θB, Real.cos_sub θA' θB']
    ring
  rw [hrewrite]
  let u0 : ℝ := Real.cos θB + Real.cos θB'
  let u1 : ℝ := Real.sin θB + Real.sin θB'
  let v0 : ℝ := Real.cos θB - Real.cos θB'
  let v1 : ℝ := Real.sin θB - Real.sin θB'
  have hA : (Real.cos θA) ^ 2 + (Real.sin θA) ^ 2 = 1 := Real.cos_sq_add_sin_sq θA
  have hC : (Real.cos θA') ^ 2 + (Real.sin θA') ^ 2 = 1 := Real.cos_sq_add_sin_sq θA'
  have hB : Real.cos θB ^ 2 + Real.sin θB ^ 2 = 1 := Real.cos_sq_add_sin_sq θB
  have hB' : Real.cos θB' ^ 2 + Real.sin θB' ^ 2 = 1 := Real.cos_sq_add_sin_sq θB'
  have hdot1 : |Real.cos θA * u0 + Real.sin θA * u1| ≤
      Real.sqrt (u0 ^ 2 + u1 ^ 2) := abs_dot_le_sqrt _ _ _ _ hA
  have hdot2 : |Real.cos θA' * v0 + Real.sin θA' * v1| ≤
      Real.sqrt (v0 ^ 2 + v1 ^ 2) := abs_dot_le_sqrt _ _ _ _ hC
  have hXY : u0 ^ 2 + u1 ^ 2 + (v0 ^ 2 + v1 ^ 2) = 4 := by
    simp only [u0, u1, v0, v1]
    nlinarith [hB, hB']
  have hXu : 0 ≤ u0 ^ 2 + u1 ^ 2 := by positivity
  have hXv : 0 ≤ v0 ^ 2 + v1 ^ 2 := by positivity
  have hsqrt := sqrt_sum_le_two_sqrt_two
    (u0 ^ 2 + u1 ^ 2) (v0 ^ 2 + v1 ^ 2) hXu hXv hXY
  have hsplit : -( (Real.cos θA * Real.cos θB + Real.sin θA * Real.sin θB)
        + (Real.cos θA * Real.cos θB' + Real.sin θA * Real.sin θB')
        + (Real.cos θA' * Real.cos θB + Real.sin θA' * Real.sin θB)
        - (Real.cos θA' * Real.cos θB' + Real.sin θA' * Real.sin θB'))
      = -((Real.cos θA * u0 + Real.sin θA * u1) +
          (Real.cos θA' * v0 + Real.sin θA' * v1)) := by
    simp only [u0, u1, v0, v1]
    ring
  rw [hsplit, abs_neg]
  calc
    |(Real.cos θA * u0 + Real.sin θA * u1) +
        (Real.cos θA' * v0 + Real.sin θA' * v1)|
        ≤ |Real.cos θA * u0 + Real.sin θA * u1| +
            |Real.cos θA' * v0 + Real.sin θA' * v1| := abs_add_le _ _
    _ ≤ Real.sqrt (u0 ^ 2 + u1 ^ 2) + Real.sqrt (v0 ^ 2 + v1 ^ 2) :=
        add_le_add hdot1 hdot2
    _ ≤ 2 * Real.sqrt 2 := hsqrt

/-! ## 6. Bundled propagation-versus-nonlocality theorem -/

theorem wavetime_propagation_vs_strand_nonlocality :
    (∀ D : ℕ, 1 ≤ D → ∀ qA qB Qtot Δ : ℤ,
      strandConserved qA qB Qtot → Δ ≠ 0 →
        ¬ strandConserved
          (localZeroTickUpdateA qA qB Δ).1
          (localZeroTickUpdateA qA qB Δ).2
          Qtot) ∧
    ¬ isProductState singletStateR ∧
    (|chshCombo strandCorr 0 (Real.pi / 2) (Real.pi / 4) (-(Real.pi / 4))| =
        2 * Real.sqrt 2 ∧
      2 < 2 * Real.sqrt 2) ∧
    (∀ θA θA' θB θB' : ℝ,
      |chshCombo strandCorr θA θA' θB θB'| ≤ 2 * Real.sqrt 2) ∧
    (∀ θA θB : ℝ, ∀ a : Bool, strandMarginalA θA θB a = 1 / 2) ∧
    (∀ θA θB : ℝ, ∀ b : Bool, strandMarginalB θA θB b = 1 / 2) := by
  refine ⟨?_, singlet_not_productState, chsh_strand_violates_bell,
    chsh_strand_tsirelson_bound, strand_no_signaling_A, strand_no_signaling_B⟩
  intro D hD qA qB Qtot Δ hcons hΔ
  exact sharedStrand_incompat_with_zeroTick_local D hD qA qB Qtot Δ hcons hΔ

/-! ## 7. Double-slit complementarity and the delayed-choice quantum eraser -/

/-- Two-component $\ell^2$ norm squared. -/
noncomputable def normSq2 (u : Fin 2 → ℂ) : ℝ :=
  Complex.normSq (u 0) + Complex.normSq (u 1)

/-- Hermitian inner product on $\mathbb C^2$. -/
def inner2 (u v : Fin 2 → ℂ) : ℂ :=
  star (u 0) * v 0 + star (u 1) * v 1

/-- Normalized two-slit amplitude intensity with relative slit phase `φ`. -/
noncomputable def doubleSlitAmplitudeNormSq (d1 d2 : Fin 2 → ℂ) (φ : ℝ) : ℝ :=
  (Complex.normSq (d1 0 + Complex.exp (Complex.I * φ) * d2 0) +
    Complex.normSq (d1 1 + Complex.exp (Complex.I * φ) * d2 1)) / 4

/-- Screen interference probability `P = (1 + r cos(φ + α))/2` with strand
overlap `r` and detector phase `α`. -/
noncomputable def doubleSlitProb (r α φ : ℝ) : ℝ :=
  (1 + r * Real.cos (φ + α)) / 2

/-- Fringe visibility from maximum and minimum probabilities. -/
noncomputable def fringeVisibility (pmax pmin : ℝ) : ℝ :=
  (pmax - pmin) / (pmax + pmin)

/-- Path distinguishability `D = √(1 - r²)` from strand overlap `r`. -/
noncomputable def pathDistinguishability (r : ℝ) : ℝ :=
  Real.sqrt (1 - r ^ 2)

/-- Conditional screen probability in the eraser `+` sector. -/
noncomputable def eraserProbPlus (φ : ℝ) : ℝ :=
  (1 + Real.cos φ) / 2

/-- Conditional screen probability in the eraser `-` sector. -/
noncomputable def eraserProbMinus (φ : ℝ) : ℝ :=
  (1 - Real.cos φ) / 2

private lemma normSq_exp_I_mul (φ : ℝ) :
    Complex.normSq (Complex.exp (Complex.I * φ)) = 1 := by
  rw [show Complex.I * (φ : ℂ) = (φ : ℂ) * Complex.I by ring]
  rw [Complex.normSq_apply, Complex.exp_ofReal_mul_I_re,
    Complex.exp_ofReal_mul_I_im]
  simpa [pow_two] using Real.cos_sq_add_sin_sq φ

/-- A normalized shared-strand two-slit superposition has the interference
amplitude norm squared `(1 + Re(e^{iφ} ⟨d₁,d₂⟩))/2`. -/
theorem doubleSlit_from_strand_superposition (d1 d2 : Fin 2 → ℂ)
    (h1 : normSq2 d1 = 1) (h2 : normSq2 d2 = 1) (φ : ℝ) :
    doubleSlitAmplitudeNormSq d1 d2 φ =
      (1 + (Complex.exp (Complex.I * φ) * inner2 d1 d2).re) / 2 := by
  let e : ℂ := Complex.exp (Complex.I * φ)
  have he : Complex.normSq e = 1 := normSq_exp_I_mul φ
  have hre0 : (d1 0 * (starRingEnd ℂ) (e * d2 0)).re =
      (e * (star (d1 0) * d2 0)).re := by
    rw [← Complex.conj_re (d1 0 * (starRingEnd ℂ) (e * d2 0))]
    simp [e, mul_assoc, mul_comm]
  have hre1 : (d1 1 * (starRingEnd ℂ) (e * d2 1)).re =
      (e * (star (d1 1) * d2 1)).re := by
    rw [← Complex.conj_re (d1 1 * (starRingEnd ℂ) (e * d2 1))]
    simp [e, mul_assoc, mul_comm]
  have hnorm0 := Complex.normSq_add (d1 0) (e * d2 0)
  have hnorm1 := Complex.normSq_add (d1 1) (e * d2 1)
  unfold doubleSlitAmplitudeNormSq
  rw [hnorm0, hnorm1, Complex.normSq_mul, Complex.normSq_mul, he]
  simp only [normSq2] at h1 h2
  rw [hre0, hre1]
  have hinner : (e * inner2 d1 d2).re =
      (e * (star (d1 0) * d2 0)).re + (e * (star (d1 1) * d2 1)).re := by
    unfold inner2
    rw [mul_add, Complex.add_re]
  change (Complex.normSq (d1 0) + 1 * Complex.normSq (d2 0) +
      2 * (e * (star (d1 0) * d2 0)).re +
      (Complex.normSq (d1 1) + 1 * Complex.normSq (d2 1) +
      2 * (e * (star (d1 1) * d2 1)).re)) / 4 =
    (1 + (e * inner2 d1 d2).re) / 2
  rw [hinner]
  nlinarith [h1, h2]

/-- The interference probability is a probability when `0 ≤ r ≤ 1`. -/
theorem doubleSlitProb_bounds {r α φ : ℝ} (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    0 ≤ doubleSlitProb r α φ ∧ doubleSlitProb r α φ ≤ 1 := by
  have hcos_le := Real.cos_le_one (φ + α)
  have hcos_ge := Real.neg_one_le_cos (φ + α)
  unfold doubleSlitProb
  constructor <;> nlinarith

/-- Fringe visibility equals the shared-strand overlap `r`. -/
theorem doubleSlit_visibility_eq_overlap (r α : ℝ) :
    fringeVisibility (doubleSlitProb r α (-α))
      (doubleSlitProb r α (Real.pi - α)) = r := by
  unfold fringeVisibility doubleSlitProb
  have h1 : Real.cos (-α + α) = 1 := by rw [neg_add_cancel, Real.cos_zero]
  have h2 : Real.cos (Real.pi - α + α) = -1 := by
    rw [sub_add_cancel, Real.cos_pi]
  rw [h1, h2]
  field_simp
  ring

/-- Englert–Greenberger–Yasin duality `V² + D² = 1` from strand overlap. -/
theorem englert_visibility_distinguishability_duality {r α : ℝ}
    (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    (fringeVisibility (doubleSlitProb r α (-α))
        (doubleSlitProb r α (Real.pi - α))) ^ 2 +
      (pathDistinguishability r) ^ 2 = 1 := by
  rw [doubleSlit_visibility_eq_overlap]
  unfold pathDistinguishability
  have hnonneg : 0 ≤ 1 - r ^ 2 := by
    nlinarith [hr0, hr1, mul_nonneg (sub_nonneg.mpr hr1) (by linarith : 0 ≤ 1 + r)]
  rw [Real.sq_sqrt hnonneg]
  ring

/-- Wave and particle limits: `r = 1` is full interference, `r = 0` is full
which-path distinguishability. -/
theorem doubleSlit_wave_vs_particle_limits (α : ℝ) :
    (fringeVisibility (doubleSlitProb 1 0 0) (doubleSlitProb 1 0 Real.pi) = 1 ∧
      pathDistinguishability 1 = 0 ∧
      (∀ φ : ℝ, doubleSlitProb 1 0 φ = (1 + Real.cos φ) / 2)) ∧
    (fringeVisibility (doubleSlitProb 0 α (-α))
        (doubleSlitProb 0 α (Real.pi - α)) = 0 ∧
      pathDistinguishability 0 = 1 ∧
      (∀ φ : ℝ, doubleSlitProb 0 α φ = 1 / 2)) := by
  constructor
  · constructor
    · unfold fringeVisibility doubleSlitProb
      simp [Real.cos_pi]
    · constructor
      · unfold pathDistinguishability
        norm_num
      · intro φ
        unfold doubleSlitProb
        ring
  · constructor
    · rw [doubleSlit_visibility_eq_overlap (0) α]
    · constructor
      · unfold pathDistinguishability
        norm_num
      · intro φ
        unfold doubleSlitProb
        ring

/-- The complementary eraser sectors each recover full interference visibility. -/
theorem delayedChoice_eraser_fringe_recovery :
    fringeVisibility (eraserProbPlus 0) (eraserProbPlus Real.pi) = 1 ∧
      fringeVisibility (eraserProbMinus Real.pi) (eraserProbMinus 0) = 1 := by
  simp [fringeVisibility, eraserProbPlus, eraserProbMinus, Real.cos_pi]

/-- The unconditional eraser screen distribution is exactly flat. -/
theorem delayedChoice_unconditional_flat (φ : ℝ) :
    (1 / 2 : ℝ) * eraserProbPlus φ +
      (1 / 2 : ℝ) * eraserProbMinus φ = 1 / 2 := by
  unfold eraserProbPlus eraserProbMinus
  ring

/-- Bundled double-slit complementarity and delayed-choice eraser summary. -/
theorem wavetime_doubleSlit_eraser_summary :
    (∀ (r α : ℝ), 0 ≤ r → r ≤ 1 →
      (fringeVisibility (doubleSlitProb r α (-α))
          (doubleSlitProb r α (Real.pi - α))) ^ 2 +
        (pathDistinguishability r) ^ 2 = 1) ∧
    (∀ α : ℝ,
      (fringeVisibility (doubleSlitProb 1 0 0)
          (doubleSlitProb 1 0 Real.pi) = 1 ∧
        pathDistinguishability 1 = 0 ∧
        (∀ φ : ℝ, doubleSlitProb 1 0 φ = (1 + Real.cos φ) / 2)) ∧
      (fringeVisibility (doubleSlitProb 0 α (-α))
          (doubleSlitProb 0 α (Real.pi - α)) = 0 ∧
        pathDistinguishability 0 = 1 ∧
        (∀ φ : ℝ, doubleSlitProb 0 α φ = 1 / 2))) ∧
    (fringeVisibility (eraserProbPlus 0) (eraserProbPlus Real.pi) = 1 ∧
      fringeVisibility (eraserProbMinus Real.pi) (eraserProbMinus 0) = 1) ∧
    (∀ φ : ℝ, (1 / 2 : ℝ) * eraserProbPlus φ +
      (1 / 2 : ℝ) * eraserProbMinus φ = 1 / 2) := by
  refine ⟨?_, doubleSlit_wave_vs_particle_limits,
    delayedChoice_eraser_fringe_recovery, delayedChoice_unconditional_flat⟩
  intro r α hr0 hr1
  exact englert_visibility_distinguishability_duality hr0 hr1

/-! ## 7. Noisy Werner shared-strand states, entanglement swapping, and reduced Bloch purity -/

/-- Noisy Werner-state joint probability for a shared strand with visibility `V`
(isotropic mixture of the singlet distribution with uniform white noise `1/4`). -/
noncomputable def wernerProb (V θA θB : ℝ) (a b : Bool) : ℝ :=
  V * strandProb θA θB a b + (1 - V) / 4

/-- Correlation function of the noisy Werner shared-strand state. -/
noncomputable def wernerCorr (V θA θB : ℝ) : ℝ :=
  ∑ a : Bool, ∑ b : Bool, spinSign a * spinSign b * wernerProb V θA θB a b

/-- Local marginal probability at endpoint A for the Werner shared-strand state. -/
noncomputable def wernerMarginalA (V θA θB : ℝ) (a : Bool) : ℝ :=
  ∑ b : Bool, wernerProb V θA θB a b

/-- Local marginal probability at endpoint B for the Werner shared-strand state. -/
noncomputable def wernerMarginalB (V θA θB : ℝ) (b : Bool) : ℝ :=
  ∑ a : Bool, wernerProb V θA θB a b

/-- Depolarizing Werner visibility determined by singlet Bell-state fidelity `F`. -/
noncomputable def wernerVisibilityOfFidelity (F : ℝ) : ℝ :=
  (4 * F - 1) / 3

/-- Squared Euclidean norm of a real two-knot amplitude matrix. -/
def twoKnotNormSq (ψ : Fin 2 → Fin 2 → ℝ) : ℝ :=
  ψ 0 0 ^ 2 + ψ 0 1 ^ 2 + ψ 1 0 ^ 2 + ψ 1 1 ^ 2

/-- Determinant (entanglement concurrence factor) of a real two-knot amplitude matrix. -/
def twoKnotDet (ψ : Fin 2 → Fin 2 → ℝ) : ℝ :=
  ψ 0 0 * ψ 1 1 - ψ 0 1 * ψ 1 0

/-- Reduced single-knot Bloch `x`-component (endpoint A traced over endpoint B). -/
def reducedBlochX (ψ : Fin 2 → Fin 2 → ℝ) : ℝ :=
  2 * (ψ 0 0 * ψ 1 0 + ψ 0 1 * ψ 1 1)

/-- Reduced single-knot Bloch `z`-component (endpoint A traced over endpoint B). -/
def reducedBlochZ (ψ : Fin 2 → Fin 2 → ℝ) : ℝ :=
  (ψ 0 0 ^ 2 + ψ 0 1 ^ 2) - (ψ 1 0 ^ 2 + ψ 1 1 ^ 2)

theorem wernerProb_nonneg {V : ℝ} (hV0 : 0 ≤ V) (hV1 : V ≤ 1)
    (θA θB : ℝ) (a b : Bool) :
    0 ≤ wernerProb V θA θB a b := by
  unfold wernerProb
  have hp : 0 ≤ strandProb θA θB a b := strandProb_nonneg θA θB a b
  nlinarith

theorem wernerProb_sum_one (V θA θB : ℝ) :
    (∑ a : Bool, ∑ b : Bool, wernerProb V θA θB a b) = 1 := by
  simp [wernerProb, strandProb, spinSign]
  ring

theorem werner_no_signaling_A (V θA θB : ℝ) (a : Bool) :
    wernerMarginalA V θA θB a = 1 / 2 := by
  cases a <;> simp [wernerMarginalA, wernerProb, strandProb, spinSign] <;> ring

theorem werner_no_signaling_B (V θA θB : ℝ) (b : Bool) :
    wernerMarginalB V θA θB b = 1 / 2 := by
  cases b <;> simp [wernerMarginalB, wernerProb, strandProb, spinSign] <;> ring

theorem wernerCorr_eq_neg_mul_cos (V θA θB : ℝ) :
    wernerCorr V θA θB = -V * Real.cos (θA - θB) := by
  unfold wernerCorr
  simp [wernerProb, strandProb, spinSign]
  ring

theorem werner_chsh_value (V : ℝ) :
    chshCombo (wernerCorr V) 0 (Real.pi / 2) (Real.pi / 4) (-Real.pi / 4) =
      -(2 * Real.sqrt 2 * V) := by
  unfold chshCombo
  rw [wernerCorr_eq_neg_mul_cos, wernerCorr_eq_neg_mul_cos,
    wernerCorr_eq_neg_mul_cos, wernerCorr_eq_neg_mul_cos]
  have h1 : Real.cos (0 - Real.pi / 4) = Real.sqrt 2 / 2 := by
    rw [zero_sub, Real.cos_neg, Real.cos_pi_div_four]
  have h2 : Real.cos (0 - -Real.pi / 4) = Real.sqrt 2 / 2 := by
    rw [show (0 : ℝ) - -Real.pi / 4 = Real.pi / 4 by ring, Real.cos_pi_div_four]
  have h3 : Real.cos (Real.pi / 2 - Real.pi / 4) = Real.sqrt 2 / 2 := by
    rw [show Real.pi / 2 - Real.pi / 4 = Real.pi / 4 by ring, Real.cos_pi_div_four]
  have h4 : Real.cos (Real.pi / 2 - -Real.pi / 4) = -(Real.sqrt 2 / 2) := by
    rw [show Real.pi / 2 - -Real.pi / 4 = Real.pi - Real.pi / 4 by ring,
      Real.cos_pi_sub, Real.cos_pi_div_four]
  rw [h1, h2, h3, h4]
  ring

theorem werner_violates_bell_iff (V : ℝ) :
    2 < 2 * Real.sqrt 2 * V ↔ 1 / Real.sqrt 2 < V := by
  have h2 : 0 < Real.sqrt 2 := by positivity
  rw [div_lt_iff₀ h2]
  constructor <;> intro h <;> nlinarith [mul_comm V (Real.sqrt 2)]


/-- Factoring the Werner visibility out of the CHSH combination. -/
theorem werner_chsh_factor (V θA θA' θB θB' : ℝ) :
    chshCombo (wernerCorr V) θA θA' θB θB' =
      V * chshCombo strandCorr θA θA' θB θB' := by
  have hcorr : ∀ a b, wernerCorr V a b = V * strandCorr a b := by
    intro a b
    rw [wernerCorr_eq_neg_mul_cos, strandCorr_eq_neg_cos]
    ring
  simp [chshCombo, hcorr]
  ring

/-- Angle-universal Werner Tsirelson bound: for every visibility `V ≥ 0` and
every angle quadruple, the CHSH combination is bounded by `2√2 V`. -/
theorem werner_tsirelson_bound (V : ℝ) (hV : 0 ≤ V)
    (θA θA' θB θB' : ℝ) :
    |chshCombo (wernerCorr V) θA θA' θB θB'| ≤ 2 * Real.sqrt 2 * V := by
  rw [werner_chsh_factor, abs_mul, abs_of_nonneg hV]
  simpa [mul_comm, mul_left_comm, mul_assoc] using
    mul_le_mul_of_nonneg_left (chsh_strand_tsirelson_bound θA θA' θB θB') hV

/-- Below the Bell threshold `V ≤ 1/√2`, every angle quadruple satisfies the
classical CHSH bound `|S| ≤ 2`. -/
theorem werner_chsh_no_violation_of_le (V : ℝ) (hV0 : 0 ≤ V)
    (hV : V ≤ 1 / Real.sqrt 2) (θA θA' θB θB' : ℝ) :
    |chshCombo (wernerCorr V) θA θA' θB θB'| ≤ 2 := by
  have hsqrt : 0 < Real.sqrt 2 := by positivity
  have hbound := werner_tsirelson_bound V hV0 θA θA' θB θB'
  have hmul : 2 * Real.sqrt 2 * V ≤ 2 * Real.sqrt 2 * (1 / Real.sqrt 2) :=
    mul_le_mul_of_nonneg_left hV (by positivity)
  have hrhs : 2 * Real.sqrt 2 * (1 / Real.sqrt 2) = 2 := by
    field_simp
  rw [hrhs] at hmul
  exact le_trans hbound hmul

/-- Angle-universal Werner Bell-violation criterion: some angle quadruple
violates CHSH if and only if the visibility exceeds `1/√2`. -/
theorem werner_chsh_violable_iff (V : ℝ) (hV0 : 0 ≤ V) :
    (∃ θA θA' θB θB' : ℝ,
      2 < |chshCombo (wernerCorr V) θA θA' θB θB'|) ↔
      1 / Real.sqrt 2 < V := by
  constructor
  · rintro ⟨θA, θA', θB, θB', hviol⟩
    have hbound := werner_tsirelson_bound V hV0 θA θA' θB θB'
    have h2 : 2 < 2 * Real.sqrt 2 * V := lt_of_lt_of_le hviol hbound
    exact (werner_violates_bell_iff V).mp h2
  · intro hV
    have h2 : 2 < 2 * Real.sqrt 2 * V := (werner_violates_bell_iff V).mpr hV
    refine ⟨0, Real.pi / 2, Real.pi / 4, -Real.pi / 4, ?_⟩
    rw [werner_chsh_value V, abs_neg]
    have hnn : 0 ≤ 2 * Real.sqrt 2 * V := mul_nonneg (by positivity) hV0
    rwa [abs_of_nonneg hnn]

theorem werner_swapping_hensen_benchmark :
    wernerVisibilityOfFidelity (92 / 100) = 67 / 75 ∧
      1 / Real.sqrt 2 < (67 / 75 : ℝ) ∧
      2 < 2 * Real.sqrt 2 * (67 / 75 : ℝ) := by
  have hvis : wernerVisibilityOfFidelity (92 / 100) = 67 / 75 := by
    unfold wernerVisibilityOfFidelity
    norm_num
  have hgt : 1 / Real.sqrt 2 < (67 / 75 : ℝ) := by
    have h2 : 0 < Real.sqrt 2 := by positivity
    rw [div_lt_iff₀ h2]
    have hsq : (1 : ℝ) < (67 / 75 * Real.sqrt 2) ^ 2 := by
      have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
      nlinarith
    nlinarith [mul_nonneg (show (0 : ℝ) ≤ 67 / 75 by norm_num) h2.le]
  exact ⟨hvis, hgt, (werner_violates_bell_iff (67 / 75)).mpr hgt⟩

theorem reducedBloch_purity_identity (ψ : Fin 2 → Fin 2 → ℝ) :
    reducedBlochX ψ ^ 2 + reducedBlochZ ψ ^ 2 =
      twoKnotNormSq ψ ^ 2 - 4 * twoKnotDet ψ ^ 2 := by
  unfold reducedBlochX reducedBlochZ twoKnotNormSq twoKnotDet
  ring

theorem productState_reducedBloch_pure {ψ : Fin 2 → Fin 2 → ℝ}
    (h : isProductState ψ) :
    reducedBlochX ψ ^ 2 + reducedBlochZ ψ ^ 2 = twoKnotNormSq ψ ^ 2 := by
  rw [reducedBloch_purity_identity]
  unfold twoKnotDet
  rw [productState_det_zero h]
  ring

theorem singlet_reducedBloch_zero :
    reducedBlochX singletStateR = 0 ∧ reducedBlochZ singletStateR = 0 := by
  unfold reducedBlochX reducedBlochZ singletStateR singletState
  norm_num

#print axioms sharedStrand_zeroTick_update
#print axioms sharedStrand_distance_independent
#print axioms sharedStrand_incompat_with_zeroTick_local
#print axioms productState_det_zero
#print axioms singlet_not_productState
#print axioms strandProb_nonneg
#print axioms strandProb_sum_one
#print axioms strandCorr_eq_neg_cos
#print axioms strandProb_matched_anticorrelated
#print axioms strand_no_signaling_B
#print axioms strand_no_signaling_A
#print axioms chsh_det_local_bound
#print axioms chsh_lhv_mixture_bound
#print axioms chsh_strand_value
#print axioms chsh_strand_violates_bell
#print axioms strand_not_lhv
#print axioms chsh_strand_tsirelson_bound
#print axioms wavetime_propagation_vs_strand_nonlocality
#print axioms doubleSlit_from_strand_superposition
#print axioms doubleSlitProb_bounds
#print axioms doubleSlit_visibility_eq_overlap
#print axioms englert_visibility_distinguishability_duality
#print axioms doubleSlit_wave_vs_particle_limits
#print axioms delayedChoice_eraser_fringe_recovery
#print axioms delayedChoice_unconditional_flat
#print axioms wavetime_doubleSlit_eraser_summary
#print axioms wernerProb_nonneg
#print axioms wernerProb_sum_one
#print axioms werner_no_signaling_A
#print axioms werner_no_signaling_B
#print axioms wernerCorr_eq_neg_mul_cos
#print axioms werner_chsh_value
#print axioms werner_violates_bell_iff
#print axioms werner_chsh_factor
#print axioms werner_tsirelson_bound
#print axioms werner_chsh_no_violation_of_le
#print axioms werner_chsh_violable_iff
#print axioms werner_swapping_hensen_benchmark
#print axioms reducedBloch_purity_identity
#print axioms productState_reducedBloch_pure
#print axioms singlet_reducedBloch_zero

end WavetimeP2
