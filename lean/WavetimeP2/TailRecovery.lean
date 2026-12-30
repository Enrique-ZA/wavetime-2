import Mathlib

/-!
# Cofinite-Tail Interior Recovery (RSSET Transfer of Strong Multiplicity One)

This module formalizes the bare dimensionless invariant shared by Strong
Multiplicity One (unique global recovery after discarding any finite set of
local factors) and black-hole interior reconstruction (`WavetimeBH/Part34.lean`):

1. **Contrast no-go (`canonicalCode_erased_by_finite_set`):** Paper 1's
   `canonicalIsometricCode d` (`V i k = δ_{k, i}`) resolves AMPS, but erasing
   the finite set `S = Finset.range d` zeroes out every radiation amplitude on
   `ℕ \ S`, destroying logical state recovery.
2. **Exponential-tail radiation modes (`expTailCode`):** For any `d : ℕ` and
   distinct decay rates `0 < r_i < 1`, the modes `f_i(k) = r_i^k` lie in
   `ℓ²(ℕ)` (`expTailCode_summable_normSq`).
3. **Shifted Vandermonde nonsingularity (`shiftedVandermonde_det_ne_zero`):**
   On any `d`-mode tail window `M, M+1, ..., M+d-1`, the restriction matrix is a
   row-scaled Vandermonde matrix with nonzero determinant.
4. **Cofinite-tail unique recovery & explicit decoder (`expTail_cofinite_injective`,
   `expTail_cofinite_recovery`, `mixedCode_cofinite_recovery`):** For **every**
   finite erased set `S : Finset ℕ` (even a trillion modes), any logical
   interior state `c : Fin d → ℂ`—and any invertible linear mixing /
   Gram–Schmidt orthonormalization `V = T · f` forming an `IsometricCode d`—is
   uniquely and explicitly recoverable from the surviving cofinite tail `ℕ \ S`.
5. **Explicit orthonormal 2-mode witness (`tailIsometricCode2`):** Constructs an
   exact orthonormal `IsometricCode 2` (`r₀ = 1/2`, `r₁ = 1/3`) satisfying both
   Paper 1's AMPS isometric-encoding condition AND cofinite-tail recovery after
   erasing any finite set `S : Finset ℕ`.
-/

namespace WavetimeP2
open scoped BigOperators Matrix

/-! ## 1. Isometric code structure (matching Paper 1 `WavetimeBH/Part34.lean`) -/

/-- An isometric embedding `V : ℂ^d ↪ ℓ²(ℕ)` encoding a `d`-level interior
subsystem inside the continuum radiation space `ℓ²(ℕ)`. -/
structure IsometricCode (d : ℕ) where
  vec : Fin d → ℕ → ℂ
  summable_normSq : ∀ i, Summable (fun k => Complex.normSq (vec i k))
  orthonormal : ∀ i i',
    (∑' k, vec i k * star (vec i' k)) = if i = i' then (1 : ℂ) else 0

/-- Encode a logical interior amplitude vector `c : Fin d → ℂ` into a radiation
profile `ℕ → ℂ` using code vectors `V : Fin d → ℕ → ℂ`. -/
def encodeRadiation {d : ℕ} (V : Fin d → ℕ → ℂ) (c : Fin d → ℂ) (k : ℕ) : ℂ :=
  ∑ i : Fin d, c i * V i k

/-! ## 2. Contrast no-go: `canonicalCode` is fragile to finite erasure -/

/-- Paper 1's canonical code `V i k = δ_{k, i}`. -/
def canonicalCodeVec (d : ℕ) (i : Fin d) (k : ℕ) : ℂ :=
  if k = i.val then 1 else 0

/-- Erasing the finite set `S = Finset.range d` destroys all information in
`canonicalCodeVec`: every logical state produces identically zero radiation on
the surviving cofinite tail `ℕ \ S`. -/
theorem canonicalCode_erased_by_finite_set (d : ℕ) (c : Fin d → ℂ) :
    ∀ k, k ∉ Finset.range d → encodeRadiation (canonicalCodeVec d) c k = 0 := by
  intro k hk
  simp only [Finset.mem_range, not_lt] at hk
  unfold encodeRadiation canonicalCodeVec
  refine Finset.sum_eq_zero ?_
  intro i _
  have hne : k ≠ i.val := by omega
  simp [hne]

/-- Consequently, for `d ≥ 1`, `canonicalCodeVec d` is NOT cofinite-tail
injective: distinct logical states agree everywhere outside `Finset.range d`. -/
theorem canonicalCode_not_cofinite_injective {d : ℕ} (hd : 0 < d) :
    ∃ (S : Finset ℕ) (c₁ c₂ : Fin d → ℂ),
      c₁ ≠ c₂ ∧
      ∀ k, k ∉ S →
        encodeRadiation (canonicalCodeVec d) c₁ k =
          encodeRadiation (canonicalCodeVec d) c₂ k := by
  refine ⟨Finset.range d, (fun _ => 1), (fun _ => 0), ?_, ?_⟩
  · intro h
    have h0 := congrFun h ⟨0, hd⟩
    exact one_ne_zero h0
  · intro k hk
    rw [canonicalCode_erased_by_finite_set d _ k hk,
        canonicalCode_erased_by_finite_set d _ k hk]

/-! ## 3. Exponential-tail radiation modes in `ℓ²(ℕ)` -/

/-- Exponential-tail mode profile `f_i(k) = (r_i : ℂ)^k`. -/
def expTailCode {d : ℕ} (r : Fin d → ℝ) (i : Fin d) (k : ℕ) : ℂ :=
  ((r i : ℂ)) ^ k

/-- Each exponential-tail mode with `|r_i| < 1` has finite `ℓ²(ℕ)` norm. -/
theorem expTailCode_summable_normSq {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 ≤ r i) (hr1 : ∀ i, r i < 1) (i : Fin d) :
    Summable (fun k : ℕ => Complex.normSq (expTailCode r i k)) := by
  have hsq : ∀ k : ℕ, Complex.normSq (expTailCode r i k) = (r i ^ 2) ^ k := by
    intro k
    unfold expTailCode
    rw [map_pow, Complex.normSq_ofReal]
    ring
  simp_rw [hsq]
  apply summable_geometric_of_lt_one
  · positivity
  · have hlt : r i ^ 2 < 1 ^ 2 := by nlinarith [hr0 i, hr1 i]
    simpa using hlt

