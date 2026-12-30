import Mathlib

namespace WavetimeP2
open Filter Topology
open scoped BigOperators

/-! ## UV-floored branch G -/

/-- UV-floored mass function `m_reg(u, ε) = 2u / sqrt((1-u)^2 + ε^2)`. -/
noncomputable def branchGm (u ε : ℝ) : ℝ :=
  2 * u / Real.sqrt ((1 - u) ^ 2 + ε ^ 2)

/-- UV-floored lapse function `τ_reg(u, ε) = (1 + m_reg(u, ε))⁻¹`. -/
noncomputable def branchGtau (u ε : ℝ) : ℝ :=
  (1 + branchGm u ε)⁻¹

theorem branchG_uvFloored_pos_everywhere {u ε : ℝ} (hu : 0 ≤ u) (hε : 0 < ε) :
    0 < branchGtau u ε ∧ branchGtau u ε ≤ 1 := by
  have hden : 0 < Real.sqrt ((1 - u) ^ 2 + ε ^ 2) := by
    apply Real.sqrt_pos.mpr
    positivity
  have hm_nonneg : 0 ≤ branchGm u ε := by
    unfold branchGm
    exact div_nonneg (by positivity) (le_of_lt hden)
  have hden1 : 0 < 1 + branchGm u ε := by linarith
  constructor
  · unfold branchGtau
    exact inv_pos.mpr hden1
  · unfold branchGtau
    exact inv_le_one_of_one_le₀ (by linarith)

theorem branchG_uvFloored_horizon_floor {ε : ℝ} (hε : 0 < ε) :
    branchGtau 1 ε = ε / (2 + ε) := by
  unfold branchGtau branchGm
  have hsqrt : Real.sqrt ((1 - (1 : ℝ)) ^ 2 + ε ^ 2) = ε := by
    rw [show (1 - (1 : ℝ)) ^ 2 + ε ^ 2 = ε ^ 2 by ring]
    rw [Real.sqrt_sq (le_of_lt hε)]
  rw [hsqrt]
  field_simp [ne_of_gt hε]
  ring

