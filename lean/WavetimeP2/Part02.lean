import WavetimeP2.Part01

/-!
# Wavetime Paper 2 — Part 02
Track 2: ADM multipole kinetic split, variational Hamiltonian and momentum
constraints, FRW and TT reductions, and the (unconditional) 3D heat-kernel
coefficients `a₀ = 1`, `a₁ = R^(3)/6` on the round 3-sphere.
-/

namespace WavetimeP2

open scoped BigOperators
open Filter Topology

/-! ## ADM kinetic multipole split -/

/-- Euclidean trace `K = ∑_i K_ii`. -/
noncomputable def tr3 (K : Fin 3 → Fin 3 → ℝ) : ℝ := ∑ i : Fin 3, K i i

/-- Euclidean contraction `K_ij K_ij`. -/
noncomputable def norm3 (K : Fin 3 → Fin 3 → ℝ) : ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3, K i j * K i j

/-- Traceless part `K̃_ij = K_ij - (1/3) K δ_ij` in an orthonormal frame. -/
noncomputable def traceless3 (K : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  K i j - (1 / 3 : ℝ) * tr3 K * delta3 i j

/-- Shear contraction `K̃_ij K̃_ij`. -/
noncomputable def shearNorm3 (K : Fin 3 → Fin 3 → ℝ) : ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3, traceless3 K i j * traceless3 K i j

/-- The sign-flipped ℓ = 0 vs. ℓ = 1,2 kinetic split in an orthonormal frame. -/
theorem adm_kinetic_multipole_split (K : Fin 3 → Fin 3 → ℝ) :
    norm3 K - (tr3 K) ^ 2 =
      -(2 / 3 : ℝ) * (tr3 K) ^ 2 + shearNorm3 K := by
  simp [norm3, tr3, shearNorm3, traceless3, delta3, Fin.sum_univ_three]
  ring

/-- Diagonal metric trace `K = γ^{ij} K_ij` for `γ_ij = diag(g_i)`. -/
noncomputable def metricTraceDiag (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ) : ℝ :=
  ∑ i : Fin 3, K i i / g i

/-- Diagonal metric contraction `K_ij K^{ij}` for symmetric `K`. -/
noncomputable def metricKnormDiag (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ) : ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3, K i j * K i j / (g i * g j)

/-- Traceless extrinsic curvature with respect to `diag(g)`. -/
noncomputable def tracelessDiag (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ)
    (i j : Fin 3) : ℝ :=
  K i j - (1 / 3 : ℝ) * (if i = j then g i else 0) * metricTraceDiag g K

/-- Shear norm with respect to `diag(g)`. -/
noncomputable def shearNormDiag (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ) : ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3,
    (tracelessDiag g K i j) ^ 2 / (g i * g j)

/-- General diagonal-metric version of the multipole kinetic split. -/
theorem adm_kinetic_multipole_split_diag (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ)
    (hg : ∀ i, g i ≠ 0) :
    metricKnormDiag g K - (metricTraceDiag g K) ^ 2 =
      -(2 / 3 : ℝ) * (metricTraceDiag g K) ^ 2 + shearNormDiag g K := by
  simp [metricKnormDiag, metricTraceDiag, shearNormDiag, tracelessDiag,
    delta3, Fin.sum_univ_three]
  field_simp [hg 0, hg 1, hg 2]
  ring

/-- The shear (ℓ = 1,2) contribution is nonnegative for a positive metric. -/
theorem shearNormDiag_nonneg (g : Fin 3 → ℝ) (K : Fin 3 → Fin 3 → ℝ)
    (hg : ∀ i, 0 < g i) : 0 ≤ shearNormDiag g K := by
  unfold shearNormDiag
  apply Finset.sum_nonneg
  intro i _
  apply Finset.sum_nonneg
  intro j _
  apply div_nonneg (sq_nonneg _)
  exact mul_nonneg (le_of_lt (hg i)) (le_of_lt (hg j))

/-- The monopole (ℓ = 0) kinetic term is nonpositive. -/
theorem monopoleKinetic_nonpos (Ktr : ℝ) :
    -(2 / 3 : ℝ) * Ktr ^ 2 ≤ 0 := by
  nlinarith [sq_nonneg Ktr]

/-! ## ADM tick variation and the Hamiltonian constraint -/

/-- ADM Lagrangian density as a function of the tick `τ`, with
`K_ij = E_ij/(2τ)` and `E_ij` τ-independent:
`L(τ) = √γ/(16πG) [ (E_ijE^ij - E²)/(4τ) + τ(R - 2Λ) ] - τ√γ ρ`. -/
noncomputable def admLagrangian (sqrtG G R Lam rho EijE E2 τ : ℝ) : ℝ :=
  sqrtG / (16 * Real.pi * G) *
      ((1 / (4 * τ)) * (EijE - E2) + τ * (R - 2 * Lam)) - τ * sqrtG * rho

/-- Exact `τ`-derivative of the ADM Lagrangian. -/
theorem admLagrangian_hasDerivAt (sqrtG G R Lam rho EijE E2 τ : ℝ) (hτ : τ ≠ 0) :
    HasDerivAt (fun t : ℝ => admLagrangian sqrtG G R Lam rho EijE E2 t)
      (sqrtG / (16 * Real.pi * G) *
          (-(EijE - E2) / (4 * τ ^ 2) + (R - 2 * Lam)) - sqrtG * rho) τ := by
  unfold admLagrangian
  set c := sqrtG / (16 * Real.pi * G)
  set A := (EijE - E2) / 4
  have h1 : HasDerivAt (fun t : ℝ => A / t) (-(A) / τ ^ 2) τ := by
    have hinv : HasDerivAt (fun t : ℝ => t⁻¹) (-(τ ^ 2)⁻¹) τ := by
      simpa using hasDerivAt_inv hτ
    have hmul := hinv.const_mul A
    have hval : A * (-(τ ^ 2)⁻¹) = -(A) / τ ^ 2 := by
      field_simp [hτ]
    rw [← hval]
    simpa [div_eq_mul_inv] using hmul
  have h2 : HasDerivAt (fun t : ℝ => t * (R - 2 * Lam)) (R - 2 * Lam) τ := by
    simpa using (hasDerivAt_id τ).mul_const (R - 2 * Lam)
  have hsum := (h1.add h2).const_mul c
  have hlin : HasDerivAt (fun t : ℝ => t * (sqrtG * rho)) (sqrtG * rho) τ := by
    simpa using (hasDerivAt_id τ).mul_const (sqrtG * rho)
  have hsub := hsum.sub hlin
  convert hsub using 1
  · ext t; simp; ring
  · ring

/-- Stationarity of the ADM tick action is equivalent to the Hamiltonian
constraint: `R + K² - K_ijK^ij = 16πGρ + 2Λ`, where
`K_ijK^ij - K² = (EijE - E2)/(4τ²)`. -/
theorem adm_hamiltonian_from_tick_variation {sqrtG G R Lam rho EijE E2 τ : ℝ}
    (hτ : τ ≠ 0) (hsqrt : sqrtG ≠ 0) (hG : G ≠ 0) :
    HasDerivAt (fun t : ℝ => admLagrangian sqrtG G R Lam rho EijE E2 t) 0 τ ↔
      R - (EijE - E2) / (4 * τ ^ 2) = 16 * Real.pi * G * rho + 2 * Lam := by
  have hderiv := admLagrangian_hasDerivAt sqrtG G R Lam rho EijE E2 τ hτ
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have hiff : sqrtG / (16 * Real.pi * G) *
        (-(EijE - E2) / (4 * τ ^ 2) + (R - 2 * Lam)) - sqrtG * rho = 0 ↔
      R - (EijE - E2) / (4 * τ ^ 2) = 16 * Real.pi * G * rho + 2 * Lam := by
    constructor
    · intro h
      field_simp [hG, hpi, hτ] at h
      have h2 : sqrtG * (-(EijE - E2) + 4 * τ ^ 2 * (R - 2 * Lam) -
          16 * Real.pi * G * 4 * τ ^ 2 * rho) = 0 := by
        nlinarith [h]
      have h3 : -(EijE - E2) + 4 * τ ^ 2 * (R - 2 * Lam) -
          16 * Real.pi * G * 4 * τ ^ 2 * rho = 0 := by
        rcases mul_eq_zero.mp h2 with hs | hz
        · exact absurd hs hsqrt
        · exact hz
      have hτ2 : τ ^ 2 ≠ 0 := pow_ne_zero 2 hτ
      field_simp [hτ2]
      linarith
    · intro h
      have hτ2 : τ ^ 2 ≠ 0 := pow_ne_zero 2 hτ
      have hmul := congrArg (fun z => 4 * τ ^ 2 * z) h
      field_simp [hτ2] at hmul
      field_simp [hG, hpi, hτ2]
      ring_nf at hmul ⊢
      linear_combination sqrtG * hmul
  constructor
  · intro h0
    have huniq := (hderiv.unique h0)
    exact hiff.mp huniq
  · intro h
    have hd0 : sqrtG / (16 * Real.pi * G) *
          (-(EijE - E2) / (4 * τ ^ 2) + (R - 2 * Lam)) - sqrtG * rho = 0 :=
      hiff.mpr h
    rw [show (0 : ℝ) = sqrtG / (16 * Real.pi * G) *
          (-(EijE - E2) / (4 * τ ^ 2) + (R - 2 * Lam)) - sqrtG * rho from hd0.symm]
    exact hderiv

/-! ## Momentum constraint from shift variation -/

/-- One-dimensional summation by parts on a finite type with a shift
equivalence `σ`. -/
theorem sum_by_parts_equiv {G : Type*} [Fintype G] (σ : G ≃ G) (f g : G → ℝ) :
    ∑ x, f x * (g (σ x) - g x) =
      ∑ x, (f (σ.symm x) - f x) * g x := by
  have h1 : ∑ x, f x * g (σ x) = ∑ x, f (σ.symm x) * g x := by
    have h := Equiv.sum_comp σ (fun y => f (σ.symm y) * g y)
    simpa using h
  calc ∑ x, f x * (g (σ x) - g x)
      = ∑ x, f x * g (σ x) - ∑ x, f x * g x := by
        simp [mul_sub, Finset.sum_sub_distrib]
    _ = ∑ x, f (σ.symm x) * g x - ∑ x, f x * g x := by rw [h1]
    _ = ∑ x, (f (σ.symm x) - f x) * g x := by
        simp [sub_mul, Finset.sum_sub_distrib]

/-- The momentum integrand with discrete shift derivatives. -/
def momVariation {G : Type*} [Fintype G] (σ : Fin 3 → G ≃ G)
    (π : Fin 3 → Fin 3 → G → ℝ) (δβ : Fin 3 → G → ℝ) : ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3, ∑ x : G,
    π i j x * ((δβ j (σ i x) - δβ j x) + (δβ i (σ j x) - δβ i x))

/-- Discrete divergence of the momentum density. -/
def divPi {G : Type*} (σ : Fin 3 → G ≃ G) (π : Fin 3 → Fin 3 → G → ℝ)
    (i j : Fin 3) (x : G) : ℝ :=
  π i j ((σ i).symm x) - π i j x

/-- Splitting the symmetric shift variation into two equal pieces and applying
summation by parts. -/
theorem momVariation_eq_two_div {G : Type*} [Fintype G] (σ : Fin 3 → G ≃ G)
    (π : Fin 3 → Fin 3 → G → ℝ) (hπsym : ∀ i j x, π i j x = π j i x)
    (δβ : Fin 3 → G → ℝ) :
    momVariation σ π δβ =
      2 * ∑ x : G, ∑ j : Fin 3, (∑ i : Fin 3, divPi σ π i j x) * δβ j x := by
  unfold momVariation
  have hsplit : ∀ i j : Fin 3,
      ∑ x : G, π i j x * ((δβ j (σ i x) - δβ j x) + (δβ i (σ j x) - δβ i x)) =
        (∑ x : G, π i j x * (δβ j (σ i x) - δβ j x)) +
        (∑ x : G, π i j x * (δβ i (σ j x) - δβ i x)) := by
    intro i j
    simp [mul_add, Finset.sum_add_distrib]
  simp_rw [hsplit, Finset.sum_add_distrib]
  have hA : (∑ i : Fin 3, ∑ j : Fin 3, ∑ x : G,
        π i j x * (δβ j (σ i x) - δβ j x)) =
      ∑ i : Fin 3, ∑ j : Fin 3, ∑ x : G, divPi σ π i j x * δβ j x := by
    apply Finset.sum_congr rfl; intro i _
    apply Finset.sum_congr rfl; intro j _
    exact sum_by_parts_equiv (σ i) (fun x => π i j x) (fun x => δβ j x)
  have hBA : (∑ i : Fin 3, ∑ j : Fin 3, ∑ x : G,
        π i j x * (δβ i (σ j x) - δβ i x)) =
      ∑ i : Fin 3, ∑ j : Fin 3, ∑ x : G, π i j x * (δβ j (σ i x) - δβ j x) := by
    calc ∑ i : Fin 3, ∑ j : Fin 3, ∑ x : G, π i j x * (δβ i (σ j x) - δβ i x)
        = ∑ i : Fin 3, ∑ j : Fin 3, ∑ x : G, π j i x * (δβ j (σ i x) - δβ j x) := by
          rw [Finset.sum_comm]
      _ = ∑ i : Fin 3, ∑ j : Fin 3, ∑ x : G, π i j x * (δβ j (σ i x) - δβ j x) := by
          apply Finset.sum_congr rfl; intro i _
          apply Finset.sum_congr rfl; intro j _
          apply Finset.sum_congr rfl; intro x _
          rw [hπsym j i x]
  rw [hBA, hA]
  have hsum : (∑ i : Fin 3, ∑ j : Fin 3, ∑ x : G, divPi σ π i j x * δβ j x) =
      ∑ x : G, ∑ j : Fin 3, (∑ i : Fin 3, divPi σ π i j x) * δβ j x := by
    calc ∑ i : Fin 3, ∑ j : Fin 3, ∑ x : G, divPi σ π i j x * δβ j x
        = ∑ i : Fin 3, ∑ x : G, ∑ j : Fin 3, divPi σ π i j x * δβ j x := by
          apply Finset.sum_congr rfl; intro i _; rw [Finset.sum_comm]
      _ = ∑ x : G, ∑ i : Fin 3, ∑ j : Fin 3, divPi σ π i j x * δβ j x := by
          rw [Finset.sum_comm]
      _ = ∑ x : G, ∑ j : Fin 3, ∑ i : Fin 3, divPi σ π i j x * δβ j x := by
          apply Finset.sum_congr rfl; intro x _; rw [Finset.sum_comm]
      _ = ∑ x : G, ∑ j : Fin 3, (∑ i : Fin 3, divPi σ π i j x) * δβ j x := by
          apply Finset.sum_congr rfl; intro x _
          apply Finset.sum_congr rfl; intro j _
          rw [Finset.sum_mul]
  rw [hsum]
  ring

/-- Shift variation gives the momentum constraint
`∇_i (K^{ij} - γ^{ij}K) = 8πG J^j` in finite-dimensional summation-by-parts
form. -/
theorem adm_momentum_from_shift_variation {G : Type*} [Fintype G] [DecidableEq G]
    (σ : Fin 3 → G ≃ G) (π : Fin 3 → Fin 3 → G → ℝ)
    (hπsym : ∀ i j x, π i j x = π j i x) (J : Fin 3 → G → ℝ)
    (G0 : ℝ) (hG0 : G0 ≠ 0) :
    (∀ δβ : Fin 3 → G → ℝ,
        (1 / (16 * Real.pi * G0)) * momVariation σ π δβ
          - ∑ x : G, ∑ j : Fin 3, J j x * δβ j x = 0) ↔
      ∀ j x, (∑ i : Fin 3, divPi σ π i j x) = 8 * Real.pi * G0 * J j x := by
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  constructor
  · intro h j0 x0
    let δ : Fin 3 → G → ℝ := fun j x =>
      (if j = j0 then 1 else 0) * (if x = x0 then 1 else 0)
    have hδ := h δ
    have hvar : momVariation σ π δ =
        2 * (∑ i : Fin 3, divPi σ π i j0 x0) := by
      rw [momVariation_eq_two_div σ π hπsym]
      simp [δ]
    have hJ : ∑ x : G, ∑ j : Fin 3, J j x * δ j x = J j0 x0 := by
      simp [δ]
    rw [hvar, hJ] at hδ
    have hδ' : 2 * (∑ i : Fin 3, divPi σ π i j0 x0) =
        16 * Real.pi * G0 * J j0 x0 := by
      field_simp [hG0, hpi] at hδ
      nlinarith [hδ]
    have h' : (2 : ℝ) * (∑ i : Fin 3, divPi σ π i j0 x0) =
        (2 : ℝ) * (8 * Real.pi * G0 * J j0 x0) := by
      nlinarith [hδ']
    exact mul_left_cancel₀ (by norm_num : (2 : ℝ) ≠ 0) h'
  · intro hcon δβ
    rw [momVariation_eq_two_div σ π hπsym]
    have hD : ∑ x : G, ∑ j : Fin 3,
        (∑ i : Fin 3, divPi σ π i j x) * δβ j x =
        ∑ x : G, ∑ j : Fin 3, (8 * Real.pi * G0 * J j x) * δβ j x := by
      apply Finset.sum_congr rfl; intro x _
      apply Finset.sum_congr rfl; intro j _
      rw [hcon j x]
    rw [hD]
    have hfac : ∑ x : G, ∑ j : Fin 3, (8 * Real.pi * G0 * J j x) * δβ j x =
        8 * Real.pi * G0 * ∑ x : G, ∑ j : Fin 3, J j x * δβ j x := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl; intro x _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl; intro j _
      ring
    rw [hfac]
    field_simp [hG0, hpi]
    ring

/-! ## FRW reduction -/

/-- FRW extrinsic curvature `K_ij = -H γ_ij = -H a² δ_ij`. -/
noncomputable def frwKij (a H : ℝ) (i j : Fin 3) : ℝ :=
  -H * (a ^ 2 * delta3 i j)

/-- The FRW Hamiltonian constraint reduces to Friedmann's equation. -/
theorem frw_friedmann_from_adm_variation {a H G rho Lam : ℝ} (ha : a ≠ 0) :
    (0 + (metricTraceDiag (fun _ : Fin 3 => a ^ 2) (frwKij a H)) ^ 2 -
        metricKnormDiag (fun _ : Fin 3 => a ^ 2) (frwKij a H) =
      16 * Real.pi * G * rho + 2 * Lam) ↔
      H ^ 2 = 8 * Real.pi * G * rho / 3 + Lam / 3 := by
  have htr : metricTraceDiag (fun _ : Fin 3 => a ^ 2) (frwKij a H) = -3 * H := by
    unfold metricTraceDiag frwKij
    simp [delta3, Fin.sum_univ_three]
    field_simp [ha]
  have hkn : metricKnormDiag (fun _ : Fin 3 => a ^ 2) (frwKij a H) = 3 * H ^ 2 := by
    unfold metricKnormDiag frwKij
    simp [delta3, Fin.sum_univ_three]
    field_simp [ha]
    ring
  rw [htr, hkn]
  constructor <;> intro h <;> linarith

/-- FRW Lagrangian `L(a,ȧ,τ) = (16πG)⁻¹(-6 a ȧ²/τ - 2Λ τ a³)`. -/
noncomputable def frwLagrangian (G Lam a adot τ : ℝ) : ℝ :=
  1 / (16 * Real.pi * G) * (-6 * a * adot ^ 2 / τ - 2 * Lam * τ * a ^ 3)

/-- Derivative of the FRW Lagrangian with respect to the scale factor. -/
theorem frwLagrangian_hasDerivAt_a {G Lam a adot τ : ℝ} (_hG : G ≠ 0) (_hτ : τ ≠ 0) :
    HasDerivAt (fun x : ℝ => frwLagrangian G Lam x adot τ)
      (1 / (16 * Real.pi * G) * (-6 * adot ^ 2 / τ - 6 * Lam * τ * a ^ 2)) a := by
  unfold frwLagrangian
  have h1 : HasDerivAt (fun x : ℝ => -6 * x * adot ^ 2 / τ)
      (-6 * adot ^ 2 / τ) a := by
    have hx : HasDerivAt (fun x : ℝ => x) 1 a := hasDerivAt_id a
    have h := (hx.const_mul (-6 * adot ^ 2)).div_const τ
    simpa [mul_comm, mul_left_comm, mul_assoc] using h
  have h2 : HasDerivAt (fun x : ℝ => -2 * Lam * τ * x ^ 3)
      (-6 * Lam * τ * a ^ 2) a := by
    have hx : HasDerivAt (fun x : ℝ => x ^ 3) (3 * a ^ 2) a := by
      simpa using hasDerivAt_pow 3 a
    have h := hx.const_mul (-2 * Lam * τ)
    convert h using 1 <;> ring
  have hsum := h1.add h2
  have htot : HasDerivAt
      (fun x : ℝ => -6 * x * adot ^ 2 / τ - 2 * Lam * τ * x ^ 3)
      (-6 * adot ^ 2 / τ - 6 * Lam * τ * a ^ 2) a := by
    convert hsum using 1 <;> first | (ext x; simp only [Pi.add_apply]; ring) | ring
  have h := htot.const_mul (1 / (16 * Real.pi * G))
  convert h using 1 <;> first | (ext x; simp only [Pi.mul_apply]; ring) | ring

/-- Derivative of the FRW Lagrangian with respect to the velocity `ȧ`. -/
theorem frwLagrangian_hasDerivAt_adot {G Lam a adot τ : ℝ} (_hG : G ≠ 0) (_hτ : τ ≠ 0) :
    HasDerivAt (fun x : ℝ => frwLagrangian G Lam a x τ)
      (1 / (16 * Real.pi * G) * (-12 * a * adot / τ)) adot := by
  unfold frwLagrangian
  have h1 : HasDerivAt (fun x : ℝ => -6 * a * x ^ 2 / τ)
      (-12 * a * adot / τ) adot := by
    have hx : HasDerivAt (fun x : ℝ => x ^ 2) (2 * adot) adot := by
      simpa using hasDerivAt_pow 2 adot
    have h := (hx.const_mul (-6 * a)).div_const τ
    convert h using 1 <;> first | (ext x; ring) | ring
  have h2 : HasDerivAt (fun x : ℝ => -2 * Lam * τ * a ^ 3) 0 adot := by
    have h := hasDerivAt_const adot (-2 * Lam * τ * a ^ 3)
    convert h using 1
  have hsum := h1.add h2
  have htot : HasDerivAt
      (fun x : ℝ => -6 * a * x ^ 2 / τ - 2 * Lam * τ * a ^ 3)
      (-12 * a * adot / τ) adot := by
    convert hsum using 1 <;> first | (ext x; simp only [Pi.add_apply]; ring) | ring
  have h := htot.const_mul (1 / (16 * Real.pi * G))
  convert h using 1 <;> first | (ext x; simp only [Pi.mul_apply]; ring) | ring

/-- Exact Euler–Lagrange derivative pieces of `frwLagrangian` at `τ = 1`. -/
theorem frwLagrangian_euler_lagrange_pieces {G Lam a v : ℝ} (hG : G ≠ 0) :
    deriv (fun x : ℝ => frwLagrangian G Lam x v 1) a =
        1 / (16 * Real.pi * G) * (-6 * v ^ 2 - 6 * Lam * a ^ 2) ∧
      deriv (fun x : ℝ => frwLagrangian G Lam a x 1) v =
        1 / (16 * Real.pi * G) * (-12 * a * v) := by
  constructor
  · simpa using (frwLagrangian_hasDerivAt_a (G := G) (Lam := Lam) (a := a)
      (adot := v) (τ := 1) hG one_ne_zero).deriv
  · simpa using (frwLagrangian_hasDerivAt_adot (G := G) (Lam := Lam) (a := a)
      (adot := v) (τ := 1) hG one_ne_zero).deriv

/-- Euler–Lagrange reduction of the FRW action at `τ = 1` gives
`ä/a = Λ/3 - (4πG/3)(ρ + 3p)`. -/
theorem frw_accel_from_euler_lagrange {G Lam rho p a v acc : ℝ}
    (hG : 0 < G) (ha : 0 < a)
    (hFried : v ^ 2 / a ^ 2 = 8 * Real.pi * G * rho / 3 + Lam / 3)
    (hEL : -(6 / (16 * Real.pi * G)) * (v ^ 2 + 2 * a * acc)
        + (6 * Lam / (16 * Real.pi * G)) * a ^ 2 - 3 * a ^ 2 * p = 0) :
    acc / a = Lam / 3 - (4 * Real.pi * G / 3) * (rho + 3 * p) := by
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have hGne : G ≠ 0 := ne_of_gt hG
  have hane : a ≠ 0 := ne_of_gt ha
  have hF : v ^ 2 = a ^ 2 * (8 * Real.pi * G * rho / 3 + Lam / 3) := by
    field_simp [hane] at hFried ⊢
    linarith
  have hEL' := hEL
  field_simp [hGne, hpi, hane] at hEL' ⊢
  nlinarith [hF]

/-! ## TT wave action reduction -/

/-- TT polarisation matrix with `h_+ = hp`, `h_× = hx`, traceless and
z-transverse. -/
def ttH (hp hx : ℝ) (i j : Fin 3) : ℝ :=
  if i = 0 ∧ j = 0 then hp
  else if i = 1 ∧ j = 1 then -hp
  else if (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) then hx
  else 0

/-- TT matrix is traceless. -/
theorem ttH_trace_zero (hp hx : ℝ) :
    ∑ i : Fin 3, ttH hp hx i i = 0 := by
  unfold ttH
  simp [Fin.sum_univ_three]

/-- TT matrix is transverse in the `z` direction. -/
theorem ttH_transverse (hp hx : ℝ) (i : Fin 3) :
    ttH hp hx i 2 = 0 := by
  fin_cases i <;> simp [ttH]

/-- Kinetic contraction `K_ijK^ij = 1/2(ḣ_+² + ḣ_×²)` with
`K_ij = ½ ∂_t h_ij`. -/
theorem tt_kinetic_contraction (hpd hxd : ℝ) :
    ∑ i : Fin 3, ∑ j : Fin 3,
      ((1 / 2 : ℝ) * ttH hpd hxd i j) * ((1 / 2 : ℝ) * ttH hpd hxd i j) =
        1 / 2 * (hpd ^ 2 + hxd ^ 2) := by
  unfold ttH
  simp [Fin.sum_univ_three]
  ring

/-- Linearized curvature contraction `¼(∂_z h_ij)² = 1/2(h_+'² + h_×'²)`. -/
theorem tt_gradient_contraction (hpz hxz : ℝ) :
    (1 / 4 : ℝ) * (∑ i : Fin 3, ∑ j : Fin 3, ttH hpz hxz i j * ttH hpz hxz i j) =
      1 / 2 * (hpz ^ 2 + hxz ^ 2) := by
  unfold ttH
  simp [Fin.sum_univ_three]
  ring

/-- The quadratic ADM action of a TT mode reduces exactly to Paper 1's
spin-2 wave action `1/(16πG)[½(ḣ_+²+ḣ_×²) - ½(h_+'²+h_×'²)]`. -/
theorem tt_wave_action_from_adm_linearization (hpdot hxdot hpz hxz : ℝ) :
    (∑ i : Fin 3, ∑ j : Fin 3,
        ((1 / 2 : ℝ) * ttH hpdot hxdot i j) * ((1 / 2 : ℝ) * ttH hpdot hxdot i j))
      - (1 / 4 : ℝ) * (∑ i : Fin 3, ∑ j : Fin 3, ttH hpz hxz i j * ttH hpz hxz i j) =
        1 / 2 * (hpdot ^ 2 + hxdot ^ 2) - 1 / 2 * (hpz ^ 2 + hxz ^ 2) := by
  rw [tt_kinetic_contraction, tt_gradient_contraction]

/-! ## 3D heat kernel on the round 3-sphere via Jacobi theta -/

/-- Jacobi theta sum `θ(t) = ∑_{n∈ℤ} e^{-π t n²}`. -/
noncomputable def thetaGauss (t : ℝ) : ℝ :=
  ∑' n : ℤ, Real.exp (-Real.pi * t * (n : ℝ) ^ 2)

/-- Weighted theta sum `∑_{n∈ℤ} n² e^{-π t n²}`. -/
noncomputable def thetaWeighted (t : ℝ) : ℝ :=
  ∑' n : ℤ, ((n : ℝ) ^ 2) * Real.exp (-Real.pi * t * (n : ℝ) ^ 2)

theorem summable_thetaGauss {t : ℝ} (ht : 0 < t) :
    Summable (fun n : ℤ => Real.exp (-Real.pi * t * (n : ℝ) ^ 2)) := by
  have h := HurwitzKernelBounds.summable_f_int 0 (0 : ℝ) ht
  convert h using 1
  ext n
  simp [HurwitzKernelBounds.f_int, mul_comm, mul_left_comm, mul_assoc]

theorem summable_thetaWeighted {t : ℝ} (ht : 0 < t) :
    Summable (fun n : ℤ => ((n : ℝ) ^ 2) * Real.exp (-Real.pi * t * (n : ℝ) ^ 2)) := by
  have h := HurwitzKernelBounds.summable_f_int 2 (0 : ℝ) ht
  convert h using 1
  ext n
  simp [HurwitzKernelBounds.f_int, sq_abs, mul_comm, mul_left_comm, mul_assoc]

/-- Termwise differentiation of the theta series:
`θ'(t) = -π ∑ n² e^{-π t n²}`. -/
theorem thetaGauss_hasDerivAt {t : ℝ} (ht : 0 < t) :
    HasDerivAt thetaGauss (-Real.pi * thetaWeighted t) t := by
  let s : Set ℝ := Set.Ioi (t / 2)
  have hsumm_u : Summable (fun n : ℤ =>
      Real.pi * ((n : ℝ) ^ 2) * Real.exp (-Real.pi * (t / 2) * (n : ℝ) ^ 2)) := by
    have huw := summable_thetaWeighted (by positivity : 0 < t / 2)
    have hmul := huw.mul_left Real.pi
    convert hmul using 1
    ext n
    ring
  have hg : ∀ (n : ℤ) (y : ℝ), y ∈ s →
      HasDerivAt (fun x : ℝ => Real.exp (-Real.pi * x * (n : ℝ) ^ 2))
        (-Real.pi * (n : ℝ) ^ 2 * Real.exp (-Real.pi * y * (n : ℝ) ^ 2)) y := by
    intro n y hy
    have hlin : HasDerivAt (fun x : ℝ => -Real.pi * x * (n : ℝ) ^ 2)
        (-Real.pi * (n : ℝ) ^ 2) y := by
      have h1 : HasDerivAt (fun x : ℝ => x) (1 : ℝ) y := hasDerivAt_id y
      have h2 := h1.const_mul (-Real.pi)
      have h3 := h2.mul_const ((n : ℝ) ^ 2)
      convert h3 using 1
      ring
    have hexp := hlin.exp
    convert hexp using 1
    ring
  have hg' : ∀ (n : ℤ) (y : ℝ), y ∈ s →
      ‖(-Real.pi * (n : ℝ) ^ 2 * Real.exp (-Real.pi * y * (n : ℝ) ^ 2))‖ ≤
        Real.pi * ((n : ℝ) ^ 2) * Real.exp (-Real.pi * (t / 2) * (n : ℝ) ^ 2) := by
    intro n y hy
    have hyge : t / 2 < y := hy
    have hπ : 0 ≤ Real.pi := le_of_lt Real.pi_pos
    have hn2 : 0 ≤ (n : ℝ) ^ 2 := sq_nonneg _
    have hexp_pos : 0 ≤ Real.exp (-Real.pi * y * (n : ℝ) ^ 2) := (Real.exp_pos _).le
    have hnorm : ‖(-Real.pi * (n : ℝ) ^ 2 * Real.exp (-Real.pi * y * (n : ℝ) ^ 2))‖ =
        Real.pi * (n : ℝ) ^ 2 * Real.exp (-Real.pi * y * (n : ℝ) ^ 2) := by
      rw [show (-Real.pi * (n : ℝ) ^ 2 * Real.exp (-Real.pi * y * (n : ℝ) ^ 2)) =
          -(Real.pi * (n : ℝ) ^ 2 * Real.exp (-Real.pi * y * (n : ℝ) ^ 2)) by ring]
      rw [Real.norm_eq_abs, abs_neg, abs_of_nonneg (mul_nonneg (mul_nonneg hπ hn2) hexp_pos)]
    rw [hnorm]
    apply mul_le_mul_of_nonneg_left _ (mul_nonneg hπ hn2)
    apply Real.exp_le_exp.mpr
    have hle : Real.pi * (t / 2) * (n : ℝ) ^ 2 ≤ Real.pi * y * (n : ℝ) ^ 2 := by
      apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
      nlinarith [Real.pi_pos, hyge]
    linarith
  have hy0 : t ∈ s := by change t / 2 < t; linarith
  have hg0 : Summable (fun n : ℤ => Real.exp (-Real.pi * t * (n : ℝ) ^ 2)) :=
    summable_thetaGauss ht
  have hmain := hasDerivAt_tsum_of_isPreconnected hsumm_u isOpen_Ioi
    isPreconnected_Ioi hg hg' hy0 hg0 hy0
  convert hmain using 1
  · ext x; rfl
  · rw [show (∑' n : ℤ, (-Real.pi * (n : ℝ) ^ 2) * Real.exp (-Real.pi * t * (n : ℝ) ^ 2))
        = -Real.pi * (∑' n : ℤ, ((n : ℝ) ^ 2) * Real.exp (-Real.pi * t * (n : ℝ) ^ 2)) by
        rw [← tsum_mul_left]
        congr 1; ext n; ring]
    rfl

/-- Poisson/Jacobi theta symmetry `θ(t) = t^{-1/2} θ(1/t)`. -/
theorem thetaGauss_symm {a : ℝ} (ha : 0 < a) :
    thetaGauss a = a ^ (-(1 / 2 : ℝ)) * thetaGauss (1 / a) := by
  have h := Real.tsum_exp_neg_mul_int_sq (a := a) ha
  have h1 : a ^ (-(1 / 2 : ℝ)) = 1 / a ^ (1 / 2 : ℝ) := by
    rw [Real.rpow_neg (le_of_lt ha)]
    simp [one_div]
  have h2 : thetaGauss (1 / a) =
      ∑' n : ℤ, Real.exp (-Real.pi / a * (n : ℝ) ^ 2) := by
    unfold thetaGauss
    apply tsum_congr
    intro n
    congr 1
    field_simp [ne_of_gt ha]
  rw [h2, h1]
  simpa [thetaGauss] using h

/-- Differentiating the theta functional equation gives the weighted theta
relation
`θ₂(a) = (1/(2π)) a^{-3/2} θ(1/a) - a^{-5/2} θ₂(1/a)`. -/
theorem thetaWeighted_functional {a : ℝ} (ha : 0 < a) :
    thetaWeighted a =
      (1 / (2 * Real.pi)) * a ^ (-(3 / 2 : ℝ)) * thetaGauss (1 / a)
        - a ^ (-(5 / 2 : ℝ)) * thetaWeighted (1 / a) := by
  have hL := thetaGauss_hasDerivAt ha
  have ha1 : 0 < 1 / a := one_div_pos.mpr ha
  have hd1 := thetaGauss_hasDerivAt ha1
  have hinv : HasDerivAt (fun x : ℝ => 1 / x) (-(a ^ 2)⁻¹) a := by
    simpa [one_div] using hasDerivAt_inv (ne_of_gt ha)
  have hcomp : HasDerivAt (fun x : ℝ => thetaGauss (1 / x))
      ((-Real.pi * thetaWeighted (1 / a)) * (-(a ^ 2)⁻¹)) a := by
    exact hd1.comp a hinv
  have hpow : HasDerivAt (fun x : ℝ => x ^ (-(1 / 2 : ℝ)))
      ((-(1 / 2 : ℝ)) * a ^ (-(1 / 2 : ℝ) - 1)) a := by
    simpa using Real.hasDerivAt_rpow_const (x := a) (p := -(1 / 2 : ℝ))
      (Or.inl (ne_of_gt ha))
  have hR := hpow.mul hcomp
  have heq : (fun x : ℝ => thetaGauss x) =ᶠ[nhds a]
      (fun x : ℝ => x ^ (-(1 / 2 : ℝ))) * fun x => thetaGauss (1 / x) := by
    filter_upwards [eventually_gt_nhds ha] with x hx
    simpa using thetaGauss_symm hx
  have hR_theta : HasDerivAt (fun x : ℝ => thetaGauss x)
      ((-(1 / 2 : ℝ)) * a ^ (-(1 / 2 : ℝ) - 1) * thetaGauss (1 / a) +
        a ^ (-(1 / 2 : ℝ)) * ((-Real.pi * thetaWeighted (1 / a)) * (-(a ^ 2)⁻¹))) a := by
    exact hR.congr_of_eventuallyEq heq
  have huniq := hL.unique hR_theta
  have he1 : a ^ (-(1 / 2 : ℝ) - 1) = a ^ (-(3 / 2 : ℝ)) := by
    congr 1; ring
  have he2 : a ^ (-(1 / 2 : ℝ)) * (a ^ 2)⁻¹ = a ^ (-(5 / 2 : ℝ)) := by
    have ha2 : (a ^ 2)⁻¹ = a ^ (-(2 : ℝ)) := by
      rw [← Real.rpow_natCast a 2, ← Real.rpow_neg (le_of_lt ha)]
      rfl
    rw [ha2, ← Real.rpow_add ha]
    congr 1; ring
  rw [he1] at huniq
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have hterm2 : a ^ (-(1 / 2 : ℝ)) *
      (-Real.pi * thetaWeighted (1 / a) * -(a ^ 2)⁻¹) =
      Real.pi * a ^ (-(5 / 2 : ℝ)) * thetaWeighted (1 / a) := by
    calc a ^ (-(1 / 2 : ℝ)) *
          (-Real.pi * thetaWeighted (1 / a) * -(a ^ 2)⁻¹)
        = Real.pi * (a ^ (-(1 / 2 : ℝ)) * (a ^ 2)⁻¹) *
            thetaWeighted (1 / a) := by ring
      _ = Real.pi * a ^ (-(5 / 2 : ℝ)) * thetaWeighted (1 / a) := by rw [he2]
  rw [hterm2] at huniq
  field_simp [hpi] at huniq ⊢
  linarith [huniq]

/-- Express the weighted theta sum as twice the positive-index coordinate sum. -/
theorem thetaWeighted_eq_two_mul_tsum_nat {c : ℝ} (hc : 0 < c) :
    thetaWeighted (c / Real.pi) =
      2 * ∑' n : ℕ, ((n : ℝ) + 1) ^ 2 *
        Real.exp (-c * ((n : ℝ) + 1) ^ 2) := by
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have hsum : Summable (fun n : ℤ => ((n : ℝ) ^ 2) * Real.exp (-c * (n : ℝ) ^ 2)) := by
    have ht : 0 < c / Real.pi := div_pos hc Real.pi_pos
    have h := summable_thetaWeighted ht
    convert h using 1
    ext n
    congr 1
    field_simp [hpi]
  have heven : Function.Even (fun n : ℤ => ((n : ℝ) ^ 2) * Real.exp (-c * (n : ℝ) ^ 2)) := by
    intro n
    simp only [Int.cast_neg, neg_sq]
  have hsplit := tsum_int_eq_zero_add_two_mul_tsum_pnat heven hsum
  have hf0 : ((0 : ℤ) : ℝ) ^ 2 * Real.exp (-c * ((0 : ℤ) : ℝ) ^ 2) = 0 := by simp
  rw [hf0, zero_add] at hsplit
  have hpos : (∑' n : ℕ+, (fun m : ℤ => ((m : ℝ) ^ 2) * Real.exp (-c * (m : ℝ) ^ 2)) n) =
      ∑' n : ℕ, ((n : ℝ) + 1) ^ 2 * Real.exp (-c * ((n : ℝ) + 1) ^ 2) := by
    change (∑' n : ℕ+, ((n : ℕ) : ℝ) ^ 2 *
        Real.exp (-c * ((n : ℕ) : ℝ) ^ 2)) =
      ∑' n : ℕ, ((n : ℝ) + 1) ^ 2 * Real.exp (-c * ((n : ℝ) + 1) ^ 2)
    rw [tsum_pnat_eq_tsum_succ
      (f := fun m : ℕ => ((m : ℝ) ^ 2) * Real.exp (-c * (m : ℝ) ^ 2))]
    apply tsum_congr
    intro n
    simp [Nat.cast_add, Nat.cast_one, add_comm, add_left_comm, add_assoc]
  have htheta : thetaWeighted (c / Real.pi) =
      ∑' n : ℤ, ((n : ℝ) ^ 2) * Real.exp (-c * (n : ℝ) ^ 2) := by
    unfold thetaWeighted
    apply tsum_congr
    intro n
    congr 1
    field_simp [hpi]
  rw [htheta, hsplit, hpos]
  simp [nsmul_eq_mul]

/-- Heat trace on the round 3-sphere:
`Z(ε) = ∑_{k≥0} (k+1)² e^{-ε k(k+2)/r²}`. -/
noncomputable def heatZ3S3 (r ε : ℝ) : ℝ :=
  ∑' k : ℕ, ((k : ℝ) + 1) ^ 2 *
    Real.exp (-ε * ((k : ℝ) * ((k : ℝ) + 2)) / r ^ 2)

/-- Spectral identity `Z(ε) = ½ e^{ε/r²} θ₂(ε/(πr²))` using
`(k+1)² - 1 = k(k+2)`. -/
theorem heatZ3S3_spectral_identity {r ε : ℝ} (hr : r ≠ 0) (hε : 0 < ε) :
    heatZ3S3 r ε =
      (1 / 2) * Real.exp (ε / r ^ 2) *
        thetaWeighted (ε / (Real.pi * r ^ 2)) := by
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have hc : 0 < ε / r ^ 2 := by positivity
  have hb : ε / (Real.pi * r ^ 2) = (ε / r ^ 2) / Real.pi := by
    field_simp [hpi, hr]
  rw [hb, thetaWeighted_eq_two_mul_tsum_nat hc]
  unfold heatZ3S3
  have hterm : ∀ k : ℕ,
      ((k : ℝ) + 1) ^ 2 * Real.exp (-ε * ((k : ℝ) * ((k : ℝ) + 2)) / r ^ 2) =
        Real.exp (ε / r ^ 2) *
          (((k : ℝ) + 1) ^ 2 * Real.exp (-(ε / r ^ 2) * ((k : ℝ) + 1) ^ 2)) := by
    intro k
    have hexp : -ε * ((k : ℝ) * ((k : ℝ) + 2)) / r ^ 2 =
        ε / r ^ 2 - (ε / r ^ 2) * ((k : ℝ) + 1) ^ 2 := by
      field_simp [hr]
      ring
    have hx : Real.exp (-(ε / r ^ 2) * ((k : ℝ) + 1) ^ 2) =
        (Real.exp ((ε / r ^ 2) * ((k : ℝ) + 1) ^ 2))⁻¹ := by
      rw [show -(ε / r ^ 2) * ((k : ℝ) + 1) ^ 2 =
          -((ε / r ^ 2) * ((k : ℝ) + 1) ^ 2) by ring, Real.exp_neg]
    rw [hexp, Real.exp_sub, hx, div_eq_mul_inv]
    ring
  simp_rw [hterm]
  rw [tsum_mul_left]
  ring

/-- Split the unweighted theta sum over `ℤ` into `1 + 2 ∑_{n≥1}`. -/
theorem thetaGauss_eq_one_add_two_mul_tsum_nat {c : ℝ} (hc : 0 < c) :
    thetaGauss (c / Real.pi) = 1 + 2 * ∑' n : ℕ, Real.exp (-c * ((n : ℝ) + 1) ^ 2) := by
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have hsum : Summable (fun n : ℤ => Real.exp (-c * (n : ℝ) ^ 2)) := by
    have ht : 0 < c / Real.pi := div_pos hc Real.pi_pos
    have h := summable_thetaGauss ht
    convert h using 1
    ext n
    congr 1
    field_simp [hpi]
  have heven : Function.Even (fun n : ℤ => Real.exp (-c * (n : ℝ) ^ 2)) := by
    intro n
    simp only [Int.cast_neg, neg_sq]
  have hsplit := tsum_int_eq_zero_add_two_mul_tsum_pnat heven hsum
  have hf0 : Real.exp (-c * ((0 : ℤ) : ℝ) ^ 2) = 1 := by simp
  rw [hf0] at hsplit
  have hpos : (∑' n : ℕ+, (fun m : ℤ => Real.exp (-c * (m : ℝ) ^ 2)) n) =
      ∑' n : ℕ, Real.exp (-c * ((n : ℝ) + 1) ^ 2) := by
    change (∑' n : ℕ+, Real.exp (-c * ((n : ℕ) : ℝ) ^ 2)) =
      ∑' n : ℕ, Real.exp (-c * ((n : ℝ) + 1) ^ 2)
    rw [tsum_pnat_eq_tsum_succ (f := fun m : ℕ => Real.exp (-c * (m : ℝ) ^ 2))]
    apply tsum_congr
    intro n
    simp [Nat.cast_add, Nat.cast_one, add_comm, add_left_comm, add_assoc]
  have htheta : thetaGauss (c / Real.pi) = ∑' n : ℤ, Real.exp (-c * (n : ℝ) ^ 2) := by
    unfold thetaGauss
    apply tsum_congr
    intro n
    congr 1
    field_simp [hpi]
  rw [htheta, hsplit, hpos]
  simp [nsmul_eq_mul]

/-- Explicit exponential decay constant for the weighted theta sum. -/
noncomputable def thetaDecayC : ℝ :=
  2 * (1 + Real.exp (-Real.pi)) / (1 - Real.exp (-Real.pi)) ^ 3

/-- For `t ≥ 1`, the weighted theta sum decays like `e^{-πt}`. -/
theorem thetaWeighted_le_decay {t : ℝ} (ht : 1 ≤ t) :
    thetaWeighted t ≤ thetaDecayC * Real.exp (-Real.pi * t) := by
  set q : ℝ := Real.exp (-Real.pi * t)
  set q0 : ℝ := Real.exp (-Real.pi)
  have hq_nonneg : 0 ≤ q := (Real.exp_pos _).le
  have hq_lt : q < 1 := by
    apply Real.exp_lt_one_iff.mpr
    nlinarith [Real.pi_pos, ht]
  have hq_norm : ‖q‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg hq_nonneg]; exact hq_lt
  have hq0_lt : q0 < 1 := by
    apply Real.exp_lt_one_iff.mpr; nlinarith [Real.pi_pos]
  have hq_le : q ≤ q0 := by
    apply Real.exp_le_exp.mpr; nlinarith [Real.pi_pos, ht]
  have htheta : thetaWeighted t =
      2 * ∑' n : ℕ, ((n : ℝ) + 1) ^ 2 *
        Real.exp (-Real.pi * t * ((n : ℝ) + 1) ^ 2) := by
    have h := thetaWeighted_eq_two_mul_tsum_nat (c := Real.pi * t) (by positivity)
    field_simp [Real.pi_ne_zero] at h
    simpa [mul_comm, mul_left_comm, mul_assoc] using h
  have hle_pointwise : ∀ n : ℕ, ((n : ℝ) + 1) ^ 2 *
        Real.exp (-Real.pi * t * ((n : ℝ) + 1) ^ 2) ≤
      ((n : ℝ) + 1) ^ 2 * q ^ (n + 1) := by
    intro n
    have h1 : ((n : ℝ) + 1) ^ 2 ≥ (n : ℝ) + 1 := by
      have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
      nlinarith [mul_nonneg hn (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1)]
    have h2 : -Real.pi * t * ((n : ℝ) + 1) ^ 2 ≤
        -Real.pi * t * ((n : ℝ) + 1) := by
      have hpt : 0 ≤ Real.pi * t := by positivity
      nlinarith [h1, hpt]
    have hexp := Real.exp_le_exp.mpr h2
    have hqpow : Real.exp (-Real.pi * t * ((n : ℝ) + 1)) = q ^ (n + 1) := by
      rw [show q = Real.exp (-Real.pi * t) from rfl, ← Real.exp_nat_mul]
      congr 1
      push_cast
      ring
    rw [hqpow] at hexp
    exact mul_le_mul_of_nonneg_left hexp (sq_nonneg _)
  have hsum_geom : Summable (fun m : ℕ => (m : ℝ) ^ 2 * q ^ m) :=
    summable_pow_mul_geometric_of_norm_lt_one 2 hq_norm
  have hright_sum : Summable (fun n : ℕ => ((n : ℝ) + 1) ^ 2 * q ^ (n + 1)) := by
    have hsucc : Summable (fun n : ℕ => (((n + 1 : ℕ) : ℝ) ^ 2) * q ^ (n + 1)) :=
      (summable_nat_add_iff (f := fun m : ℕ => (m : ℝ) ^ 2 * q ^ m) 1).mpr hsum_geom
    convert hsucc using 1
    ext n
    simp [Nat.cast_add, Nat.cast_one]
  have hleft_sum : Summable (fun n : ℕ => ((n : ℝ) + 1) ^ 2 *
        Real.exp (-Real.pi * t * ((n : ℝ) + 1) ^ 2)) :=
    Summable.of_nonneg_of_le (fun n => mul_nonneg (sq_nonneg _) (Real.exp_pos _).le) hle_pointwise hright_sum
  have hle : ∑' n : ℕ, ((n : ℝ) + 1) ^ 2 *
        Real.exp (-Real.pi * t * ((n : ℝ) + 1) ^ 2) ≤
      ∑' n : ℕ, ((n : ℝ) + 1) ^ 2 * q ^ (n + 1) :=
    Summable.tsum_le_tsum hle_pointwise hleft_sum hright_sum
  have hshift : ∑' n : ℕ, ((n : ℝ) + 1) ^ 2 * q ^ (n + 1) =
      ∑' n : ℕ, (n : ℝ) ^ 2 * q ^ n := by
    have hz := hsum_geom.tsum_eq_zero_add
    have hf0 : ((0 : ℕ) : ℝ) ^ 2 * q ^ 0 = 0 := by simp
    rw [hf0, zero_add] at hz
    calc ∑' n : ℕ, ((n : ℝ) + 1) ^ 2 * q ^ (n + 1)
        = ∑' n : ℕ, ((n + 1 : ℕ) : ℝ) ^ 2 * q ^ (n + 1) := by
          apply tsum_congr
          intro n
          simp [Nat.cast_add, Nat.cast_one]
      _ = ∑' n : ℕ, (n : ℝ) ^ 2 * q ^ n := by rw [← hz]
  have hgeom_eq : ∑' n : ℕ, (n : ℝ) ^ 2 * q ^ n =
      q * (1 + q) / (1 - q) ^ 3 := by
    rw [tsum_pow_mul_geometric_of_norm_lt_one 2 hq_norm]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
    norm_num [Nat.stirlingSecond]
    field_simp
    ring
  have hbound : q * (1 + q) / (1 - q) ^ 3 ≤ (thetaDecayC / 2) * q := by
    unfold thetaDecayC
    have hq0_pos : 0 < q0 := Real.exp_pos _
    have hden_pos : 0 < (1 - q) ^ 3 := by positivity
    have hden0_pos : 0 < (1 - q0) ^ 3 := by positivity
    have hnum : q * (1 + q) ≤ q * (1 + q0) := by
      have : 1 + q ≤ 1 + q0 := by linarith
      exact mul_le_mul_of_nonneg_left this hq_nonneg
    have hden : (1 - q0) ^ 3 ≤ (1 - q) ^ 3 := by
      apply pow_le_pow_left₀ (by linarith) (by linarith)
    calc q * (1 + q) / (1 - q) ^ 3
        ≤ q * (1 + q0) / (1 - q) ^ 3 := by
          exact div_le_div_of_nonneg_right hnum (le_of_lt hden_pos)
      _ ≤ q * (1 + q0) / (1 - q0) ^ 3 := by
          exact div_le_div_of_nonneg_left (by positivity) hden0_pos hden
      _ = (2 * (1 + q0) / (1 - q0) ^ 3 / 2) * q := by
          rw [div_div]
          field_simp [hden0_pos.ne']
  rw [htheta]
  calc 2 * ∑' n : ℕ, ((n : ℝ) + 1) ^ 2 *
          Real.exp (-Real.pi * t * ((n : ℝ) + 1) ^ 2)
      ≤ 2 * ∑' n : ℕ, ((n : ℝ) + 1) ^ 2 * q ^ (n + 1) := by
        exact mul_le_mul_of_nonneg_left hle (by norm_num)
    _ = 2 * (q * (1 + q) / (1 - q) ^ 3) := by rw [hshift, hgeom_eq]
    _ ≤ 2 * ((thetaDecayC / 2) * q) := by
        exact mul_le_mul_of_nonneg_left hbound (by norm_num)
    _ = thetaDecayC * q := by ring


theorem thetaGauss_ge_one {t : ℝ} (ht : 0 < t) : 1 ≤ thetaGauss t := by
  have hc : 0 < Real.pi * t := by positivity
  have h := thetaGauss_eq_one_add_two_mul_tsum_nat hc
  have ht' : (Real.pi * t) / Real.pi = t := by field_simp
  rw [ht'] at h
  rw [h]
  have hsum_nonneg : 0 ≤ ∑' n : ℕ, Real.exp (-(Real.pi * t) * ((n : ℝ) + 1) ^ 2) :=
    tsum_nonneg (fun n => (Real.exp_pos _).le)
  nlinarith

theorem thetaGauss_le_one_add {t : ℝ} (ht : 1 ≤ t) :
    thetaGauss t ≤ 1 + 2 * (Real.exp (-Real.pi * t) / (1 - Real.exp (-Real.pi * t))) := by
  have hc : 0 < Real.pi * t := by positivity
  have h := thetaGauss_eq_one_add_two_mul_tsum_nat hc
  have ht' : (Real.pi * t) / Real.pi = t := by field_simp
  rw [ht'] at h
  rw [h]
  set q : ℝ := Real.exp (-Real.pi * t)
  have hq_nonneg : 0 ≤ q := (Real.exp_pos _).le
  have hq_lt : q < 1 := by
    apply Real.exp_lt_one_iff.mpr
    nlinarith [Real.pi_pos, ht]
  have hq_norm : ‖q‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg hq_nonneg]; exact hq_lt
  have hle : ∀ n : ℕ, Real.exp (-(Real.pi * t) * ((n : ℝ) + 1) ^ 2) ≤ q ^ (n + 1) := by
    intro n
    have h1 : ((n : ℝ) + 1) ^ 2 ≥ (n : ℝ) + 1 := by
      have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
      nlinarith [mul_nonneg hn (by positivity : (0 : ℝ) ≤ (n : ℝ) + 1)]
    have h2 : -(Real.pi * t) * ((n : ℝ) + 1) ^ 2 ≤ -(Real.pi * t) * ((n : ℝ) + 1) := by
      have hpt : 0 ≤ Real.pi * t := by positivity
      nlinarith [h1, hpt]
    have hexp := Real.exp_le_exp.mpr h2
    have hqpow : Real.exp (-(Real.pi * t) * ((n : ℝ) + 1)) = q ^ (n + 1) := by
      rw [show q = Real.exp (-Real.pi * t) from rfl, ← Real.exp_nat_mul]
      congr 1
      push_cast
      ring
    rwa [hqpow] at hexp
  have hgeom : Summable (fun n : ℕ => q ^ n) := summable_geometric_of_norm_lt_one hq_norm
  have hright : Summable (fun n : ℕ => q ^ (n + 1)) := by
    simpa [pow_succ'] using hgeom.mul_left q
  have hleft : Summable (fun n : ℕ => Real.exp (-(Real.pi * t) * ((n : ℝ) + 1) ^ 2)) :=
    Summable.of_nonneg_of_le (fun n => (Real.exp_pos _).le) hle hright
  have htsumle : ∑' n : ℕ, Real.exp (-(Real.pi * t) * ((n : ℝ) + 1) ^ 2) ≤
      ∑' n : ℕ, q ^ (n + 1) :=
    Summable.tsum_le_tsum hle hleft hright
  have hshift : ∑' n : ℕ, q ^ (n + 1) = q / (1 - q) := by
    rw [show (fun n : ℕ => q ^ (n + 1)) = fun n => q * q ^ n by
      ext n; rw [pow_succ']]
    rw [tsum_mul_left, tsum_geometric_of_norm_lt_one hq_norm]
    field_simp
  rw [hshift] at htsumle
  linarith

theorem tendsto_thetaGauss_atTop :
    Filter.Tendsto thetaGauss Filter.atTop (𝓝 1) := by
  have hq : Filter.Tendsto (fun t : ℝ => Real.exp (-Real.pi * t)) Filter.atTop (𝓝 0) := by
    have hlin : Filter.Tendsto (fun t : ℝ => -Real.pi * t) Filter.atTop Filter.atBot := by
      have hneg : Filter.Tendsto (fun t : ℝ => -t) Filter.atTop Filter.atBot := by
        rw [Filter.tendsto_neg_atBot_iff]
        exact Filter.tendsto_id'.mpr le_rfl
      have h := Filter.Tendsto.const_mul_atBot Real.pi_pos hneg
      simpa [mul_neg] using h
    exact Real.tendsto_exp_atBot.comp hlin
  have hupper : Filter.Tendsto
      (fun t : ℝ => 1 + 2 * (Real.exp (-Real.pi * t) / (1 - Real.exp (-Real.pi * t))))
      Filter.atTop (𝓝 1) := by
    have hden : Filter.Tendsto (fun t : ℝ => 1 - Real.exp (-Real.pi * t)) Filter.atTop (𝓝 1) := by
      simpa using (tendsto_const_nhds.sub hq)
    have hdiv : Filter.Tendsto
        (fun t : ℝ => Real.exp (-Real.pi * t) / (1 - Real.exp (-Real.pi * t)))
        Filter.atTop (𝓝 0) := by
      have h := hq.div hden (by norm_num)
      simpa [Pi.div_def] using h
    have h2 := hdiv.const_mul 2
    simpa using (tendsto_const_nhds.add h2)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hupper ?_ ?_
  · filter_upwards [eventually_ge_atTop (1 : ℝ)] with t ht
    exact thetaGauss_ge_one (lt_of_lt_of_le zero_lt_one ht)
  · filter_upwards [eventually_ge_atTop (1 : ℝ)] with t ht
    exact thetaGauss_le_one_add ht

theorem thetaWeighted_nonneg (t : ℝ) : 0 ≤ thetaWeighted t := by
  unfold thetaWeighted
  exact tsum_nonneg (fun n => mul_nonneg (sq_nonneg _) (Real.exp_pos _).le)

theorem tendsto_thetaWeighted_atTop :
    Filter.Tendsto thetaWeighted Filter.atTop (𝓝 0) := by
  have hq : Filter.Tendsto (fun t : ℝ => Real.exp (-Real.pi * t)) Filter.atTop (𝓝 0) := by
    have hlin : Filter.Tendsto (fun t : ℝ => -Real.pi * t) Filter.atTop Filter.atBot := by
      have hneg : Filter.Tendsto (fun t : ℝ => -t) Filter.atTop Filter.atBot := by
        rw [Filter.tendsto_neg_atBot_iff]
        exact Filter.tendsto_id'.mpr le_rfl
      have h := Filter.Tendsto.const_mul_atBot Real.pi_pos hneg
      simpa [mul_neg] using h
    exact Real.tendsto_exp_atBot.comp hlin
  have hupper : Filter.Tendsto (fun t : ℝ => thetaDecayC * Real.exp (-Real.pi * t))
      Filter.atTop (𝓝 0) := by
    simpa using hq.const_mul thetaDecayC
  apply squeeze_zero' (Eventually.of_forall (fun t => thetaWeighted_nonneg t))
  · filter_upwards [eventually_ge_atTop (1 : ℝ)] with t ht
    exact thetaWeighted_le_decay ht
  · exact hupper



theorem tendsto_div_r2_nhdsGT_zero {r : ℝ} (hr : 0 < r) :
    Tendsto (fun ε : ℝ => ε / r ^ 2) (𝓝[>] 0) (𝓝[>] 0) := by
  rw [tendsto_nhdsWithin_iff]
  constructor
  · have h : Tendsto (fun ε : ℝ => ε) (𝓝[>] 0) (𝓝 0) :=
      tendsto_nhds_of_tendsto_nhdsWithin (Filter.tendsto_id'.mpr le_rfl)
    simpa using h.div_const (r ^ 2)
  · filter_upwards [self_mem_nhdsWithin] with ε hε
    have hr2 : 0 < r ^ 2 := by positivity
    exact div_pos hε hr2

theorem tendsto_exp_div_r2_sub_one_div {r : ℝ} (hr : 0 < r) :
    Tendsto (fun ε : ℝ => (Real.exp (ε / r ^ 2) - 1) / ε) (𝓝[>] 0) (𝓝 (1 / r ^ 2)) := by
  have hslope : Tendsto (fun x : ℝ => (Real.exp x - 1) / x) (𝓝[>] 0) (𝓝 1) := by
    have hd : HasDerivAt (fun x : ℝ => Real.exp x) 1 0 := by
      simpa using Real.hasDerivAt_exp 0
    have h := hd.tendsto_slope_zero_right
    simpa [smul_eq_mul, Real.exp_zero, div_eq_mul_inv, mul_comm] using h
  have hg := tendsto_div_r2_nhdsGT_zero hr
  have hm := (hslope.comp hg).mul_const (1 / r ^ 2)
  have hfun : (fun ε : ℝ => (Real.exp (ε / r ^ 2) - 1) / ε) =
      fun ε : ℝ => ((Real.exp (ε / r ^ 2) - 1) / (ε / r ^ 2)) * (1 / r ^ 2) := by
    ext ε
    by_cases hε : ε = 0
    · subst hε; simp
    · field_simp [hε, hr.ne']
  rw [hfun]
  simpa using hm



noncomputable def thetaGaussDecayC : ℝ :=
  2 / (1 - Real.exp (-Real.pi))

theorem thetaGauss_sub_one_le_decay {t : ℝ} (ht : 1 ≤ t) :
    thetaGauss t - 1 ≤ thetaGaussDecayC * Real.exp (-Real.pi * t) := by
  set q : ℝ := Real.exp (-Real.pi * t)
  set q0 : ℝ := Real.exp (-Real.pi)
  have hq_nonneg : 0 ≤ q := (Real.exp_pos _).le
  have hq_le : q ≤ q0 := by
    apply Real.exp_le_exp.mpr
    nlinarith [Real.pi_pos, ht]
  have hq0_lt : q0 < 1 := by
    apply Real.exp_lt_one_iff.mpr
    nlinarith [Real.pi_pos]
  have hden0_pos : 0 < 1 - q0 := by linarith
  have hden_ge : 1 - q0 ≤ 1 - q := by linarith
  have hle := thetaGauss_le_one_add ht
  have hfrac : q / (1 - q) ≤ q / (1 - q0) :=
    div_le_div_of_nonneg_left hq_nonneg hden0_pos hden_ge
  have hbound : thetaGauss t - 1 ≤ thetaGaussDecayC * q := by
    calc thetaGauss t - 1 ≤ 2 * (q / (1 - q)) := by linarith
      _ ≤ 2 * (q / (1 - q0)) := by nlinarith [hfrac]
      _ = thetaGaussDecayC * q := by
        unfold thetaGaussDecayC
        change 2 * (q / (1 - q0)) = 2 * (1 - Real.exp (-Real.pi))⁻¹ * q
        rw [show q0 = Real.exp (-Real.pi) from rfl]
        field_simp [hden0_pos.ne']
  simpa [q, q0] using hbound

theorem tendsto_t_mul_thetaWeighted :
    Tendsto (fun t : ℝ => t * thetaWeighted t) Filter.atTop (𝓝 0) := by
  have hdec : Tendsto (fun t : ℝ => t ^ (1 : ℝ) * Real.exp (-Real.pi * t))
      Filter.atTop (𝓝 0) :=
    tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 1 Real.pi Real.pi_pos
  have hdec' : Tendsto (fun t : ℝ => t * Real.exp (-Real.pi * t))
      Filter.atTop (𝓝 0) := by
    simpa [Real.rpow_one] using hdec
  have hupper : Tendsto (fun t : ℝ => thetaDecayC * (t * Real.exp (-Real.pi * t)))
      Filter.atTop (𝓝 0) := by
    simpa using hdec'.const_mul thetaDecayC
  apply squeeze_zero'
  · filter_upwards [eventually_ge_atTop (1 : ℝ)] with t ht
    exact mul_nonneg (by linarith) (thetaWeighted_nonneg t)
  · filter_upwards [eventually_ge_atTop (1 : ℝ)] with t ht
    have hle := thetaWeighted_le_decay ht
    have ht0 : 0 ≤ t := by linarith
    have := mul_le_mul_of_nonneg_left hle ht0
    calc t * thetaWeighted t ≤ t * (thetaDecayC * Real.exp (-Real.pi * t)) := this
      _ = thetaDecayC * (t * Real.exp (-Real.pi * t)) := by ring
  · exact hupper

theorem tendsto_t2_mul_thetaWeighted :
    Tendsto (fun t : ℝ => t ^ 2 * thetaWeighted t) Filter.atTop (𝓝 0) := by
  have hdec : Tendsto (fun t : ℝ => t ^ (2 : ℝ) * Real.exp (-Real.pi * t))
      Filter.atTop (𝓝 0) :=
    tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 2 Real.pi Real.pi_pos
  have hdec' : Tendsto (fun t : ℝ => t ^ 2 * Real.exp (-Real.pi * t))
      Filter.atTop (𝓝 0) := by
    simpa [Real.rpow_natCast] using hdec
  have hupper : Tendsto (fun t : ℝ => thetaDecayC * (t ^ 2 * Real.exp (-Real.pi * t)))
      Filter.atTop (𝓝 0) := by
    simpa using hdec'.const_mul thetaDecayC
  apply squeeze_zero'
  · filter_upwards [eventually_ge_atTop (1 : ℝ)] with t ht
    exact mul_nonneg (sq_nonneg _) (thetaWeighted_nonneg t)
  · filter_upwards [eventually_ge_atTop (1 : ℝ)] with t ht
    have hle := thetaWeighted_le_decay ht
    have ht0 : 0 ≤ t ^ 2 := sq_nonneg _
    have := mul_le_mul_of_nonneg_left hle ht0
    calc t ^ 2 * thetaWeighted t ≤ t ^ 2 * (thetaDecayC * Real.exp (-Real.pi * t)) := this
      _ = thetaDecayC * (t ^ 2 * Real.exp (-Real.pi * t)) := by ring
  · exact hupper



private lemma heat_coef1 {r ε : ℝ} (hr : 0 < r) (hε : 0 < ε) :
    (4 * Real.pi * ε) ^ (3 / 2 : ℝ) / (2 * Real.pi ^ 2 * r ^ 3) *
      ((1 / 2) * ((1 / (2 * Real.pi)) * (ε / (Real.pi * r ^ 2)) ^ (-(3 / 2 : ℝ)))) = 1 := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have ha : 0 < ε / (Real.pi * r ^ 2) := by positivity
  have hx : 0 < 4 * Real.pi * ε := by positivity
  have hnum : (4 * Real.pi * ε) ^ (3 / 2 : ℝ) *
      (ε / (Real.pi * r ^ 2)) ^ (-(3 / 2 : ℝ)) = 8 * Real.pi ^ 3 * r ^ 3 := by
    rw [show (ε / (Real.pi * r ^ 2)) ^ (-(3 / 2 : ℝ)) =
        ((ε / (Real.pi * r ^ 2)) ^ (3 / 2 : ℝ))⁻¹ by
      rw [Real.rpow_neg (le_of_lt ha)]]
    have hdiv := Real.div_rpow (le_of_lt hx) (le_of_lt ha) (3 / 2 : ℝ)
    have hprod : (4 * Real.pi * ε) ^ (3 / 2 : ℝ) *
          ((ε / (Real.pi * r ^ 2)) ^ (3 / 2 : ℝ))⁻¹ =
        ((4 * Real.pi * ε) / (ε / (Real.pi * r ^ 2))) ^ (3 / 2 : ℝ) := by
      calc (4 * Real.pi * ε) ^ (3 / 2 : ℝ) *
            ((ε / (Real.pi * r ^ 2)) ^ (3 / 2 : ℝ))⁻¹
          = (4 * Real.pi * ε) ^ (3 / 2 : ℝ) /
              (ε / (Real.pi * r ^ 2)) ^ (3 / 2 : ℝ) := rfl
        _ = ((4 * Real.pi * ε) / (ε / (Real.pi * r ^ 2))) ^ (3 / 2 : ℝ) := hdiv.symm
    rw [hprod]
    have hratio : (4 * Real.pi * ε) / (ε / (Real.pi * r ^ 2)) = 4 * Real.pi ^ 2 * r ^ 2 := by
      field_simp [hε.ne', hr.ne', hpi.ne']
    rw [hratio]
    have hpow : (4 * Real.pi ^ 2 * r ^ 2) ^ (3 / 2 : ℝ) = 8 * Real.pi ^ 3 * r ^ 3 := by
      have hbasepos : 0 < 4 * Real.pi ^ 2 * r ^ 2 := by positivity
      rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add hbasepos]
      rw [Real.rpow_one, ← Real.sqrt_eq_rpow]
      have hsqrt : Real.sqrt (4 * Real.pi ^ 2 * r ^ 2) = 2 * Real.pi * r := by
        rw [show 4 * Real.pi ^ 2 * r ^ 2 = (2 * Real.pi * r) ^ 2 by ring]
        rw [Real.sqrt_sq (by positivity : (0 : ℝ) ≤ 2 * Real.pi * r)]
      rw [hsqrt]
      ring
    rw [hpow]
  calc (4 * Real.pi * ε) ^ (3 / 2 : ℝ) / (2 * Real.pi ^ 2 * r ^ 3) *
      ((1 / 2) * ((1 / (2 * Real.pi)) * (ε / (Real.pi * r ^ 2)) ^ (-(3 / 2 : ℝ))))
      = ((4 * Real.pi * ε) ^ (3 / 2 : ℝ) *
          (ε / (Real.pi * r ^ 2)) ^ (-(3 / 2 : ℝ))) /
          (2 * Real.pi ^ 2 * r ^ 3 * (2 * Real.pi) * 2) := by
        field_simp
    _ = (8 * Real.pi ^ 3 * r ^ 3) / (2 * Real.pi ^ 2 * r ^ 3 * (2 * Real.pi) * 2) := by
        rw [hnum]
    _ = 1 := by
        field_simp [hpi.ne', hr.ne']
        norm_num

private lemma heat_coef2 {r ε : ℝ} (hr : 0 < r) (hε : 0 < ε) :
    (4 * Real.pi * ε) ^ (3 / 2 : ℝ) / (2 * Real.pi ^ 2 * r ^ 3) *
      ((1 / 2) * (ε / (Real.pi * r ^ 2)) ^ (-(5 / 2 : ℝ))) =
      2 * Real.pi * ((Real.pi * r ^ 2) / ε) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have ha : 0 < ε / (Real.pi * r ^ 2) := by positivity
  have hx : 0 < 4 * Real.pi * ε := by positivity
  have h1 : (ε / (Real.pi * r ^ 2)) ^ (-(5 / 2 : ℝ)) =
      ((Real.pi * r ^ 2) / ε) ^ (5 / 2 : ℝ) := by
    rw [show (ε / (Real.pi * r ^ 2)) ^ (-(5 / 2 : ℝ)) =
        ((ε / (Real.pi * r ^ 2))⁻¹) ^ (5 / 2 : ℝ) by
      rw [Real.rpow_neg (le_of_lt ha) (5 / 2 : ℝ)]
      rw [← Real.inv_rpow (le_of_lt ha) (5 / 2 : ℝ)]]
    congr 1
    field_simp [hr.ne', hpi.ne', hε.ne']
  rw [h1]
  have hx3 : (4 * Real.pi * ε) ^ (3 / 2 : ℝ) =
      (4 * Real.pi) ^ (3 / 2 : ℝ) * ε ^ (3 / 2 : ℝ) := by
    rw [Real.mul_rpow (by positivity : (0 : ℝ) ≤ 4 * Real.pi) (le_of_lt hε)]
  have hy5 : ((Real.pi * r ^ 2) / ε) ^ (5 / 2 : ℝ) =
      (Real.pi * r ^ 2) ^ (5 / 2 : ℝ) / ε ^ (5 / 2 : ℝ) := by
    rw [Real.div_rpow (by positivity : (0 : ℝ) ≤ Real.pi * r ^ 2) (le_of_lt hε)]
  rw [hx3, hy5]
  have heps : ε ^ (3 / 2 : ℝ) / ε ^ (5 / 2 : ℝ) = ε⁻¹ := by
    rw [div_eq_mul_inv, ← Real.rpow_neg (le_of_lt hε)]
    rw [← Real.rpow_add hε]
    congr 1
    norm_num
    rw [Real.rpow_neg_one]
  field_simp [hpi.ne', hr.ne', hε.ne']
  have h4 : (4 * Real.pi) ^ (3 / 2 : ℝ) = 8 * Real.pi ^ (3 / 2 : ℝ) := by
    rw [Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 4) (le_of_lt hpi)]
    norm_num
  have hpr : (Real.pi * r ^ 2) ^ (5 / 2 : ℝ) = Real.pi ^ (5 / 2 : ℝ) * r ^ 5 := by
    rw [Real.mul_rpow (le_of_lt hpi) (by positivity : (0 : ℝ) ≤ r ^ 2)]
    have hrpow : (r ^ 2) ^ (5 / 2 : ℝ) = r ^ 5 := by
      rw [← Real.rpow_natCast r 2, ← Real.rpow_mul hr.le]
      norm_num
    rw [hrpow]
  have heps2 : ε ^ (3 / 2 : ℝ) = ε ^ (5 / 2 : ℝ) * ε⁻¹ := by
    rw [show (3 / 2 : ℝ) = 5 / 2 + (-1) by norm_num, Real.rpow_add hε, Real.rpow_neg_one]
  rw [h4, hpr, heps2]
  field_simp [hε.ne']
  ring_nf
  have hpiadd : Real.pi ^ (3 / 2 : ℝ) * Real.pi ^ (5 / 2 : ℝ) = Real.pi ^ 4 := by
    rw [← Real.rpow_add hpi]
    norm_num
  rw [hpiadd]

theorem heatKernel_scaled_eq {r ε : ℝ} (hr : 0 < r) (hε : 0 < ε) :
    (4 * Real.pi * ε) ^ (3 / 2 : ℝ) / (2 * Real.pi ^ 2 * r ^ 3) * heatZ3S3 r ε =
      Real.exp (ε / r ^ 2) *
        (thetaGauss (Real.pi * r ^ 2 / ε) -
          2 * Real.pi * (Real.pi * r ^ 2 / ε) *
            thetaWeighted (Real.pi * r ^ 2 / ε)) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  have ha : 0 < ε / (Real.pi * r ^ 2) := by positivity
  have hta : 1 / (ε / (Real.pi * r ^ 2)) = Real.pi * r ^ 2 / ε := by
    field_simp [hr.ne', hpi.ne', hε.ne']
  rw [heatZ3S3_spectral_identity hr.ne' hε]
  rw [thetaWeighted_functional ha, hta]
  calc
    (4 * Real.pi * ε) ^ (3 / 2 : ℝ) / (2 * Real.pi ^ 2 * r ^ 3) *
        ((1 / 2) * Real.exp (ε / r ^ 2) *
          ((1 / (2 * Real.pi)) * (ε / (Real.pi * r ^ 2)) ^ (-(3 / 2 : ℝ)) *
              thetaGauss (Real.pi * r ^ 2 / ε) -
            (ε / (Real.pi * r ^ 2)) ^ (-(5 / 2 : ℝ)) *
              thetaWeighted (Real.pi * r ^ 2 / ε)))
      = ((4 * Real.pi * ε) ^ (3 / 2 : ℝ) / (2 * Real.pi ^ 2 * r ^ 3) *
            ((1 / 2) * ((1 / (2 * Real.pi)) *
              (ε / (Real.pi * r ^ 2)) ^ (-(3 / 2 : ℝ))))) *
          Real.exp (ε / r ^ 2) * thetaGauss (Real.pi * r ^ 2 / ε) -
        ((4 * Real.pi * ε) ^ (3 / 2 : ℝ) / (2 * Real.pi ^ 2 * r ^ 3) *
            ((1 / 2) * (ε / (Real.pi * r ^ 2)) ^ (-(5 / 2 : ℝ)))) *
          Real.exp (ε / r ^ 2) * thetaWeighted (Real.pi * r ^ 2 / ε) := by
        ring
    _ = Real.exp (ε / r ^ 2) * thetaGauss (Real.pi * r ^ 2 / ε) -
        (2 * Real.pi * ((Real.pi * r ^ 2) / ε)) *
          Real.exp (ε / r ^ 2) * thetaWeighted (Real.pi * r ^ 2 / ε) := by
        rw [heat_coef1 hr hε, heat_coef2 hr hε]
        ring
    _ = Real.exp (ε / r ^ 2) *
        (thetaGauss (Real.pi * r ^ 2 / ε) -
          2 * Real.pi * ((Real.pi * r ^ 2) / ε) *
            thetaWeighted (Real.pi * r ^ 2 / ε)) := by
        ring



theorem heatKernel3D_S3_seeley_dewitt_a0_a1 (r : ℝ) (hr : 0 < r) :
    Tendsto (fun ε : ℝ => (4 * Real.pi * ε) ^ (3 / 2 : ℝ) /
        (2 * Real.pi ^ 2 * r ^ 3) * heatZ3S3 r ε) (𝓝[>] 0) (𝓝 1) ∧
    Tendsto (fun ε : ℝ => ((4 * Real.pi * ε) ^ (3 / 2 : ℝ) /
        (2 * Real.pi ^ 2 * r ^ 3) * heatZ3S3 r ε - 1) / ε)
        (𝓝[>] 0) (𝓝 (1 / r ^ 2)) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  let tfun : ℝ → ℝ := fun ε => Real.pi * r ^ 2 / ε
  have ht_tendsto : Tendsto tfun (𝓝[>] 0) atTop := by
    have h := Filter.Tendsto.const_mul_atTop
      (by positivity : 0 < Real.pi * r ^ 2) tendsto_inv_nhdsGT_zero
    have h' : Tendsto (fun ε : ℝ => (Real.pi * r ^ 2) * ε⁻¹) (𝓝[>] 0) atTop := h
    simpa [tfun, div_eq_mul_inv] using h'
  have hGauss : Tendsto (fun ε => thetaGauss (tfun ε)) (𝓝[>] 0) (𝓝 1) :=
    tendsto_thetaGauss_atTop.comp ht_tendsto
  have hT1 : Tendsto (fun ε => tfun ε * thetaWeighted (tfun ε)) (𝓝[>] 0) (𝓝 0) :=
    tendsto_t_mul_thetaWeighted.comp ht_tendsto
  have hT2 : Tendsto (fun ε => (tfun ε) ^ 2 * thetaWeighted (tfun ε)) (𝓝[>] 0) (𝓝 0) :=
    tendsto_t2_mul_thetaWeighted.comp ht_tendsto
  have hB : Tendsto
      (fun ε => thetaGauss (tfun ε) - 2 * Real.pi * tfun ε * thetaWeighted (tfun ε))
      (𝓝[>] 0) (𝓝 1) := by
    have h2 : Tendsto (fun ε => 2 * Real.pi * (tfun ε * thetaWeighted (tfun ε)))
        (𝓝[>] 0) (𝓝 0) := by
      have h := hT1.const_mul (2 * Real.pi)
      simpa [mul_assoc] using h
    have h := hGauss.sub h2
    simpa [mul_assoc] using h
  have hg0 : Tendsto (fun ε : ℝ => ε / r ^ 2) (𝓝[>] 0) (𝓝 0) :=
    tendsto_nhds_of_tendsto_nhdsWithin (tendsto_div_r2_nhdsGT_zero hr)
  have hE : Tendsto (fun ε : ℝ => Real.exp (ε / r ^ 2)) (𝓝[>] 0) (𝓝 1) := by
    have h := (Real.continuous_exp.tendsto 0).comp hg0
    simpa [Function.comp_def] using h
  have hF : Tendsto (fun ε : ℝ => (4 * Real.pi * ε) ^ (3 / 2 : ℝ) /
      (2 * Real.pi ^ 2 * r ^ 3) * heatZ3S3 r ε) (𝓝[>] 0) (𝓝 1) := by
    have hmul := hE.mul hB
    have hmul' : Tendsto (fun ε : ℝ => Real.exp (ε / r ^ 2) *
        (thetaGauss (tfun ε) - 2 * Real.pi * tfun ε * thetaWeighted (tfun ε)))
        (𝓝[>] 0) (𝓝 1) := by
      simpa using hmul
    refine hmul'.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with ε hε
    have hεpos : 0 < ε := by simpa using hε
    have h := heatKernel_scaled_eq hr hεpos
    exact h.symm
  constructor
  · exact hF
  · have hder := tendsto_exp_div_r2_sub_one_div hr
    have hprod : Tendsto
        (fun ε : ℝ => ((Real.exp (ε / r ^ 2) - 1) / ε) *
          (thetaGauss (tfun ε) - 2 * Real.pi * tfun ε * thetaWeighted (tfun ε)))
        (𝓝[>] 0) (𝓝 (1 / r ^ 2)) := by
      have h := hder.mul hB
      simpa using h
    have hsec : Tendsto (fun ε : ℝ => (thetaGauss (tfun ε) - 1) / ε)
        (𝓝[>] 0) (𝓝 0) := by
      have ht1 : ∀ᶠ ε in 𝓝[>] 0, 1 ≤ tfun ε :=
        ht_tendsto.eventually (eventually_ge_atTop 1)
      have hupper_lim : Tendsto
          (fun ε : ℝ => thetaGaussDecayC * Real.exp (-Real.pi * tfun ε) / ε)
          (𝓝[>] 0) (𝓝 0) := by
        have hbase : Tendsto (fun ε : ℝ => tfun ε * Real.exp (-Real.pi * tfun ε))
            (𝓝[>] 0) (𝓝 0) := by
          have h := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 1 Real.pi Real.pi_pos).comp
            ht_tendsto
          simpa [Real.rpow_one, Function.comp_def] using h
        have hlim : Tendsto
            (fun ε : ℝ => (thetaGaussDecayC / (Real.pi * r ^ 2)) *
              (tfun ε * Real.exp (-Real.pi * tfun ε))) (𝓝[>] 0) (𝓝 0) := by
          simpa using hbase.const_mul (thetaGaussDecayC / (Real.pi * r ^ 2))
        refine hlim.congr' ?_
        filter_upwards [self_mem_nhdsWithin] with ε hε
        have hεpos : 0 < ε := by simpa using hε
        have htval : tfun ε = Real.pi * r ^ 2 / ε := rfl
        rw [htval]
        field_simp [hr.ne', hεpos.ne', hpi.ne']
      apply squeeze_zero'
      · filter_upwards [self_mem_nhdsWithin, ht1] with ε hε htge
        have htpos : 0 < tfun ε := lt_of_lt_of_le zero_lt_one htge
        have hsub : 0 ≤ thetaGauss (tfun ε) - 1 := by
          have h := thetaGauss_ge_one htpos
          linarith
        exact div_nonneg hsub (le_of_lt hε)
      · filter_upwards [self_mem_nhdsWithin, ht1] with ε hε htge
        have hle := thetaGauss_sub_one_le_decay htge
        exact div_le_div_of_nonneg_right hle (le_of_lt hε)
      · exact hupper_lim
    have hthird : Tendsto
        (fun ε : ℝ => (2 * Real.pi * tfun ε * thetaWeighted (tfun ε)) / ε)
        (𝓝[>] 0) (𝓝 0) := by
      have hlim : Tendsto
          (fun ε : ℝ => (2 / r ^ 2) * ((tfun ε) ^ 2 * thetaWeighted (tfun ε)))
          (𝓝[>] 0) (𝓝 0) := by
        have h := hT2.const_mul (2 / r ^ 2)
        simpa [mul_assoc] using h
      refine hlim.congr' ?_
      filter_upwards [self_mem_nhdsWithin] with ε hε
      have hεpos : 0 < ε := by simpa using hε
      have htval : tfun ε = Real.pi * r ^ 2 / ε := rfl
      rw [htval]
      field_simp [hr.ne', hεpos.ne', hpi.ne']
    have hcomb : Tendsto
        (fun ε : ℝ => ((Real.exp (ε / r ^ 2) - 1) / ε) *
            (thetaGauss (tfun ε) - 2 * Real.pi * tfun ε * thetaWeighted (tfun ε))
          + (thetaGauss (tfun ε) - 1) / ε
          - (2 * Real.pi * tfun ε * thetaWeighted (tfun ε)) / ε)
        (𝓝[>] 0) (𝓝 (1 / r ^ 2)) := by
      have h := (hprod.add hsec).sub hthird
      simpa using h
    refine hcomb.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with ε hε
    have hεpos : 0 < ε := by simpa using hε
    have h := heatKernel_scaled_eq hr hεpos
    rw [h]
    simp only [tfun]
    field_simp [hεpos.ne']
    ring



lemma tendsto_exp_sub_one_sub_div_sq :
    Tendsto (fun x : ℝ => (Real.exp x - 1 - x) / x ^ 2) (𝓝[>] 0) (𝓝 (1 / 2)) := by
  have h := taylor_isLittleO_univ (x₀ := 0) (n := 2) (f := Real.exp)
    (by exact Real.contDiff_exp)
  have hpoly : (fun x : ℝ => Real.exp x - (1 + x + x ^ 2 / 2)) =o[𝓝 0]
      (fun x : ℝ => x ^ 2) := by
    convert h using 1
    · ext x
      rw [taylor_within_apply]
      simp only [iteratedDerivWithin_univ]
      have hder2 : iteratedDeriv 2 Real.exp 0 = 1 := by
        simp [iteratedDeriv_succ, Real.deriv_exp]
      simp [Finset.sum_range_succ, Nat.factorial, hder2]
      ring
    · ext x; simp
  have hzero0 : Tendsto (fun x : ℝ => (Real.exp x - (1 + x + x ^ 2 / 2)) / x ^ 2)
      (𝓝 0) (𝓝 0) := hpoly.tendsto_div_nhds_zero
  have hzero : Tendsto (fun x : ℝ => (Real.exp x - (1 + x + x ^ 2 / 2)) / x ^ 2)
      (𝓝[>] 0) (𝓝 0) := hzero0.mono_left nhdsWithin_le_nhds
  have hconst : Tendsto (fun _ : ℝ => (1 / 2 : ℝ)) (𝓝[>] 0) (𝓝 (1 / 2)) :=
    tendsto_const_nhds
  have hadd : Tendsto
      (fun x : ℝ => (Real.exp x - (1 + x + x ^ 2 / 2)) / x ^ 2 + (1 / 2 : ℝ))
      (𝓝[>] 0) (𝓝 (1 / 2)) := by
    simpa using hzero.add hconst
  refine Tendsto.congr' ?_ hadd
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hxne : x ≠ 0 := ne_of_gt hx
  field_simp [hxne]
  ring

private lemma tendsto_theta_sub_one_div_eps2 {r : ℝ} (hr : 0 < r) :
    Tendsto (fun ε : ℝ => (thetaGauss (Real.pi * r ^ 2 / ε) - 1) / ε ^ 2)
      (𝓝[>] 0) (𝓝 0) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  let tfun : ℝ → ℝ := fun ε => Real.pi * r ^ 2 / ε
  have ht_tendsto : Tendsto tfun (𝓝[>] 0) atTop := by
    have h := Filter.Tendsto.const_mul_atTop
      (by positivity : 0 < Real.pi * r ^ 2) tendsto_inv_nhdsGT_zero
    have h' : Tendsto (fun ε : ℝ => (Real.pi * r ^ 2) * ε⁻¹) (𝓝[>] 0) atTop := h
    simpa [tfun, div_eq_mul_inv] using h'
  have ht1 : ∀ᶠ ε in 𝓝[>] 0, 1 ≤ tfun ε :=
    ht_tendsto.eventually (eventually_ge_atTop 1)
  have hbase : Tendsto (fun ε : ℝ => (tfun ε) ^ (2 : ℝ) * Real.exp (-Real.pi * tfun ε))
      (𝓝[>] 0) (𝓝 0) := by
    have h := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 2 Real.pi Real.pi_pos).comp ht_tendsto
    simpa [Function.comp_def, Real.rpow_natCast] using h
  have hupper_lim : Tendsto
      (fun ε : ℝ => thetaGaussDecayC * Real.exp (-Real.pi * tfun ε) / ε ^ 2)
      (𝓝[>] 0) (𝓝 0) := by
    have hlim : Tendsto
        (fun ε : ℝ => (thetaGaussDecayC / (Real.pi ^ 2 * r ^ 4)) *
          ((tfun ε) ^ (2 : ℝ) * Real.exp (-Real.pi * tfun ε)))
        (𝓝[>] 0) (𝓝 0) := by
      simpa using hbase.const_mul (thetaGaussDecayC / (Real.pi ^ 2 * r ^ 4))
    refine hlim.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with ε hε
    have hεpos : 0 < ε := hε
    have htval : tfun ε = Real.pi * r ^ 2 / ε := rfl
    rw [htval]
    rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    field_simp [hεpos.ne']
    try ring
  apply squeeze_zero'
  · filter_upwards [self_mem_nhdsWithin, ht1] with ε hε htge
    have htpos : 0 < tfun ε := lt_of_lt_of_le zero_lt_one htge
    have hsub : 0 ≤ thetaGauss (tfun ε) - 1 := by
      have h := thetaGauss_ge_one htpos
      linarith
    exact div_nonneg hsub (sq_nonneg _)
  · filter_upwards [self_mem_nhdsWithin, ht1] with ε hε htge
    have hle := thetaGauss_sub_one_le_decay htge
    exact div_le_div_of_nonneg_right hle (sq_nonneg ε)
  · simpa [tfun] using hupper_lim

private lemma tendsto_t_thetaWeighted_div_eps2 {r : ℝ} (hr : 0 < r) :
    Tendsto (fun ε : ℝ => (2 * Real.pi * (Real.pi * r ^ 2 / ε) *
        thetaWeighted (Real.pi * r ^ 2 / ε)) / ε ^ 2)
      (𝓝[>] 0) (𝓝 0) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  let tfun : ℝ → ℝ := fun ε => Real.pi * r ^ 2 / ε
  have ht_tendsto : Tendsto tfun (𝓝[>] 0) atTop := by
    have h := Filter.Tendsto.const_mul_atTop
      (by positivity : 0 < Real.pi * r ^ 2) tendsto_inv_nhdsGT_zero
    have h' : Tendsto (fun ε : ℝ => (Real.pi * r ^ 2) * ε⁻¹) (𝓝[>] 0) atTop := h
    simpa [tfun, div_eq_mul_inv] using h'
  have ht1 : ∀ᶠ ε in 𝓝[>] 0, 1 ≤ tfun ε :=
    ht_tendsto.eventually (eventually_ge_atTop 1)
  have hbase : Tendsto (fun ε : ℝ => (tfun ε) ^ (3 : ℝ) * Real.exp (-Real.pi * tfun ε))
      (𝓝[>] 0) (𝓝 0) := by
    have h := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero 3 Real.pi Real.pi_pos).comp ht_tendsto
    simpa [Function.comp_def, Real.rpow_natCast] using h
  have hupper_lim : Tendsto
      (fun ε : ℝ => 2 * Real.pi * tfun ε * thetaDecayC *
        Real.exp (-Real.pi * tfun ε) / ε ^ 2)
      (𝓝[>] 0) (𝓝 0) := by
    have hlim : Tendsto
        (fun ε : ℝ => (2 * Real.pi * thetaDecayC / (Real.pi ^ 2 * r ^ 4)) *
          ((tfun ε) ^ (3 : ℝ) * Real.exp (-Real.pi * tfun ε)))
        (𝓝[>] 0) (𝓝 0) := by
      simpa using hbase.const_mul (2 * Real.pi * thetaDecayC / (Real.pi ^ 2 * r ^ 4))
    refine hlim.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with ε hε
    have hεpos : 0 < ε := hε
    have htval : tfun ε = Real.pi * r ^ 2 / ε := rfl
    rw [htval]
    rw [show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    field_simp [hεpos.ne']
    try ring
  apply squeeze_zero'
  · filter_upwards [self_mem_nhdsWithin, ht1] with ε hε htge
    have hnon := thetaWeighted_nonneg (tfun ε)
    have htpos : 0 < tfun ε := lt_of_lt_of_le zero_lt_one htge
    positivity
  · filter_upwards [self_mem_nhdsWithin, ht1] with ε hε htge
    have hle := thetaWeighted_le_decay htge
    have hεpos : 0 < ε := hε
    have htpos : 0 ≤ 2 * Real.pi * tfun ε := by
      have htpos' : 0 < tfun ε := lt_of_lt_of_le zero_lt_one htge
      positivity
    have hmul := mul_le_mul_of_nonneg_left hle htpos
    calc 2 * Real.pi * tfun ε * thetaWeighted (tfun ε) / ε ^ 2
        ≤ 2 * Real.pi * tfun ε * (thetaDecayC * Real.exp (-Real.pi * tfun ε)) / ε ^ 2 :=
          div_le_div_of_nonneg_right hmul (sq_nonneg ε)
      _ = 2 * Real.pi * tfun ε * thetaDecayC * Real.exp (-Real.pi * tfun ε) / ε ^ 2 := by ring
  · simpa [tfun] using hupper_lim

theorem heatKernel3D_S3_seeley_dewitt_a2 (r : ℝ) (hr : 0 < r) :
    Tendsto (fun ε : ℝ =>
      ((4 * Real.pi * ε) ^ (3 / 2 : ℝ) / (2 * Real.pi ^ 2 * r ^ 3) *
          heatZ3S3 r ε - 1 - ε / r ^ 2) / ε ^ 2)
      (𝓝[>] 0) (𝓝 (1 / (2 * r ^ 4))) := by
  have hpi : 0 < Real.pi := Real.pi_pos
  let tfun : ℝ → ℝ := fun ε => Real.pi * r ^ 2 / ε
  let xfun : ℝ → ℝ := fun ε => ε / r ^ 2
  have ht_tendsto : Tendsto tfun (𝓝[>] 0) atTop := by
    have h := Filter.Tendsto.const_mul_atTop
      (by positivity : 0 < Real.pi * r ^ 2) tendsto_inv_nhdsGT_zero
    have h' : Tendsto (fun ε : ℝ => (Real.pi * r ^ 2) * ε⁻¹) (𝓝[>] 0) atTop := h
    simpa [tfun, div_eq_mul_inv] using h'
  have hx_tendsto : Tendsto xfun (𝓝[>] 0) (𝓝[>] 0) := by
    simpa [xfun] using tendsto_div_r2_nhdsGT_zero hr
  have hE : Tendsto (fun ε : ℝ => Real.exp (ε / r ^ 2)) (𝓝[>] 0) (𝓝 1) := by
    have hg0 : Tendsto (fun ε : ℝ => ε / r ^ 2) (𝓝[>] 0) (𝓝 0) :=
      tendsto_nhds_of_tendsto_nhdsWithin (tendsto_div_r2_nhdsGT_zero hr)
    have h := (Real.continuous_exp.tendsto 0).comp hg0
    simpa [Function.comp_def] using h
  have hGauss : Tendsto (fun ε : ℝ => thetaGauss (tfun ε)) (𝓝[>] 0) (𝓝 1) :=
    tendsto_thetaGauss_atTop.comp ht_tendsto
  have hTail1 := tendsto_theta_sub_one_div_eps2 hr
  have hTail2 := tendsto_t_thetaWeighted_div_eps2 hr
  have hexp2 : Tendsto (fun ε : ℝ =>
      ((Real.exp (ε / r ^ 2) - 1 - ε / r ^ 2) / (ε / r ^ 2) ^ 2) *
        (1 / r ^ 4)) (𝓝[>] 0) (𝓝 (1 / (2 * r ^ 4))) := by
    have hcomp := tendsto_exp_sub_one_sub_div_sq.comp hx_tendsto
    have hm := hcomp.mul_const (1 / r ^ 4)
    simpa [one_div, mul_comm, mul_left_comm, mul_assoc] using hm
  have hexp2' : Tendsto (fun ε : ℝ =>
      (Real.exp (ε / r ^ 2) - 1 - ε / r ^ 2) / ε ^ 2) (𝓝[>] 0) (𝓝 (1 / (2 * r ^ 4))) := by
    refine Tendsto.congr' ?_ hexp2
    filter_upwards [self_mem_nhdsWithin] with ε hε
    have hεpos : 0 < ε := hε
    field_simp [hr.ne', hεpos.ne']
    try ring
  have hT1 : Tendsto (fun ε : ℝ =>
      Real.exp (ε / r ^ 2) * ((thetaGauss (tfun ε) - 1) / ε ^ 2))
      (𝓝[>] 0) (𝓝 0) := by
    have h := hTail1.mul hE
    simpa [mul_comm] using h
  have hT2 : Tendsto (fun ε : ℝ =>
      Real.exp (ε / r ^ 2) * ((2 * Real.pi * tfun ε *
        thetaWeighted (tfun ε)) / ε ^ 2))
      (𝓝[>] 0) (𝓝 0) := by
    have h := hTail2.mul hE
    simpa [mul_comm] using h
  have hsum : Tendsto (fun ε : ℝ =>
      (Real.exp (ε / r ^ 2) - 1 - ε / r ^ 2) / ε ^ 2 +
        Real.exp (ε / r ^ 2) * ((thetaGauss (tfun ε) - 1) / ε ^ 2) -
        Real.exp (ε / r ^ 2) * ((2 * Real.pi * tfun ε *
          thetaWeighted (tfun ε)) / ε ^ 2))
      (𝓝[>] 0) (𝓝 (1 / (2 * r ^ 4))) := by
    have h := (hexp2'.add hT1).sub hT2
    simpa using h
  refine Tendsto.congr' ?_ hsum
  filter_upwards [self_mem_nhdsWithin] with ε hε
  have hεpos : 0 < ε := hε
  have h := heatKernel_scaled_eq hr hεpos
  rw [h]
  simp only [tfun]
  field_simp [hεpos.ne']
  try ring


#print axioms adm_kinetic_multipole_split

#print axioms adm_kinetic_multipole_split_diag
#print axioms shearNormDiag_nonneg
#print axioms monopoleKinetic_nonpos
#print axioms admLagrangian_hasDerivAt
#print axioms adm_hamiltonian_from_tick_variation
#print axioms sum_by_parts_equiv
#print axioms momVariation_eq_two_div
#print axioms adm_momentum_from_shift_variation
#print axioms frw_friedmann_from_adm_variation
#print axioms frwLagrangian_hasDerivAt_a
#print axioms frwLagrangian_hasDerivAt_adot
#print axioms frwLagrangian_euler_lagrange_pieces
#print axioms frw_accel_from_euler_lagrange
#print axioms ttH_trace_zero
#print axioms ttH_transverse
#print axioms tt_kinetic_contraction
#print axioms tt_gradient_contraction
#print axioms tt_wave_action_from_adm_linearization
#print axioms summable_thetaGauss
#print axioms summable_thetaWeighted
#print axioms thetaGauss_hasDerivAt
#print axioms thetaGauss_symm
#print axioms thetaWeighted_functional
#print axioms thetaWeighted_eq_two_mul_tsum_nat
#print axioms heatZ3S3_spectral_identity
#print axioms thetaGauss_eq_one_add_two_mul_tsum_nat
#print axioms thetaWeighted_le_decay
#print axioms thetaGauss_ge_one
#print axioms thetaGauss_le_one_add
#print axioms tendsto_thetaGauss_atTop
#print axioms thetaWeighted_nonneg
#print axioms tendsto_thetaWeighted_atTop
#print axioms tendsto_div_r2_nhdsGT_zero
#print axioms tendsto_exp_div_r2_sub_one_div
#print axioms thetaGauss_sub_one_le_decay
#print axioms tendsto_t_mul_thetaWeighted
#print axioms tendsto_t2_mul_thetaWeighted
#print axioms heatKernel_scaled_eq
#print axioms heatKernel3D_S3_seeley_dewitt_a2
#print axioms heatKernel3D_S3_seeley_dewitt_a0_a1

end WavetimeP2