/-- Exact geometric-series inner product of two exponential-tail modes. -/
theorem expTailCode_inner {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 ≤ r i) (hr1 : ∀ i, r i < 1) (i j : Fin d) :
    (∑' k : ℕ, expTailCode r i k * star (expTailCode r j k)) =
      (((1 - r i * r j : ℝ)⁻¹ : ℝ) : ℂ) := by
  have hterm : ∀ k : ℕ,
      expTailCode r i k * star (expTailCode r j k) = (((r i * r j) ^ k : ℝ) : ℂ) := by
    intro k
    unfold expTailCode
    rw [star_pow, Complex.star_def, Complex.conj_ofReal, ← mul_pow]
    push_cast
    rfl
  simp_rw [hterm]
  rw [← Complex.ofReal_tsum]
  congr 1
  exact tsum_geometric_of_lt_one (mul_nonneg (hr0 i) (hr0 j)) (by nlinarith [hr0 i, hr0 j, hr1 i, hr1 j])

/-! ## 4. Shifted Vandermonde nonsingularity & cofinite-tail recovery -/




/-- The `d × d` restriction matrix of `expTailCode r` to the `d` consecutive
modes `M, M + 1, ..., M + d - 1`. -/
def shiftedVandermonde {d : ℕ} (r : Fin d → ℝ) (M : ℕ) : Matrix (Fin d) (Fin d) ℂ :=
  fun i j => ((r i : ℂ)) ^ (M + j.val)

/-- Factoring out the row scaling `r_i^M` expresses `shiftedVandermonde r M` as
`diagonal (r_i^M) * vandermonde (r_i)`. -/
theorem shiftedVandermonde_eq_diag_mul_vandermonde {d : ℕ} (r : Fin d → ℝ) (M : ℕ) :
    shiftedVandermonde r M =
      Matrix.diagonal (fun i : Fin d => ((r i : ℂ)) ^ M) *
        Matrix.vandermonde (fun i : Fin d => (r i : ℂ)) := by
  ext i j
  simp [shiftedVandermonde, Matrix.diagonal_mul, Matrix.vandermonde, pow_add]

/-- Exact determinant of the shifted Vandermonde window matrix. -/
theorem shiftedVandermonde_det {d : ℕ} (r : Fin d → ℝ) (M : ℕ) :
    (shiftedVandermonde r M).det =
      (∏ i : Fin d, ((r i : ℂ)) ^ M) *
        (Matrix.vandermonde (fun i : Fin d => (r i : ℂ))).det := by
  rw [shiftedVandermonde_eq_diag_mul_vandermonde, Matrix.det_mul, Matrix.det_diagonal]

/-- For nonzero distinct real ratios `r : Fin d → ℝ`, the shifted Vandermonde
matrix has nonzero determinant for **every** shift `M : ℕ`. -/
theorem shiftedVandermonde_det_ne_zero {d : ℕ} (r : Fin d → ℝ)
    (hrne : ∀ i, r i ≠ 0) (hrinj : Function.Injective r) (M : ℕ) :
    (shiftedVandermonde r M).det ≠ 0 := by
  rw [shiftedVandermonde_det]
  refine mul_ne_zero ?_ ?_
  · rw [Finset.prod_ne_zero_iff]
    intro i _
    exact pow_ne_zero M (Complex.ofReal_ne_zero.mpr (hrne i))
  · rw [Matrix.det_vandermonde]
    rw [Finset.prod_ne_zero_iff]
    intro i _
    rw [Finset.prod_ne_zero_iff]
    intro j hj
    simp only [Finset.mem_Ioi] at hj
    have hne : r j ≠ r i := fun h => (ne_of_gt hj) (hrinj h)
    exact sub_ne_zero.mpr (fun h => hne (Complex.ofReal_injective h))

/-- First mode index guaranteed to lie strictly beyond a finite erased set `S`. -/
def tailStart (S : Finset ℕ) : ℕ :=
  S.sup id + 1

/-- Every index `k ≥ tailStart S` survives erasure (`k ∉ S`). -/
theorem tailStart_not_mem (S : Finset ℕ) (j : ℕ) :
    tailStart S + j ∉ S := by
  intro hmem
  have hle : tailStart S + j ≤ S.sup id := Finset.le_sup (f := id) hmem
  unfold tailStart at hle
  omega

/-- Explicit linear decoder reconstructing any logical state `c : Fin d → ℂ`
strictly from the `d` surviving radiation amplitudes at `tailStart S + j`
(`j : Fin d`, all outside `S`). -/
noncomputable def expTailDecoder {d : ℕ} (r : Fin d → ℝ) (S : Finset ℕ)
    (ψ : ℕ → ℂ) : Fin d → ℂ :=
  (fun j : Fin d => ψ (tailStart S + j.val)) ᵥ* (shiftedVandermonde r (tailStart S))⁻¹

/-- **Constructive cofinite-tail recovery (Strong Multiplicity One for
`expTailCode`):** for any finite erased set `S : Finset ℕ` and any logical state
`c : Fin d → ℂ`, `expTailDecoder r S` recovers `c` identically from the
surviving radiation amplitudes outside `S`. -/
theorem expTail_cofinite_recovery {d : ℕ} (r : Fin d → ℝ)
    (hrne : ∀ i, r i ≠ 0) (hrinj : Function.Injective r)
    (S : Finset ℕ) (c : Fin d → ℂ) :
    expTailDecoder r S (encodeRadiation (expTailCode r) c) = c := by
  have hdet : IsUnit (shiftedVandermonde r (tailStart S)).det :=
    isUnit_iff_ne_zero.mpr (shiftedVandermonde_det_ne_zero r hrne hrinj (tailStart S))
  have hvec : (fun j : Fin d => encodeRadiation (expTailCode r) c (tailStart S + j.val)) =
      c ᵥ* shiftedVandermonde r (tailStart S) := by
    ext j
    simp [encodeRadiation, expTailCode, shiftedVandermonde, Matrix.vecMul, dotProduct]
  unfold expTailDecoder
  rw [hvec, Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv _ hdet, Matrix.vecMul_one]

/-- **Uniqueness on the cofinite tail:** if two logical states produce identical
radiation amplitudes on `ℕ \ S` for *any* finite erased set `S : Finset ℕ`, then
the two logical states are identical. -/
theorem expTail_cofinite_injective {d : ℕ} (r : Fin d → ℝ)
    (hrne : ∀ i, r i ≠ 0) (hrinj : Function.Injective r)
    (S : Finset ℕ) (c₁ c₂ : Fin d → ℂ)
    (hagree : ∀ k, k ∉ S →
      encodeRadiation (expTailCode r) c₁ k = encodeRadiation (expTailCode r) c₂ k) :
    c₁ = c₂ := by
  have hwin : (fun j : Fin d => encodeRadiation (expTailCode r) c₁ (tailStart S + j.val)) =
      (fun j : Fin d => encodeRadiation (expTailCode r) c₂ (tailStart S + j.val)) := by
    ext j
    exact hagree (tailStart S + j.val) (tailStart_not_mem S j.val)
  calc
    c₁ = expTailDecoder r S (encodeRadiation (expTailCode r) c₁) :=
      (expTail_cofinite_recovery r hrne hrinj S c₁).symm
    _ = expTailDecoder r S (encodeRadiation (expTailCode r) c₂) := by
      unfold expTailDecoder
      rw [hwin]
    _ = c₂ := expTail_cofinite_recovery r hrne hrinj S c₂



/-! ## 3b. Cauchy Gram matrix and arbitrary-dimensional linear independence -/
private lemma sum_finset_tsum_swap {d : ℕ}
    (f : Fin d → Fin d → ℕ → ℝ)
    (hf : ∀ i j, Summable (fun k : ℕ => f i j k)) :
    (∑' k : ℕ, ∑ i : Fin d, ∑ j : Fin d, f i j k) =
      ∑ i : Fin d, ∑ j : Fin d, ∑' k : ℕ, f i j k := by
  rw [Summable.tsum_finsetSum]
  · apply Finset.sum_congr rfl
    intro i _
    rw [Summable.tsum_finsetSum]
    intro j _
    exact hf i j
  · intro i _
    apply summable_sum
    intro j _
    exact hf i j


/-- The `d × d` Cauchy Gram matrix `Gᵢⱼ = (1 - rᵢ rⱼ)⁻¹` of the exponential-tail
modes. -/
noncomputable def cauchyGram {d : ℕ} (r : Fin d → ℝ) : Matrix (Fin d) (Fin d) ℝ :=
  fun i j => (1 - r i * r j)⁻¹

private lemma cauchyGram_term_summable {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 ≤ r i) (hr1 : ∀ i, r i < 1) (i j : Fin d) :
    Summable (fun k : ℕ => (r i * r j) ^ k) := by
  apply summable_geometric_of_lt_one
  · exact mul_nonneg (hr0 i) (hr0 j)
  · nlinarith [hr0 i, hr0 j, hr1 i, hr1 j]

private lemma sumSquare_summable {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 ≤ r i) (hr1 : ∀ i, r i < 1) (c : Fin d → ℝ) :
    Summable (fun k : ℕ => (∑ i : Fin d, c i * r i ^ k) ^ 2) := by
  have hterm : ∀ k : ℕ,
      (∑ i : Fin d, c i * r i ^ k) ^ 2 =
        ∑ i : Fin d, ∑ j : Fin d, c i * c j * (r i * r j) ^ k := by
    intro k
    rw [sq, Finset.sum_mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    rw [mul_pow]
    ring
  simp_rw [hterm]
  apply summable_sum
  intro i _
  apply summable_sum
  intro j _
  exact (cauchyGram_term_summable r hr0 hr1 i j).mul_left (c i * c j)

/-- The quadratic form of the Cauchy Gram matrix is the squared `ℓ²` norm of
the finite exponential combination: it equals the nonnegative `tsum` of the
squared coefficient sequence. -/
theorem cauchyGram_quadForm_eq_tsum {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 ≤ r i) (hr1 : ∀ i, r i < 1) (c : Fin d → ℝ) :
    Summable (fun k : ℕ => (∑ i : Fin d, c i * r i ^ k) ^ 2) ∧
      (∑ i : Fin d, ∑ j : Fin d, c i * c j * cauchyGram r i j) =
        ∑' k : ℕ, (∑ i : Fin d, c i * r i ^ k) ^ 2 := by
  have hsumm := sumSquare_summable r hr0 hr1 c
  refine ⟨hsumm, ?_⟩
  have hterm : ∀ k : ℕ,
      (∑ i : Fin d, c i * r i ^ k) ^ 2 =
        ∑ i : Fin d, ∑ j : Fin d, c i * c j * (r i * r j) ^ k := by
    intro k
    rw [sq, Finset.sum_mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    rw [mul_pow]
    ring
  calc
    (∑ i : Fin d, ∑ j : Fin d, c i * c j * cauchyGram r i j)
        = ∑ i : Fin d, ∑ j : Fin d, ∑' k : ℕ, c i * c j * (r i * r j) ^ k := by
          apply Finset.sum_congr rfl
          intro i _
          apply Finset.sum_congr rfl
          intro j _
          rw [cauchyGram]
          have hg : (∑' k : ℕ, (r i * r j) ^ k) = (1 - r i * r j)⁻¹ :=
            tsum_geometric_of_lt_one (mul_nonneg (hr0 i) (hr0 j))
              (by nlinarith [hr0 i, hr0 j, hr1 i, hr1 j])
          rw [← hg, ← tsum_mul_left]
    _ = ∑' k : ℕ, ∑ i : Fin d, ∑ j : Fin d, c i * c j * (r i * r j) ^ k := by
          symm
          exact sum_finset_tsum_swap
            (fun i j k => c i * c j * (r i * r j) ^ k)
            (fun i j => (cauchyGram_term_summable r hr0 hr1 i j).mul_left (c i * c j))
    _ = ∑' k : ℕ, (∑ i : Fin d, c i * r i ^ k) ^ 2 := by
          apply tsum_congr
          intro k
          rw [hterm k]

/-- Strict positive-definiteness of the exponential-tail Cauchy Gram matrix for
any finite number of distinct rates in `(0, 1)`. -/
theorem cauchyGram_posDef {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) {c : Fin d → ℝ} (hc : c ≠ 0) :
    0 < ∑ i : Fin d, ∑ j : Fin d, c i * c j * cauchyGram r i j := by
  have hquad := cauchyGram_quadForm_eq_tsum r (fun i => le_of_lt (hr0 i)) hr1 c
  have hnonneg : 0 ≤ ∑ i : Fin d, ∑ j : Fin d, c i * c j * cauchyGram r i j := by
    rw [hquad.2]
    exact tsum_nonneg (fun k => sq_nonneg _)
  refine lt_of_le_of_ne hnonneg ?_
  intro hzero0
  have hzero : (∑' k : ℕ, (∑ i : Fin d, c i * r i ^ k) ^ 2) = 0 := by
    rw [← hquad.2]
    exact hzero0.symm
  have htermzero : ∀ k : ℕ, (∑ i : Fin d, c i * r i ^ k) ^ 2 = 0 := by
    intro k
    have hle : (∑ i : Fin d, c i * r i ^ k) ^ 2 ≤
        ∑' j : ℕ, (∑ i : Fin d, c i * r i ^ j) ^ 2 :=
      hquad.1.le_tsum k (fun j _ => sq_nonneg _)
    rw [hzero] at hle
    exact le_antisymm hle (sq_nonneg _)
  have hCzero : (fun i : Fin d => (c i : ℂ)) = 0 := by
    apply expTail_cofinite_injective r (fun i => ne_of_gt (hr0 i)) hrinj ∅
    intro k _
    have hs : (∑ i : Fin d, c i * r i ^ k) = 0 := sq_eq_zero_iff.mp (htermzero k)
    have hcast : ((∑ i : Fin d, c i * r i ^ k : ℝ) : ℂ) = 0 := by
      rw [hs]
      norm_num
    have hcomplex : encodeRadiation (expTailCode r) (fun i => (c i : ℂ)) k = 0 := by
      simpa [encodeRadiation, expTailCode, Complex.ofReal_sum, Complex.ofReal_mul,
        Complex.ofReal_pow] using hcast
    simpa [encodeRadiation] using hcomplex
  have hc_zero : c = 0 := by
    funext i
    have hi : (c i : ℂ) = 0 := congr_fun hCzero i
    exact Complex.ofReal_eq_zero.mp hi
  exact hc hc_zero

/-- The real Cauchy Gram matrix is Hermitian (equivalently, symmetric). -/
theorem cauchyGram_isHermitian {d : ℕ} (r : Fin d → ℝ) :
    (cauchyGram r).IsHermitian := by
  ext i j
  simp [cauchyGram, mul_comm]

/-- The real Cauchy Gram matrix is positive-definite in Mathlib's matrix sense. -/
theorem cauchyGram_posDef_matrix {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) :
    (cauchyGram r).PosDef := by
  rw [Matrix.posDef_iff_dotProduct_mulVec]
  refine ⟨cauchyGram_isHermitian r, ?_⟩
  intro x hx
  have hpos := cauchyGram_posDef r hr0 hr1 hrinj hx
  have hdot : x ⬝ᵥ (cauchyGram r *ᵥ x) =
      ∑ i : Fin d, ∑ j : Fin d, x i * x j * cauchyGram r i j := by
    simp [dotProduct, Matrix.mulVec, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  simpa [hdot] using hpos

/-- Generic real Lowdin inverse-square-root matrix for a Hermitian matrix `A`. -/
private noncomputable def lowdinOfHermitian {d : ℕ} (A : Matrix (Fin d) (Fin d) ℝ)
    (hA : A.IsHermitian) : Matrix (Fin d) (Fin d) ℝ :=
  let U : Matrix (Fin d) (Fin d) ℝ := hA.eigenvectorUnitary
  let W : Matrix (Fin d) (Fin d) ℝ :=
    Matrix.diagonal (fun i => (Real.sqrt (hA.eigenvalues i))⁻¹)
  U * W * Uᵀ

/-- Generic Lowdin factorization identity `T A Tᵀ = 1` for positive-definite `A`. -/
private theorem lowdinOfHermitian_gram {d : ℕ} (A : Matrix (Fin d) (Fin d) ℝ)
    (hA : A.IsHermitian) (hP : A.PosDef) :
    lowdinOfHermitian A hA * A * (lowdinOfHermitian A hA)ᵀ = 1 := by
  classical
  let U : Matrix (Fin d) (Fin d) ℝ := hA.eigenvectorUnitary
  let W : Matrix (Fin d) (Fin d) ℝ :=
    Matrix.diagonal (fun i => (Real.sqrt (hA.eigenvalues i))⁻¹)
  let T : Matrix (Fin d) (Fin d) ℝ := U * W * Uᵀ
  have hspec : A = U * Matrix.diagonal hA.eigenvalues * Uᵀ := by
    have h := hA.spectral_theorem
    simpa [U, Unitary.conjStarAlgAut_apply, Matrix.star_eq_conjTranspose,
      Matrix.conjTranspose_eq_transpose_of_trivial] using h
  have hmem : (hA.eigenvectorUnitary : Matrix (Fin d) (Fin d) ℝ) ∈
      Matrix.unitaryGroup (Fin d) ℝ := hA.eigenvectorUnitary.2
  have hUstar : star (hA.eigenvectorUnitary : Matrix (Fin d) (Fin d) ℝ) = Uᵀ := by
    simp [U, Matrix.star_eq_conjTranspose, Matrix.conjTranspose_eq_transpose_of_trivial]
  have hU : U * Uᵀ = 1 := by
    have := Matrix.mem_unitaryGroup_iff.mp hmem
    simpa [hUstar, U] using this
  have hUleft : Uᵀ * U = 1 := mul_eq_one_comm.mp hU
  have hWt : Wᵀ = W := by
    ext i j
    by_cases h : i = j
    · subst h; simp [W]
    · simp [W, h, Ne.symm h]
  have hWDW : W * Matrix.diagonal hA.eigenvalues * W = 1 := by
    rw [Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
    ext i j
    by_cases hij : i = j
    · subst hij
      have hpos := hA.posDef_iff_eigenvalues_pos.mp hP i
      have hsqrt : Real.sqrt (hA.eigenvalues i) ≠ 0 :=
        ne_of_gt (Real.sqrt_pos.mpr hpos)
      simp [W, hsqrt]
      field_simp [hsqrt]
      rw [Real.sq_sqrt (le_of_lt hpos)]
    · simp [hij]
  have hT : T = U * W * Uᵀ := rfl
  change T * A * Tᵀ = 1
  calc
    T * A * Tᵀ = T * (U * Matrix.diagonal hA.eigenvalues * Uᵀ) * Tᵀ := by
      conv_lhs => rw [hspec]
    _ = (U * W * Uᵀ) * (U * Matrix.diagonal hA.eigenvalues * Uᵀ) * (U * W * Uᵀ)ᵀ := rfl
    _ = U * (W * Matrix.diagonal hA.eigenvalues * W) * Uᵀ := by
      change (U * W * Uᵀ) * (U * Matrix.diagonal hA.eigenvalues * Uᵀ) * Tᵀ =
        U * (W * Matrix.diagonal hA.eigenvalues * W) * Uᵀ
      have hT' : Tᵀ = U * W * Uᵀ := by
        change (U * W * Uᵀ)ᵀ = U * W * Uᵀ
        rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.transpose_transpose, hWt]
        simp only [Matrix.mul_assoc]
      rw [hT']
      calc
        (U * W * Uᵀ) * (U * Matrix.diagonal hA.eigenvalues * Uᵀ) * (U * W * Uᵀ)
            = U * W * (Uᵀ * U) * Matrix.diagonal hA.eigenvalues * (Uᵀ * U) * W * Uᵀ := by
              simp only [Matrix.mul_assoc]
        _ = U * (W * Matrix.diagonal hA.eigenvalues * W) * Uᵀ := by
              rw [hUleft]
              simp only [Matrix.mul_assoc]
              simp
    _ = 1 := by rw [hWDW]; simp [hU]

/-- Real Lowdin inverse-square-root matrix `T = U diag(λ⁻¹ᐟ²) Uᵀ`. -/
private noncomputable def lowdinReal {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) : Matrix (Fin d) (Fin d) ℝ :=
  lowdinOfHermitian (cauchyGram r) (cauchyGram_isHermitian r)

/-- Real Lowdin factorization identity `T G Tᵀ = 1`. -/
private theorem lowdinReal_gram {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) :
    lowdinReal r hr0 hr1 hrinj * cauchyGram r *
        (lowdinReal r hr0 hr1 hrinj)ᵀ = 1 :=
  lowdinOfHermitian_gram (cauchyGram r) (cauchyGram_isHermitian r)
    (cauchyGram_posDef_matrix r hr0 hr1 hrinj)

/-- Complex Lowdin inverse-square-root matrix lifting the real factorization. -/
noncomputable def lowdinMatrix {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) : Matrix (Fin d) (Fin d) ℂ :=
  (lowdinReal r hr0 hr1 hrinj).map (algebraMap ℝ ℂ)

/-- The Lowdin matrix satisfies the complex orthonormal Gram identity
`T * G * Tᵀ = 1` for the exponential-tail Cauchy Gram matrix. -/
theorem lowdinMatrix_orthonormal_gram {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) :
    lowdinMatrix r hr0 hr1 hrinj *
        ((cauchyGram r).map (algebraMap ℝ ℂ)) *
        (lowdinMatrix r hr0 hr1 hrinj)ᵀ = 1 := by
  have hR := lowdinReal_gram r hr0 hr1 hrinj
  have hmap := congrArg (fun M : Matrix (Fin d) (Fin d) ℝ => M.map (algebraMap ℝ ℂ)) hR
  have hmap' : (lowdinReal r hr0 hr1 hrinj * cauchyGram r *
        (lowdinReal r hr0 hr1 hrinj)ᵀ).map (algebraMap ℝ ℂ) = 1 := by
    simpa [Matrix.map_one] using hmap
  calc
    lowdinMatrix r hr0 hr1 hrinj * ((cauchyGram r).map (algebraMap ℝ ℂ)) *
        (lowdinMatrix r hr0 hr1 hrinj)ᵀ
        = (lowdinReal r hr0 hr1 hrinj * cauchyGram r *
            (lowdinReal r hr0 hr1 hrinj)ᵀ).map (algebraMap ℝ ℂ) := by
          rw [lowdinMatrix]
          rw [← Matrix.transpose_map, ← Matrix.map_mul, ← Matrix.map_mul]
    _ = 1 := hmap'

/-- The Lowdin matrix determinant is a unit. -/
theorem lowdinMatrix_det_isUnit {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) :
    IsUnit (lowdinMatrix r hr0 hr1 hrinj).det := by
  rw [isUnit_iff_ne_zero]
  intro hdet
  have h := congrArg Matrix.det (lowdinMatrix_orthonormal_gram r hr0 hr1 hrinj)
  simp [Matrix.det_mul, hdet] at h


/-- The Cauchy Gram matrix has trivial kernel: positive-definiteness implies
`G *ᵥ c ≠ 0` for every nonzero coefficient vector `c`. -/
theorem cauchyGram_mulVec_ne_zero {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) {c : Fin d → ℝ} (hc : c ≠ 0) :
    cauchyGram r *ᵥ c ≠ 0 := by
  intro hmul
  have hpos := cauchyGram_posDef r hr0 hr1 hrinj hc
  have hdot : dotProduct c (cauchyGram r *ᵥ c) =
      ∑ i : Fin d, ∑ j : Fin d, c i * c j * cauchyGram r i j := by
    simp [dotProduct, Matrix.mulVec, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hzero : dotProduct c (cauchyGram r *ᵥ c) = 0 := by
    rw [hmul]
    simp
  rw [hdot] at hzero
  linarith

/-- The exponential-tail Cauchy Gram matrix is nonsingular in every finite
dimension `d`. -/
theorem cauchyGram_det_ne_zero {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) :
    (cauchyGram r).det ≠ 0 := by
  intro hdet
  rcases (Matrix.exists_mulVec_eq_zero_iff.mpr hdet) with ⟨c, hc, hmul⟩
  exact cauchyGram_mulVec_ne_zero r hr0 hr1 hrinj hc hmul

/-- The determinant of the Cauchy Gram matrix is a unit. -/
theorem cauchyGram_det_isUnit {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) :
    IsUnit (cauchyGram r).det :=
  isUnit_iff_ne_zero.mpr (cauchyGram_det_ne_zero r hr0 hr1 hrinj)

/-- For arbitrary finite `d`, nonzero distinct exponential-tail modes are
linearly independent over `ℂ` in `ℓ²(ℕ)`. -/
theorem expTailCode_linearIndependent {d : ℕ} (r : Fin d → ℝ)
    (hrne : ∀ i, r i ≠ 0) (hrinj : Function.Injective r) :
    LinearIndependent ℂ (expTailCode r) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg i
  have hgzero : g = 0 := by
    apply expTail_cofinite_injective r hrne hrinj ∅
    intro k _
    have hval := congr_fun hg k
    have hzero : encodeRadiation (expTailCode r) g k = 0 := by
      simpa [encodeRadiation, Pi.smul_apply] using hval
    simpa [encodeRadiation] using hzero
  exact congr_fun hgzero i



/-! ## 5. Preservation under invertible mixing (Gram–Schmidt orthonormalization) -/

/-- Any linear mixing `V = T · (expTailCode r)` by a `d × d` matrix `T` (such as
Gram–Schmidt orthonormalization into an `IsometricCode d`). -/
def mixedExpTailCode {d : ℕ} (T : Matrix (Fin d) (Fin d) ℂ) (r : Fin d → ℝ)
    (i : Fin d) (k : ℕ) : ℂ :=
  ∑ m : Fin d, T i m * expTailCode r m k

/-- Encoding through `V = T · f` equals encoding `c ᵥ* T` through `f`. -/
theorem encodeRadiation_mixed {d : ℕ} (T : Matrix (Fin d) (Fin d) ℂ)
    (r : Fin d → ℝ) (c : Fin d → ℂ) (k : ℕ) :
    encodeRadiation (mixedExpTailCode T r) c k =
      encodeRadiation (expTailCode r) (c ᵥ* T) k := by
  unfold encodeRadiation mixedExpTailCode
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl ?_
  intro m _
  simp [Matrix.vecMul, dotProduct, Finset.sum_mul, mul_assoc]

/-- **Cofinite-tail recovery survives any invertible linear mixing `T`:**
in particular, orthonormalizing `expTailCode r` into an `IsometricCode d`
preserves exact unique recovery after erasing any finite set `S : Finset ℕ`. -/
theorem mixedCode_cofinite_recovery {d : ℕ} (T : Matrix (Fin d) (Fin d) ℂ)
    (hT : IsUnit T.det) (r : Fin d → ℝ)
    (hrne : ∀ i, r i ≠ 0) (hrinj : Function.Injective r)
    (S : Finset ℕ) (c : Fin d → ℂ) :
    (expTailDecoder r S (encodeRadiation (mixedExpTailCode T r) c)) ᵥ* T⁻¹ = c := by
  have hfn : encodeRadiation (mixedExpTailCode T r) c =
      encodeRadiation (expTailCode r) (c ᵥ* T) := by
    ext k
    exact encodeRadiation_mixed T r c k
  rw [hfn, expTail_cofinite_recovery r hrne hrinj S (c ᵥ* T),
      Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv _ hT, Matrix.vecMul_one]

/-- Uniqueness version for any invertibly mixed exponential-tail code. -/
theorem mixedCode_cofinite_injective {d : ℕ} (T : Matrix (Fin d) (Fin d) ℂ)
    (hT : IsUnit T.det) (r : Fin d → ℝ)
    (hrne : ∀ i, r i ≠ 0) (hrinj : Function.Injective r)
    (S : Finset ℕ) (c₁ c₂ : Fin d → ℂ)
    (hagree : ∀ k, k ∉ S →
      encodeRadiation (mixedExpTailCode T r) c₁ k =
        encodeRadiation (mixedExpTailCode T r) c₂ k) :
    c₁ = c₂ := by
  have hagree' : ∀ k, k ∉ S →
      encodeRadiation (expTailCode r) (c₁ ᵥ* T) k =
        encodeRadiation (expTailCode r) (c₂ ᵥ* T) k := by
    intro k hk
    simpa [encodeRadiation_mixed] using hagree k hk
  have hmul : c₁ ᵥ* T = c₂ ᵥ* T :=
    expTail_cofinite_injective r hrne hrinj S (c₁ ᵥ* T) (c₂ ᵥ* T) hagree'
  calc
    c₁ = (c₁ ᵥ* T) ᵥ* T⁻¹ := by
      rw [Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv _ hT, Matrix.vecMul_one]
    _ = (c₂ ᵥ* T) ᵥ* T⁻¹ := by rw [hmul]
    _ = c₂ := by
      rw [Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv _ hT, Matrix.vecMul_one]


/-! ## 5b. Arbitrary-dimensional Lowdin orthonormalization -/

private lemma sum_finset_tsum_swap_complex {d : ℕ}
    (f : Fin d → Fin d → ℕ → ℂ)
    (hf : ∀ i j, Summable (fun k : ℕ => f i j k)) :
    (∑' k : ℕ, ∑ i : Fin d, ∑ j : Fin d, f i j k) =
      ∑ i : Fin d, ∑ j : Fin d, ∑' k : ℕ, f i j k := by
  rw [Summable.tsum_finsetSum]
  · apply Finset.sum_congr rfl
    intro i _
    rw [Summable.tsum_finsetSum]
    intro j _
    exact hf i j
  · intro i _
    apply summable_sum
    intro j _
    exact hf i j

private lemma expTailCode_product_summable {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 ≤ r i) (hr1 : ∀ i, r i < 1) (a b : Fin d) :
    Summable (fun k : ℕ => expTailCode r a k * star (expTailCode r b k)) := by
  have hterm : ∀ k : ℕ,
      expTailCode r a k * star (expTailCode r b k) =
        (((r a * r b) ^ k : ℝ) : ℂ) := by
    intro k
    unfold expTailCode
    rw [star_pow, Complex.star_def, Complex.conj_ofReal, ← mul_pow]
    push_cast
    rfl
  rw [show (fun k : ℕ => expTailCode r a k * star (expTailCode r b k)) =
      (fun k : ℕ => (((r a * r b) ^ k : ℝ) : ℂ)) from funext hterm]
  exact Complex.summable_ofReal.mpr
    (summable_geometric_of_lt_one (mul_nonneg (hr0 a) (hr0 b))
      (by nlinarith [hr0 a, hr0 b, hr1 a, hr1 b]))

private lemma mixedExpTailCode_product_summable {d : ℕ}
    (T : Matrix (Fin d) (Fin d) ℂ) (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 ≤ r i) (hr1 : ∀ i, r i < 1) (i j : Fin d) :
    Summable (fun k : ℕ =>
      mixedExpTailCode T r i k * star (mixedExpTailCode T r j k)) := by
  have hterm : ∀ k : ℕ,
      mixedExpTailCode T r i k * star (mixedExpTailCode T r j k) =
        ∑ a : Fin d, ∑ b : Fin d,
          T i a * star (T j b) * (expTailCode r a k * star (expTailCode r b k)) := by
    intro k
    unfold mixedExpTailCode
    rw [star_sum]
    simp only [star_mul]
    rw [Finset.sum_mul_sum]
    apply Finset.sum_congr rfl
    intro a _
    apply Finset.sum_congr rfl
    intro b _
    ring
  rw [show (fun k : ℕ =>
      mixedExpTailCode T r i k * star (mixedExpTailCode T r j k)) =
      (fun k : ℕ => ∑ a : Fin d, ∑ b : Fin d,
        T i a * star (T j b) * (expTailCode r a k * star (expTailCode r b k))) from funext hterm]
  apply summable_sum
  intro a _
  apply summable_sum
  intro b _
  exact (expTailCode_product_summable r hr0 hr1 a b).mul_left _

private lemma mixedExpTailCode_inner_eq {d : ℕ}
    (T : Matrix (Fin d) (Fin d) ℂ) (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 ≤ r i) (hr1 : ∀ i, r i < 1) (i j : Fin d) :
    (∑' k : ℕ,
      mixedExpTailCode T r i k * star (mixedExpTailCode T r j k)) =
      ∑ a : Fin d, ∑ b : Fin d,
        T i a * star (T j b) * (((1 - r a * r b)⁻¹ : ℝ) : ℂ) := by
  have hterm : ∀ k : ℕ,
      mixedExpTailCode T r i k * star (mixedExpTailCode T r j k) =
        ∑ a : Fin d, ∑ b : Fin d,
          T i a * star (T j b) * (expTailCode r a k * star (expTailCode r b k)) := by
    intro k
    unfold mixedExpTailCode
    rw [star_sum]
    simp only [star_mul]
    rw [Finset.sum_mul_sum]
    apply Finset.sum_congr rfl
    intro a _
    apply Finset.sum_congr rfl
    intro b _
    ring
  rw [show (fun k : ℕ =>
      mixedExpTailCode T r i k * star (mixedExpTailCode T r j k)) =
      (fun k : ℕ => ∑ a : Fin d, ∑ b : Fin d,
        T i a * star (T j b) * (expTailCode r a k * star (expTailCode r b k))) from funext hterm]
  rw [sum_finset_tsum_swap_complex
    (fun a b k => T i a * star (T j b) * (expTailCode r a k * star (expTailCode r b k)))
    (fun a b => (expTailCode_product_summable r hr0 hr1 a b).mul_left _)]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  rw [tsum_mul_left]
  rw [expTailCode_inner r hr0 hr1 a b]

private lemma lowdinMatrix_gram_entry {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) (i j : Fin d) :
    (∑ a : Fin d, ∑ b : Fin d,
      lowdinMatrix r hr0 hr1 hrinj i a *
        ((cauchyGram r a b : ℝ) : ℂ) *
        lowdinMatrix r hr0 hr1 hrinj j b) =
      if i = j then (1 : ℂ) else 0 := by
  have h := congr_fun (congr_fun (lowdinMatrix_orthonormal_gram r hr0 hr1 hrinj) i) j
  simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply,
    Finset.sum_mul, Matrix.map_apply, cauchyGram] at h
  rw [Finset.sum_comm] at h
  exact h

/-- Arbitrary-dimensional orthonormal exponential-tail code obtained by the
real positive-definite Lowdin inverse square root. -/
noncomputable def tailIsometricCode {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) : IsometricCode d where
  vec := mixedExpTailCode (lowdinMatrix r hr0 hr1 hrinj) r
  summable_normSq := by
    intro i
    have hprod := mixedExpTailCode_product_summable (lowdinMatrix r hr0 hr1 hrinj)
      r (fun k => le_of_lt (hr0 k)) hr1 i i
    have hre : Summable (fun k : ℕ =>
        Complex.reCLM (mixedExpTailCode (lowdinMatrix r hr0 hr1 hrinj) r i k *
          star (mixedExpTailCode (lowdinMatrix r hr0 hr1 hrinj) r i k))) :=
      hprod.map Complex.reCLM Complex.reCLM.continuous
    have heq : (fun k : ℕ =>
        Complex.normSq (mixedExpTailCode (lowdinMatrix r hr0 hr1 hrinj) r i k)) =
        (fun k : ℕ => Complex.reCLM
          (mixedExpTailCode (lowdinMatrix r hr0 hr1 hrinj) r i k *
            star (mixedExpTailCode (lowdinMatrix r hr0 hr1 hrinj) r i k))) := by
      funext k
      simp [Complex.mul_conj]
    rw [heq]
    exact hre
  orthonormal := by
    intro i j
    have hinner := mixedExpTailCode_inner_eq (lowdinMatrix r hr0 hr1 hrinj) r
      (fun k => le_of_lt (hr0 k)) hr1 i j
    rw [hinner]
    have hstar : ∀ b : Fin d,
        star (lowdinMatrix r hr0 hr1 hrinj j b) =
          lowdinMatrix r hr0 hr1 hrinj j b := by
      intro b
      rw [lowdinMatrix, Matrix.map_apply]
      simp
    have hsum : (∑ a : Fin d, ∑ b : Fin d,
        lowdinMatrix r hr0 hr1 hrinj i a *
          star (lowdinMatrix r hr0 hr1 hrinj j b) *
          ((cauchyGram r a b : ℝ) : ℂ)) =
        ∑ a : Fin d, ∑ b : Fin d,
          lowdinMatrix r hr0 hr1 hrinj i a *
            ((cauchyGram r a b : ℝ) : ℂ) *
            lowdinMatrix r hr0 hr1 hrinj j b := by
      apply Finset.sum_congr rfl
      intro a _
      apply Finset.sum_congr rfl
      intro b _
      rw [hstar b]
      ring
    change (∑ a : Fin d, ∑ b : Fin d,
        lowdinMatrix r hr0 hr1 hrinj i a *
          star (lowdinMatrix r hr0 hr1 hrinj j b) *
          ((cauchyGram r a b : ℝ) : ℂ)) = if i = j then (1 : ℂ) else 0
    rw [hsum]
    exact lowdinMatrix_gram_entry r hr0 hr1 hrinj i j

/-- Headline general-`d` cofinite-tail recovery for the Lowdin orthonormal code. -/
theorem tailIsometricCode_cofinite_recovery {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) (S : Finset ℕ) (c : Fin d → ℂ) :
    (expTailDecoder r S
        (encodeRadiation (tailIsometricCode r hr0 hr1 hrinj).vec c)) ᵥ*
        (lowdinMatrix r hr0 hr1 hrinj)⁻¹ = c := by
  have hdet : IsUnit (lowdinMatrix r hr0 hr1 hrinj).det :=
    lowdinMatrix_det_isUnit r hr0 hr1 hrinj
  have hne : ∀ i, r i ≠ 0 := fun i => ne_of_gt (hr0 i)
  exact mixedCode_cofinite_recovery (lowdinMatrix r hr0 hr1 hrinj) hdet r hne hrinj S c

/-- Headline general-`d` cofinite-tail uniqueness for the Lowdin orthonormal code. -/
theorem tailIsometricCode_cofinite_injective {d : ℕ} (r : Fin d → ℝ)
    (hr0 : ∀ i, 0 < r i) (hr1 : ∀ i, r i < 1)
    (hrinj : Function.Injective r) (S : Finset ℕ) (c₁ c₂ : Fin d → ℂ)
    (hagree : ∀ k, k ∉ S →
      encodeRadiation (tailIsometricCode r hr0 hr1 hrinj).vec c₁ k =
        encodeRadiation (tailIsometricCode r hr0 hr1 hrinj).vec c₂ k) :
    c₁ = c₂ := by
  have hdet : IsUnit (lowdinMatrix r hr0 hr1 hrinj).det :=
    lowdinMatrix_det_isUnit r hr0 hr1 hrinj
  have hne : ∀ i, r i ≠ 0 := fun i => ne_of_gt (hr0 i)
  exact mixedCode_cofinite_injective (lowdinMatrix r hr0 hr1 hrinj) hdet r hne hrinj S c₁ c₂ hagree

/-! ## 6. Explicit orthonormal `IsometricCode 2` with cofinite-tail recovery -/

/-- Two distinct decay rates `r₀ = 1/2`, `r₁ = 1/3`. -/
noncomputable def tailRates2 (i : Fin 2) : ℝ :=
  if i = 0 then (1 : ℝ) / 2 else (1 : ℝ) / 3

/-- Exact Gram–Schmidt lower-triangular orthonormalization matrix `T₂` for
`tailRates2` (`⟨f₀, f₀⟩ = 4/3`, `⟨f₀, f₁⟩ = 6/5`, `⟨f₁, f₁⟩ = 9/8`, so
`‖f₁ - (9/10) f₀‖² = 9/8 - (81/100)(4/3) = 9/200`, hence `1/‖·‖ = 10√2 / 3`):
- `V₀ = (√3 / 2) f₀`
- `V₁ = (-3√2) f₀ + (10√2 / 3) f₁` -/
noncomputable def gramSchmidt2 : Matrix (Fin 2) (Fin 2) ℂ :=
  fun i j =>
    if i = 0 then
      if j = 0 then (((Real.sqrt 3 / 2 : ℝ) : ℂ)) else 0
    else
      if j = 0 then (((-3 * Real.sqrt 2 : ℝ) : ℂ)) else (((10 * Real.sqrt 2 / 3 : ℝ) : ℂ))

theorem gramSchmidt2_det_isUnit : IsUnit gramSchmidt2.det := by
  have hdet : gramSchmidt2.det = (((Real.sqrt 3 / 2 * (10 * Real.sqrt 2 / 3) : ℝ)) : ℂ) := by
    rw [Matrix.det_fin_two]
    simp [gramSchmidt2]
  rw [isUnit_iff_ne_zero, hdet]
  exact Complex.ofReal_ne_zero.mpr (by positivity)

theorem tailRates2_ne_zero : ∀ i : Fin 2, tailRates2 i ≠ 0 := by
  intro i
  fin_cases i <;> norm_num [tailRates2]

theorem tailRates2_injective : Function.Injective tailRates2 := by
  intro i j hij
  fin_cases i <;> fin_cases j
  · rfl
  · exfalso; norm_num [tailRates2] at hij
  · exfalso; norm_num [tailRates2] at hij
  · rfl

/-- Real coefficients of `gramSchmidt2`. -/
private noncomputable def gramSchmidt2Real (i j : Fin 2) : ℝ :=
  if i = 0 then
    if j = 0 then Real.sqrt 3 / 2 else 0
  else
    if j = 0 then -3 * Real.sqrt 2 else 10 * Real.sqrt 2 / 3

/-- Real-valued orthonormalized exponential-tail modes. -/
private noncomputable def tailReal2 (i : Fin 2) (k : ℕ) : ℝ :=
  ∑ m : Fin 2, gramSchmidt2Real i m * (tailRates2 m) ^ k

private lemma mixedExpTail2_eq_ofReal (i : Fin 2) (k : ℕ) :
    mixedExpTailCode gramSchmidt2 tailRates2 i k = ((tailReal2 i k : ℝ) : ℂ) := by
  unfold mixedExpTailCode tailReal2 expTailCode
  rw [Complex.ofReal_sum]
  refine Finset.sum_congr rfl ?_
  intro m _
  fin_cases i <;> fin_cases m <;>
    simp [gramSchmidt2, gramSchmidt2Real]

private lemma summable_real_geom_pair (a b : Fin 2) :
    Summable (fun k : ℕ => (tailRates2 a * tailRates2 b) ^ k) := by
  apply summable_geometric_of_lt_one
  · fin_cases a <;> fin_cases b <;> norm_num [tailRates2]
  · fin_cases a <;> fin_cases b <;> norm_num [tailRates2]

private lemma tsum_real_geom_pair (a b : Fin 2) :
    (∑' k : ℕ, (tailRates2 a * tailRates2 b) ^ k) = (1 - tailRates2 a * tailRates2 b)⁻¹ := by
  apply tsum_geometric_of_lt_one
  · fin_cases a <;> fin_cases b <;> norm_num [tailRates2]
  · fin_cases a <;> fin_cases b <;> norm_num [tailRates2]

private lemma tailReal2_prod_expand (i j : Fin 2) (k : ℕ) :
    tailReal2 i k * tailReal2 j k =
      ∑ a : Fin 2, ∑ b : Fin 2,
        (gramSchmidt2Real i a * gramSchmidt2Real j b) * (tailRates2 a * tailRates2 b) ^ k := by
  unfold tailReal2
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl ?_
  intro a _
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro b _
  rw [mul_pow]
  ring

private lemma tailReal2_summable_prod (i j : Fin 2) :
    Summable (fun k : ℕ => tailReal2 i k * tailReal2 j k) := by
  simp_rw [tailReal2_prod_expand i j]
  refine summable_sum (fun a _ => summable_sum (fun b _ => ?_))
  exact (summable_real_geom_pair a b).mul_left _

private lemma tailReal2_tsum_prod (i j : Fin 2) :
    (∑' k : ℕ, tailReal2 i k * tailReal2 j k) = if i = j then (1 : ℝ) else 0 := by
  simp_rw [tailReal2_prod_expand i j]
  rw [Summable.tsum_finsetSum (fun a _ =>
    summable_sum (fun b _ => (summable_real_geom_pair a b).mul_left _))]
  have hinner : ∀ a : Fin 2,
      (∑' k : ℕ, ∑ b : Fin 2,
        (gramSchmidt2Real i a * gramSchmidt2Real j b) * (tailRates2 a * tailRates2 b) ^ k) =
        ∑ b : Fin 2, (gramSchmidt2Real i a * gramSchmidt2Real j b) *
          (1 - tailRates2 a * tailRates2 b)⁻¹ := by
    intro a
    rw [Summable.tsum_finsetSum (fun b _ => (summable_real_geom_pair a b).mul_left _)]
    refine Finset.sum_congr rfl ?_
    intro b _
    rw [tsum_mul_left, tsum_real_geom_pair]
  simp_rw [hinner]
  have hsq3 : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)
  have hsq2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_two, gramSchmidt2Real, tailRates2] <;>
    nlinarith

/-- Explicit orthonormal `IsometricCode 2` built by Gram–Schmidt from the
exponential-tail modes `r₀ = 1/2`, `r₁ = 1/3`. -/
noncomputable def tailIsometricCode2 : IsometricCode 2 where
  vec := mixedExpTailCode gramSchmidt2 tailRates2
  summable_normSq := by
    intro i
    have hnorm : ∀ k : ℕ,
        Complex.normSq (mixedExpTailCode gramSchmidt2 tailRates2 i k) =
          tailReal2 i k * tailReal2 i k := by
      intro k
      rw [mixedExpTail2_eq_ofReal, Complex.normSq_ofReal]
    simp_rw [hnorm]
    exact tailReal2_summable_prod i i
  orthonormal := by
    intro i j
    have hprod : ∀ k : ℕ,
        mixedExpTailCode gramSchmidt2 tailRates2 i k *
          star (mixedExpTailCode gramSchmidt2 tailRates2 j k) =
          (((tailReal2 i k * tailReal2 j k : ℝ)) : ℂ) := by
      intro k
      rw [mixedExpTail2_eq_ofReal, mixedExpTail2_eq_ofReal,
          Complex.star_def, Complex.conj_ofReal]
      push_cast
      rfl
    simp_rw [hprod]
    rw [← Complex.ofReal_tsum, tailReal2_tsum_prod]
    split_ifs <;> simp

/-- **Combined AMPS-isometric + Strong-Multiplicity-One cofinite-tail theorem:**
There exists an explicit orthonormal `IsometricCode 2` (`tailIsometricCode2`)
whose radiation encoding uniquely recovers every logical interior state even
after erasing **any** finite set `S : Finset ℕ` of Hawking radiation modes. -/
theorem tailIsometricCode2_cofinite_recovery (S : Finset ℕ) (c : Fin 2 → ℂ) :
    (expTailDecoder tailRates2 S (encodeRadiation tailIsometricCode2.vec c)) ᵥ*
      gramSchmidt2⁻¹ = c :=
  mixedCode_cofinite_recovery gramSchmidt2 gramSchmidt2_det_isUnit
    tailRates2 tailRates2_ne_zero tailRates2_injective S c

theorem tailIsometricCode2_cofinite_injective (S : Finset ℕ) (c₁ c₂ : Fin 2 → ℂ)
    (hagree : ∀ k, k ∉ S →
      encodeRadiation tailIsometricCode2.vec c₁ k =
        encodeRadiation tailIsometricCode2.vec c₂ k) :
    c₁ = c₂ :=
  mixedCode_cofinite_injective gramSchmidt2 gramSchmidt2_det_isUnit
    tailRates2 tailRates2_ne_zero tailRates2_injective S c₁ c₂ hagree

#print axioms canonicalCode_erased_by_finite_set
#print axioms canonicalCode_not_cofinite_injective
#print axioms expTailCode_summable_normSq
#print axioms expTailCode_inner
#print axioms cauchyGram_quadForm_eq_tsum
#print axioms cauchyGram_posDef
#print axioms cauchyGram_mulVec_ne_zero
#print axioms cauchyGram_det_ne_zero
#print axioms cauchyGram_det_isUnit
#print axioms cauchyGram_isHermitian
#print axioms cauchyGram_posDef_matrix
#print axioms lowdinMatrix_orthonormal_gram
#print axioms lowdinMatrix_det_isUnit
#print axioms tailIsometricCode_cofinite_recovery
#print axioms tailIsometricCode_cofinite_injective
#print axioms expTailCode_linearIndependent
#print axioms shiftedVandermonde_det
#print axioms shiftedVandermonde_det_ne_zero
#print axioms expTail_cofinite_recovery
#print axioms expTail_cofinite_injective
#print axioms mixedCode_cofinite_recovery
#print axioms mixedCode_cofinite_injective
#print axioms tailIsometricCode2_cofinite_recovery
#print axioms tailIsometricCode2_cofinite_injective

end WavetimeP2