theorem branchG_uvFloored_exterior_error {u ε : ℝ} (hu : 0 ≤ u) (hu1 : u < 1)
    (hε : 0 < ε) :
    |branchGtau u ε - (1 - u) / (1 + u)| ≤ u * ε ^ 2 / (1 - u) ^ 2 := by
  have h1u : 0 < 1 - u := by linarith
  have hden : 0 < Real.sqrt ((1 - u) ^ 2 + ε ^ 2) := by
    apply Real.sqrt_pos.mpr
    positivity
  set A : ℝ := Real.sqrt ((1 - u) ^ 2 + ε ^ 2)
  have hA_ge : 1 - u ≤ A := by
    have hsq : (1 - u) ^ 2 ≤ (1 - u) ^ 2 + ε ^ 2 := by nlinarith [sq_nonneg ε]
    have h := Real.sqrt_le_sqrt hsq
    have h' : Real.sqrt ((1 - u) ^ 2) = 1 - u := by
      rw [Real.sqrt_sq (le_of_lt h1u)]
    linarith
  have hA_pos : 0 < A := lt_of_lt_of_le h1u hA_ge
  have hm : branchGm u ε = 2 * u / A := by rfl
  have hm_le : branchGm u ε ≤ 2 * u / (1 - u) := by
    rw [hm]
    exact div_le_div_of_nonneg_left (by positivity) h1u hA_ge
  have htau_eq : branchGtau u ε = A / (A + 2 * u) := by
    unfold branchGtau branchGm
    have hAne : A ≠ 0 := ne_of_gt hA_pos
    field_simp [hAne]
    rw [show A = Real.sqrt ((1 - u) ^ 2 + ε ^ 2) from rfl]
    ring
  have hdiff_nonneg : 0 ≤ branchGtau u ε - (1 - u) / (1 + u) := by
    rw [htau_eq]
    field_simp [ne_of_gt (by positivity : (0 : ℝ) < 1 + u)]
    have hnu : 0 ≤ u * (A - (1 - u)) := mul_nonneg hu (by linarith)
    nlinarith [hnu]
  rw [abs_of_nonneg hdiff_nonneg]
  have hnum : A - (1 - u) = ε ^ 2 / (A + (1 - u)) := by
    field_simp [ne_of_gt hA_pos, ne_of_gt (by positivity : (0 : ℝ) < A + (1 - u))]
    have hA2 : A ^ 2 = (1 - u) ^ 2 + ε ^ 2 := by
      unfold A
      exact Real.sq_sqrt (by positivity)
    nlinarith [hA2]
  have hA_ge2 : 2 * (1 - u) ≤ A + (1 - u) := by linarith
  have hfrac1 : A - (1 - u) ≤ ε ^ 2 / (2 * (1 - u)) := by
    rw [hnum]
    exact div_le_div_of_nonneg_left (sq_nonneg ε) (by positivity) hA_ge2
  have hreq : branchGtau u ε - (1 - u) / (1 + u) =
      2 * u * (A - (1 - u)) / ((A + 2 * u) * (1 + u)) := by
    rw [htau_eq]
    field_simp [ne_of_gt hA_pos, ne_of_gt (by positivity : (0 : ℝ) < 1 + u),
      ne_of_gt (by positivity : (0 : ℝ) < A + 2 * u)]
    ring
  have hAplus : 1 - u ≤ A + 2 * u := by linarith
  have h1u2 : 1 - u ≤ (A + 2 * u) * (1 + u) := by
    have h1up : 1 ≤ 1 + u := by linarith
    nlinarith [mul_nonneg hu (by positivity : 0 ≤ A + 2 * u)] 
  have hbound : 2 * u * (A - (1 - u)) / ((A + 2 * u) * (1 + u)) ≤
      u * ε ^ 2 / (1 - u) ^ 2 := by
    have hstep1 : 2 * u * (A - (1 - u)) ≤ u * ε ^ 2 / (1 - u) := by
      have h := mul_le_mul_of_nonneg_left hfrac1 (by positivity : 0 ≤ 2 * u)
      field_simp [ne_of_gt h1u] at h ⊢
      nlinarith [h]
    calc 2 * u * (A - (1 - u)) / ((A + 2 * u) * (1 + u))
        ≤ (u * ε ^ 2 / (1 - u)) / ((A + 2 * u) * (1 + u)) := by
          exact div_le_div_of_nonneg_right hstep1 (by positivity)
      _ ≤ (u * ε ^ 2 / (1 - u)) / (1 - u) := by
          have hpos : 0 ≤ u * ε ^ 2 / (1 - u) := by positivity
          exact div_le_div_of_nonneg_left hpos h1u h1u2
      _ = u * ε ^ 2 / (1 - u) ^ 2 := by field_simp [ne_of_gt h1u]
  rw [hreq]
  exact hbound

theorem branchG_uvFloored_numeric_certificate {ε : ℝ} (hε : 0 < ε) (hεle : ε ≤ 10 ^ (-5 : ℤ)) :
    |branchGtau (1 / 10) ε - 9 / 11| < 10 ^ (-9 : ℤ) := by
  have h := branchG_uvFloored_exterior_error (u := 1 / 10) (ε := ε) (by norm_num) (by norm_num) hε
  have htarget : (1 - (1 / 10 : ℝ)) / (1 + (1 / 10 : ℝ)) = 9 / 11 := by norm_num
  rw [htarget] at h
  have hle : (1 / 10 : ℝ) * ε ^ 2 / (1 - (1 / 10 : ℝ)) ^ 2 ≤ 1 / 10 * (10 ^ (-5 : ℤ)) ^ 2 / (9 / 10) ^ 2 := by
    have heps2 : ε ^ 2 ≤ (10 ^ (-5 : ℤ)) ^ 2 := by
      have h0 : 0 ≤ ε := le_of_lt hε
      nlinarith [sq_nonneg (ε - 10 ^ (-5 : ℤ))]
    have hpos : 0 < (1 - (1 / 10 : ℝ)) ^ 2 / 10 := by norm_num
    calc (1 / 10 : ℝ) * ε ^ 2 / (1 - (1 / 10 : ℝ)) ^ 2
        ≤ (1 / 10 : ℝ) * (10 ^ (-5 : ℤ)) ^ 2 / (1 - (1 / 10 : ℝ)) ^ 2 := by
          have hnumle : (1 / 10 : ℝ) * ε ^ 2 ≤ (1 / 10 : ℝ) * (10 ^ (-5 : ℤ)) ^ 2 :=
            mul_le_mul_of_nonneg_left heps2 (by norm_num)
          exact div_le_div_of_nonneg_right hnumle (by positivity)
      _ = 1 / 10 * (10 ^ (-5 : ℤ)) ^ 2 / (9 / 10) ^ 2 := by norm_num
  have hnum : (1 / 10 : ℝ) * (10 ^ (-5 : ℤ)) ^ 2 / (9 / 10) ^ 2 < 10 ^ (-9 : ℤ) := by
    norm_num [zpow_neg]
  linarith



theorem branchG_uvFloored_matches_schwarzschild_sqrt {u : ℝ} (hu : 0 ≤ u) (hu1 : u < 1) :
    branchGtau u 0 = Real.sqrt (1 - 4 * u / (1 + u) ^ 2) := by
  have h1u : 0 < 1 - u := by linarith
  have h1up : 0 < 1 + u := by linarith
  have hsqrt : Real.sqrt ((1 - u) ^ 2 + (0 : ℝ) ^ 2) = 1 - u := by
    rw [show (1 - u) ^ 2 + (0 : ℝ) ^ 2 = (1 - u) ^ 2 by ring]
    exact Real.sqrt_sq (le_of_lt h1u)
  have htau : branchGtau u 0 = (1 - u) / (1 + u) := by
    unfold branchGtau branchGm
    rw [hsqrt]
    field_simp [ne_of_gt h1u, ne_of_gt h1up]
    ring
  rw [htau]
  have harg : 1 - 4 * u / (1 + u) ^ 2 = ((1 - u) / (1 + u)) ^ 2 := by
    field_simp [ne_of_gt h1up]
    ring
  rw [harg]
  exact (Real.sqrt_sq (div_nonneg (le_of_lt h1u) (le_of_lt h1up))).symm

/-! ## Static tidal Love number and UV matching -/

/-- Schwarzschild exterior metric function `f(r) = 1 - 2M/r`. -/
noncomputable def tidalF (M r : ℝ) : ℝ := 1 - 2 * M / r

/-- Polynomial static `ℓ = 2` tidal solution `H_int(r) = r² f(r) = r² - 2Mr`. -/
noncomputable def tidalH (M r : ℝ) : ℝ := r ^ 2 - 2 * M * r

/-- Static polar tidal ODE with the given derivative values `H'` and `H''`. -/
noncomputable def tidalODE (M H H' H'' r : ℝ) : ℝ :=
  H'' + (2 / r + (2 * M / r ^ 2) / tidalF M r) * H' -
    (6 / (r ^ 2 * tidalF M r) + 4 * M ^ 2 / (r ^ 4 * tidalF M r ^ 2)) * H

theorem tidalH_hasDerivAt (M r : ℝ) :
    HasDerivAt (tidalH M) (2 * r - 2 * M) r := by
  unfold tidalH
  have h1 : HasDerivAt (fun x : ℝ => x ^ 2) (2 * r) r := by
    simpa using hasDerivAt_pow 2 r
  have h2 : HasDerivAt (fun x : ℝ => 2 * M * x) (2 * M) r := by
    simpa using (hasDerivAt_id r).const_mul (2 * M)
  have h := h1.sub h2
  convert h using 1

theorem tidalH_deriv_hasDerivAt (M r : ℝ) :
    HasDerivAt (fun x : ℝ => 2 * x - 2 * M) 2 r := by
  have h1 : HasDerivAt (fun x : ℝ => 2 * x) 2 r := by
    simpa using (hasDerivAt_id r).const_mul (2 : ℝ)
  have h2 : HasDerivAt (fun _ : ℝ => 2 * M) 0 r := by
    simpa using (hasDerivAt_const r (2 * M))
  convert h1.sub h2 using 1
  ring

theorem tidalH_solves_ode {M r : ℝ} (hM : 0 < M) (hr : 2 * M < r) :
    tidalODE M (tidalH M r) (2 * r - 2 * M) 2 r = 0 := by
  unfold tidalODE tidalH tidalF
  have hr0 : r ≠ 0 := by nlinarith
  have hf : 1 - 2 * M / r ≠ 0 := by
    intro h
    have hh : 1 - 2 * M / r = 0 := h
    field_simp [hr0] at hh
    nlinarith
  field_simp [hr0, hf]
  ring

/-- Determinant of the two-mode `(H, H')` boundary matching matrix for the
growing `r² - 2Mr` and decaying `r⁻³` static tidal solutions. -/
noncomputable def tidalMatchingDet (M r0 : ℝ) : ℝ :=
  (tidalH M r0) * (-3 / r0 ^ 4) - (2 * r0 - 2 * M) * (1 / r0 ^ 3)

/-- Coefficient of the growing `r² - 2Mr` mode obtained from the same boundary
matching system. -/
noncomputable def tidalGrowingCoeff (M r0 H0 H0' : ℝ) : ℝ :=
  (H0 * (-3 / r0 ^ 4) - H0' * (1 / r0 ^ 3)) / tidalMatchingDet M r0

/-- Coefficient of the decaying `r⁻³` mode obtained by solving the `2 × 2`
boundary-matching system for `(H(r₀), H'(r₀))` at an inner radius `r₀ > 2M`. -/
noncomputable def tidalDecayingCoeff (M r0 H0 H0' : ℝ) : ℝ :=
  (tidalH M r0 * H0' - (2 * r0 - 2 * M) * H0) / tidalMatchingDet M r0

theorem tidalMatchingDet_ne_zero {M r0 : ℝ} (hM : 0 < M) (hr0 : 2 * M < r0) :
    tidalMatchingDet M r0 ≠ 0 := by
  have hr0pos : 0 < r0 := by linarith
  have hr : r0 ≠ 0 := ne_of_gt hr0pos
  have hg : 0 < r0 ^ 2 - 2 * M * r0 := by
    have h1 : 0 < r0 := hr0pos
    have h2 : 0 < r0 - 2 * M := by linarith
    nlinarith [mul_pos h1 h2]
  have hg' : 0 < 2 * r0 - 2 * M := by linarith
  have hpos : 0 < 3 * (r0 ^ 2 - 2 * M * r0) / r0 ^ 4 +
      (2 * r0 - 2 * M) / r0 ^ 3 := by positivity
  have hrew : tidalMatchingDet M r0 =
      -(3 * (r0 ^ 2 - 2 * M * r0) / r0 ^ 4 +
        (2 * r0 - 2 * M) / r0 ^ 3) := by
    unfold tidalMatchingDet tidalH
    field_simp [hr]
    ring
  rw [hrew]
  linarith

theorem tidal_matching_2x2 {M r0 H0 H0' : ℝ} (hdet : tidalMatchingDet M r0 ≠ 0) :
    tidalH M r0 * tidalGrowingCoeff M r0 H0 H0' +
        (1 / r0 ^ 3) * tidalDecayingCoeff M r0 H0 H0' = H0 ∧
      (2 * r0 - 2 * M) * tidalGrowingCoeff M r0 H0 H0' +
        (-3 / r0 ^ 4) * tidalDecayingCoeff M r0 H0 H0' = H0' := by
  have hr0 : r0 ≠ 0 := by
    intro h0
    apply hdet
    simp [tidalMatchingDet, h0]
  constructor <;>
    unfold tidalGrowingCoeff tidalDecayingCoeff <;>
    field_simp [hdet, hr0] <;> unfold tidalMatchingDet <;>
    field_simp [hr0] <;> ring

/-- Quantitative static tidal ratio at a matching radius: decaying over growing
Cramer coefficient for the boundary data `(H0,H0')=(1,0)`. -/
noncomputable def tidalLoveNumber (M r0 : ℝ) : ℝ :=
  tidalDecayingCoeff M r0 1 0 / tidalGrowingCoeff M r0 1 0

theorem tidalLoveNumber_eq {M r0 : ℝ} (hM : 0 < M) (hr0 : 2 * M < r0) :
    tidalLoveNumber M r0 = (2 * (r0 - M) * r0 ^ 4) / 3 := by
  have hdet := tidalMatchingDet_ne_zero hM hr0
  have hr0pos : 0 < r0 := by linarith
  unfold tidalLoveNumber tidalDecayingCoeff tidalGrowingCoeff
  field_simp [hdet]
  ring

theorem tidal_love_number_zero_vs_uv {M r0 : ℝ} (hM : 0 < M) (hr0 : 2 * M < r0) :
    tidalODE M (tidalH M r0) (2 * r0 - 2 * M) 2 r0 = 0 ∧
      HasDerivAt (tidalH M) (2 * r0 - 2 * M) r0 ∧
      tidalDecayingCoeff M r0 1 0 ≠ 0 := by
  refine ⟨tidalH_solves_ode hM hr0, tidalH_hasDerivAt M r0, ?_⟩
  have hdet := tidalMatchingDet_ne_zero hM hr0
  have hg' : 2 * r0 - 2 * M ≠ 0 := by linarith
  unfold tidalDecayingCoeff
  have hnum : tidalH M r0 * 0 - (2 * r0 - 2 * M) * 1 =
      -(2 * r0 - 2 * M) := by ring
  rw [hnum]
  exact div_ne_zero (neg_ne_zero.mpr hg') hdet

/-! ## Anisotropic birefringence multipole tracking -/

/-- Directional birefringence amplitude `β = α / 2`. -/
noncomputable def birefringenceBeta (alpha : ℝ) : ℝ := alpha / 2

noncomputable def birefringencePowerSpectrum (Caa : ℝ) : ℝ := Caa / 4

/-- Mean birefringence power spectrum averaged over the first `N` multipoles. -/
noncomputable def multipoleAveragePowerSpectrum (alpha : ℕ → ℝ) (N : ℕ) : ℝ :=
  (∑ l ∈ Finset.range N, birefringencePowerSpectrum (alpha l ^ 2)) / (N : ℝ)

theorem multipoleAveragePowerSpectrum_eq (alpha : ℕ → ℝ) (N : ℕ) :
    multipoleAveragePowerSpectrum alpha N =
      (1 / 4) * ((∑ l ∈ Finset.range N, alpha l ^ 2) / (N : ℝ)) := by
  unfold multipoleAveragePowerSpectrum birefringencePowerSpectrum
  have hsum : (∑ l ∈ Finset.range N, alpha l ^ 2 / 4) =
      (1 / 4) * ∑ l ∈ Finset.range N, alpha l ^ 2 := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro l hl
    ring
  rw [hsum, mul_div_assoc]

theorem birefringence_anisotropic_multipole_tracking {alpha0 alphal : ℝ}
    (halpha0 : alpha0 ≠ 0) :
    birefringenceBeta alphal / birefringenceBeta alpha0 = alphal / alpha0 ∧
      birefringencePowerSpectrum (alphal ^ 2) =
        (1 / 4) * alphal ^ 2 := by
  constructor
  · unfold birefringenceBeta
    field_simp [halpha0]
  · unfold birefringencePowerSpectrum
    ring

/-! ## Jacobson Clausius–Raychaudhuri closure -/

/-- Integrated Raychaudhuri area change. -/
noncomputable def raychaudhuriDeltaArea (R σ2 A lam : ℝ) : ℝ :=
  -A * lam ^ 2 * (R + σ2) / 2

/-- Bekenstein–Hawking entropy change. -/
noncomputable def bekensteinHawkingDeltaS (G hbar ΔA : ℝ) : ℝ :=
  ΔA / (4 * G * hbar)

/-- Unruh/Hawking temperature. -/
noncomputable def unruhTemperature (hbar κ : ℝ) : ℝ :=
  hbar * κ / (2 * Real.pi)

theorem jacobson_clausius_raychaudhuri_einstein {G hbar kappa A lam Rkk sigma2 Tkk : ℝ}
    (hG : G ≠ 0) (hhbar : hbar ≠ 0) (hkappa : kappa ≠ 0) (hA : A ≠ 0) (hlam : lam ≠ 0)
    (hClausius :
      unruhTemperature hbar kappa *
        (bekensteinHawkingDeltaS G hbar (raychaudhuriDeltaArea Rkk sigma2 A lam) +
          (A * lam ^ 2 * sigma2) / (8 * G * hbar)) =
        -A * lam ^ 2 * kappa * Tkk / 2) :
    Rkk = 8 * Real.pi * G * Tkk := by
  unfold raychaudhuriDeltaArea bekensteinHawkingDeltaS unruhTemperature at hClausius
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  field_simp [hG, hhbar, hkappa, hA, hlam, hpi] at hClausius
  nlinarith [hClausius]

#print axioms branchG_uvFloored_matches_schwarzschild_sqrt
#print axioms branchG_uvFloored_pos_everywhere
#print axioms branchG_uvFloored_horizon_floor
#print axioms branchG_uvFloored_exterior_error
#print axioms branchG_uvFloored_numeric_certificate
#print axioms tidalH_hasDerivAt
#print axioms tidalH_deriv_hasDerivAt
#print axioms tidalH_solves_ode
#print axioms tidalMatchingDet_ne_zero
#print axioms tidal_matching_2x2
#print axioms tidalLoveNumber_eq
#print axioms tidal_love_number_zero_vs_uv
#print axioms multipoleAveragePowerSpectrum_eq
#print axioms birefringence_anisotropic_multipole_tracking
#print axioms jacobson_clausius_raychaudhuri_einstein

end WavetimeP2
