import Mathlib

/-!
# Wavetime Paper 2 — Part 04
Variational monopole and multipole weave mitosis, the wave-speed floor,
anisotropic mitosis / dynamical isotropization, and the finite-patch Buchert
backreaction with shear.
-/

namespace WavetimeP2

open scoped BigOperators
open Filter Topology

/-! ## Paper 1 tick / light-speed conventions -/

/-- The weave tick at mass cost `m`: `tick m = 1/(1+m)`. -/
noncomputable def tick (m : ℝ) : ℝ := 1 / (1 + m)

/-- The local wave speed `c_eff = c * tick m`. -/
noncomputable def lightSpeed (c m : ℝ) : ℝ := c * tick m

/-! ## Cell free energy and the mitosis threshold -/

/-- Cell free energy `F(V;Q) = ρ_cell V + κ Q²/V`. -/
noncomputable def cellFreeEnergy (ρ κ Q V : ℝ) : ℝ :=
  ρ * V + κ * Q ^ 2 / V

/-- Derivative of the free energy with respect to cell volume. -/
theorem cellFreeEnergy_hasDerivAt (ρ κ Q V : ℝ) (hV : V ≠ 0) :
    HasDerivAt (fun V' => cellFreeEnergy ρ κ Q V') (ρ - κ * Q ^ 2 / V ^ 2) V := by
  unfold cellFreeEnergy
  have h1 : HasDerivAt (fun V' : ℝ => ρ * V') ρ V := by
    simpa using (hasDerivAt_id V).const_mul ρ
  have h2 : HasDerivAt (fun V' : ℝ => κ * Q ^ 2 / V') (-(κ * Q ^ 2) / V ^ 2) V := by
    have hinv : HasDerivAt (fun V' : ℝ => V'⁻¹) (-(V ^ 2)⁻¹) V := by
      simpa using hasDerivAt_inv hV
    have h3 := hinv.const_mul (κ * Q ^ 2)
    have h5 : κ * Q ^ 2 * (-(V ^ 2)⁻¹) = -(κ * Q ^ 2) / V ^ 2 := by
      field_simp [hV]
    rw [← h5]
    simpa [div_eq_mul_inv] using h3
  have hadd := h1.add h2
  have hval : ρ + (-(κ * Q ^ 2) / V ^ 2) = ρ - κ * Q ^ 2 / V ^ 2 := by ring
  rw [hval] at hadd
  convert hadd using 1

/-- The critical cell volume `V* = Q √(κ/ρ)`. -/
noncomputable def criticalVolume (ρ κ Q : ℝ) : ℝ :=
  Q * Real.sqrt (κ / ρ)

/-- The unique global minimum of the cell free energy on `V > 0`. -/
theorem cellFreeEnergy_unique_min {ρ κ Q : ℝ} (hρ : 0 < ρ) (hκ : 0 < κ) (hQ : 0 < Q) :
    ∀ V : ℝ, 0 < V →
      cellFreeEnergy ρ κ Q (criticalVolume ρ κ Q) ≤ cellFreeEnergy ρ κ Q V ∧
      (cellFreeEnergy ρ κ Q V = cellFreeEnergy ρ κ Q (criticalVolume ρ κ Q) ↔
        V = criticalVolume ρ κ Q) := by
  intro V hV
  set Vstar := criticalVolume ρ κ Q
  have hratio : 0 < κ / ρ := div_pos hκ hρ
  have hVstar_pos : 0 < Vstar := by
    unfold Vstar criticalVolume
    exact mul_pos hQ (Real.sqrt_pos.mpr hratio)
  have hVstar_sq : Vstar ^ 2 = κ * Q ^ 2 / ρ := by
    unfold Vstar criticalVolume
    rw [mul_pow, Real.sq_sqrt (le_of_lt hratio)]
    field_simp [ne_of_gt hρ]
  unfold cellFreeEnergy
  have hdiff : (ρ * V + κ * Q ^ 2 / V) - (ρ * Vstar + κ * Q ^ 2 / Vstar)
      = ρ * (V - Vstar) ^ 2 / V := by
    have hVne : V ≠ 0 := ne_of_gt hV
    have hVsne : Vstar ≠ 0 := ne_of_gt hVstar_pos
    have hκQ : κ * Q ^ 2 = ρ * Vstar ^ 2 := by
      rw [hVstar_sq]; field_simp [ne_of_gt hρ]
    field_simp [hVne, hVsne]
    nlinarith [hκQ]
  constructor
  · have hnonneg : 0 ≤ ρ * (V - Vstar) ^ 2 / V := by positivity
    linarith [hdiff]
  · constructor
    · intro h
      have hzero : ρ * (V - Vstar) ^ 2 / V = 0 := by linarith [hdiff]
      have hVne : V ≠ 0 := ne_of_gt hV
      have hnum : ρ * (V - Vstar) ^ 2 = 0 := by
        field_simp [hVne] at hzero
        linarith
      have hsq : (V - Vstar) ^ 2 = 0 := by
        rcases mul_eq_zero.mp hnum with h1 | h1
        · exact absurd h1 (ne_of_gt hρ)
        · exact h1
      have := (pow_eq_zero_iff (n := 2) (by norm_num)).mp hsq
      linarith
    · intro h; subst h; ring

/-- Exact discrete mitosis threshold: doubling the cell volume lowers the free
energy iff `Q/V > √(2ρ/κ)`. -/
theorem mitosis_threshold_iff {ρ κ Q V : ℝ} (hρ : 0 < ρ) (hκ : 0 < κ)
    (hQ : 0 < Q) (hV : 0 < V) :
    cellFreeEnergy ρ κ Q (2 * V) < cellFreeEnergy ρ κ Q V ↔
      Real.sqrt (2 * ρ / κ) < Q / V := by
  unfold cellFreeEnergy
  have hVne : V ≠ 0 := ne_of_gt hV
  have hne : (2 * V) ≠ 0 := by positivity
  have hdiff : (ρ * (2 * V) + κ * Q ^ 2 / (2 * V)) - (ρ * V + κ * Q ^ 2 / V)
      = (2 * ρ * V ^ 2 - κ * Q ^ 2) / (2 * V) := by
    field_simp [hVne, hne]
    ring
  have hiff : (ρ * (2 * V) + κ * Q ^ 2 / (2 * V) < ρ * V + κ * Q ^ 2 / V) ↔
      2 * ρ * V ^ 2 < κ * Q ^ 2 := by
    have hden : 0 < 2 * V := by positivity
    constructor
    · intro h
      have hlt : (ρ * (2 * V) + κ * Q ^ 2 / (2 * V)) -
          (ρ * V + κ * Q ^ 2 / V) < 0 := by linarith
      rw [hdiff] at hlt
      rcases (div_neg_iff.mp hlt) with h' | h'
      · linarith
      · linarith
    · intro h
      have hlt : (2 * ρ * V ^ 2 - κ * Q ^ 2) / (2 * V) < 0 :=
        div_neg_of_neg_of_pos (by linarith) hden
      rw [← hdiff] at hlt
      linarith
  rw [hiff]
  have hsqrtpos : 0 < Real.sqrt (2 * ρ / κ) := Real.sqrt_pos.mpr (by positivity)
  have hQVpos : 0 < Q / V := div_pos hQ hV
  have hsqiff : Real.sqrt (2 * ρ / κ) < Q / V ↔ 2 * ρ / κ < (Q / V) ^ 2 :=
    Real.sqrt_lt (x := 2 * ρ / κ) (y := Q / V) (by positivity) (by positivity)
  rw [hsqiff]
  have hQV2 : (Q / V) ^ 2 = Q ^ 2 / V ^ 2 := by field_simp [hVne]
  rw [hQV2, div_lt_div_iff₀ hκ (by positivity)]
  constructor <;> intro h <;> nlinarith

/-! ## The unconditional light-speed floor -/

/-- One mitosis regulation step at critical mass cost `mcrit`. -/
noncomputable def mitosisStep (m mcrit : ℝ) : ℝ :=
  if mcrit < m then m / 2 else m

/-- A cell initialized below `2 mcrit` reaches `m ≤ mcrit` after one step and
stays there. -/
theorem mitosisStep_below_crit {m mcrit : ℝ} (hmc : 0 < mcrit) (hm : m ≤ 2 * mcrit) :
    mitosisStep m mcrit ≤ mcrit := by
  unfold mitosisStep
  split_ifs with h
  · linarith
  · linarith

/-- Once `m ≤ mcrit`, the rule leaves the cell untouched. -/
theorem mitosisStep_fixed_of_le_crit {m mcrit : ℝ} (hm : m ≤ mcrit) :
    mitosisStep m mcrit = m := by
  unfold mitosisStep
  rw [if_neg (not_lt.mpr hm)]

/-- **Unconditional covariant wave-speed floor**:
every regulated cell admits `c_eff = c/(1+m) ≥ c/(1+√(2ρ/κ)) > 0`. -/
theorem mitosis_lightSpeed_floor {c ρ κ mcrit m : ℝ}
    (hc : 0 < c) (hρ : 0 < ρ) (hκ : 0 < κ)
    (hmc_def : mcrit = Real.sqrt (2 * ρ / κ)) (hm0 : 0 ≤ m) (hm : m ≤ mcrit) :
    lightSpeed c m ≥ c / (1 + Real.sqrt (2 * ρ / κ)) ∧
      0 < c / (1 + Real.sqrt (2 * ρ / κ)) := by
  have hmc_pos : 0 < mcrit := by
    rw [hmc_def]; apply Real.sqrt_pos.mpr; positivity
  have hden : 0 < 1 + m := by linarith
  have hle : 1 + m ≤ 1 + mcrit := by linarith
  constructor
  · unfold lightSpeed tick
    have hdiv : 1 / (1 + m) ≥ 1 / (1 + mcrit) :=
      one_div_le_one_div_of_le hden hle
    calc c * (1 / (1 + m)) ≥ c * (1 / (1 + mcrit)) :=
          mul_le_mul_of_nonneg_left hdiv (le_of_lt hc)
      _ = c / (1 + mcrit) := by ring
      _ = c / (1 + Real.sqrt (2 * ρ / κ)) := by rw [hmc_def]
  · positivity

/-! ## Vacuum equation of state and imperfect containment -/

/-- Vacuum energy of a cell at ground-state density `ρ_cell`. -/
noncomputable def vacuumEnergy (ρ V : ℝ) : ℝ := ρ * V

/-- Vacuum pressure `p = -∂E_vac/∂V = -ρ_cell` (`w = -1`). -/
theorem mitosis_chemicalPotential_eos_neg_one {ρ V : ℝ} (hρ : ρ ≠ 0) :
    deriv (vacuumEnergy ρ) V = ρ ∧
      -(deriv (vacuumEnergy ρ) V) = -ρ ∧
      (-(deriv (vacuumEnergy ρ) V)) / ρ = -1 := by
  have hd : HasDerivAt (vacuumEnergy ρ) ρ V := by
    unfold vacuumEnergy
    simpa using (hasDerivAt_id V).const_mul ρ
  have hderiv : deriv (vacuumEnergy ρ) V = ρ := hd.deriv
  refine ⟨hderiv, ?_, ?_⟩
  · rw [hderiv]
  · rw [hderiv]
    field_simp [hρ]

/-- Effective equation-of-state parameter of imperfect containment
`ρ_cell(a) = ρ0 a^{-δ}`: `w_eff = -1 + δ/3`. -/
theorem imperfect_containment_w_eff {ρ0 δ a : ℝ} (hρ0 : 0 < ρ0) (ha : 0 < a) :
    let ρ := fun a : ℝ => ρ0 * a ^ (-δ)
    let E := fun a : ℝ => ρ a * a ^ 3
    let p := fun a : ℝ => -(1 / (3 * a ^ 2)) * deriv E a
    p a / ρ a = -1 + δ / 3 := by
  intro ρ E p
  have hρpos : 0 < ρ a := by
    unfold ρ
    exact mul_pos hρ0 (Real.rpow_pos_of_pos ha _)
  have hρne : ρ a ≠ 0 := ne_of_gt hρpos
  have hpow : HasDerivAt (fun x : ℝ => x ^ (-δ)) ((-δ) * a ^ (-δ - 1)) a := by
    simpa using Real.hasDerivAt_rpow_const (x := a) (p := -δ) (Or.inl (ne_of_gt ha))
  have hρ : HasDerivAt ρ (ρ0 * ((-δ) * a ^ (-δ - 1))) a := by
    simpa [ρ] using hpow.const_mul ρ0
  have h3 : HasDerivAt (fun x : ℝ => x ^ 3) (3 * a ^ 2) a := by
    simpa using hasDerivAt_pow 3 a
  have hE : HasDerivAt E
      (ρ0 * ((-δ) * a ^ (-δ - 1)) * a ^ 3 + ρ a * (3 * a ^ 2)) a := by
    have hprod := hρ.mul h3
    convert hprod using 1
  have hrpow : a ^ (-δ - 1) * a ^ 3 = a ^ (-δ) * a ^ 2 := by
    rw [← Real.rpow_natCast a 3, ← Real.rpow_natCast a 2]
    calc a ^ (-δ - 1) * a ^ (3 : ℝ) = a ^ (-δ - 1 + 3) :=
          (Real.rpow_add ha (-δ - 1) 3).symm
      _ = a ^ (-δ + 2) := by congr 1; ring
      _ = a ^ (-δ) * a ^ (2 : ℝ) := Real.rpow_add ha (-δ) 2
  have hEeq : deriv E a = ρ a * a ^ 2 * (3 - δ) := by
    rw [hE.deriv]
    unfold ρ
    calc ρ0 * (-δ * a ^ (-δ - 1)) * a ^ 3 + ρ0 * a ^ (-δ) * (3 * a ^ 2)
        = ρ0 * (-δ) * (a ^ (-δ - 1) * a ^ 3) + ρ0 * a ^ (-δ) * (3 * a ^ 2) := by ring
      _ = ρ0 * (-δ) * (a ^ (-δ) * a ^ 2) + ρ0 * a ^ (-δ) * (3 * a ^ 2) := by rw [hrpow]
      _ = ρ0 * a ^ (-δ) * a ^ 2 * (3 - δ) := by ring
  have hpa : p a = -ρ a * (3 - δ) / 3 := by
    unfold p
    rw [hEeq]
    field_simp [ne_of_gt ha]
    try ring
  rw [hpa]
  field_simp [hρne]
  ring

/-! ## Multipole energy hierarchy -/

/-- Exterior multipole energy `E_ℓ(V) = C_ℓ V^{-(2ℓ+1)/3}`. -/
noncomputable def multipoleEnergy (C : ℝ) (ℓ : ℕ) (V : ℝ) : ℝ :=
  C * V ^ (-((2 * ℓ + 1 : ℝ) / 3))

/-- Higher multipoles blow up faster under compression:
`E_{ℓ₂}(V)/E_{ℓ₁}(V) → +∞` as `V → 0⁺` whenever `ℓ₂ > ℓ₁`. -/
theorem multipole_exterior_energy_scaling {C₁ C₂ : ℝ} (hC₁ : 0 < C₁) (hC₂ : 0 < C₂)
    {ℓ₁ ℓ₂ : ℕ} (hℓ : ℓ₁ < ℓ₂) :
    Tendsto (fun V : ℝ => multipoleEnergy C₂ ℓ₂ V / multipoleEnergy C₁ ℓ₁ V)
      (𝓝[>] 0) atTop := by
  have he : 0 < 2 * ((ℓ₂ : ℝ) - (ℓ₁ : ℝ)) / 3 := by
    have : (ℓ₁ : ℝ) < ℓ₂ := Nat.cast_lt.mpr hℓ
    positivity
  have hpow : Tendsto (fun V : ℝ => V ^ (-(2 * ((ℓ₂ : ℝ) - (ℓ₁ : ℝ)) / 3)))
      (𝓝[>] 0) atTop :=
    tendsto_rpow_neg_nhdsGT_zero (by linarith)
  have hlim : Tendsto
      (fun V : ℝ => (C₂ / C₁) * V ^ (-(2 * ((ℓ₂ : ℝ) - (ℓ₁ : ℝ)) / 3)))
      (𝓝[>] 0) atTop :=
    Tendsto.const_mul_atTop (div_pos hC₂ hC₁) hpow
  refine hlim.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with V hV
  have hVpos : 0 < V := hV
  unfold multipoleEnergy
  have hratio : V ^ (-((2 * (ℓ₂ : ℝ) + 1) / 3)) /
      V ^ (-((2 * (ℓ₁ : ℝ) + 1) / 3)) =
      V ^ (-(2 * ((ℓ₂ : ℝ) - (ℓ₁ : ℝ)) / 3)) := by
    rw [← Real.rpow_sub hVpos]
    congr 1
    ring
  symm
  have hC1ne : C₁ ≠ 0 := ne_of_gt hC₁
  have hVpow₂_ne : V ^ (-((2 * (ℓ₂ : ℝ) + 1) / 3)) ≠ 0 :=
    ne_of_gt (Real.rpow_pos_of_pos hVpos _)
  have hVpow₁_ne : V ^ (-((2 * (ℓ₁ : ℝ) + 1) / 3)) ≠ 0 :=
    ne_of_gt (Real.rpow_pos_of_pos hVpos _)
  rw [show C₂ * V ^ (-((2 * (ℓ₂ : ℝ) + 1) / 3)) /
        (C₁ * V ^ (-((2 * (ℓ₁ : ℝ) + 1) / 3)))
      = (C₂ / C₁) * (V ^ (-((2 * (ℓ₂ : ℝ) + 1) / 3)) /
          V ^ (-((2 * (ℓ₁ : ℝ) + 1) / 3))) by
        field_simp [hC1ne]]
  rw [hratio]

/-! ## Anisotropic / axial mitosis -/

/-- Anisotropic cell free energy with axes `(a_x, a_y, a_z)` and directional
congestion loads `(Q_x, Q_y, Q_z)`. -/
noncomputable def anisoFreeEnergy (ρ κ ax ay az Qx Qy Qz : ℝ) : ℝ :=
  ρ * (ax * ay * az) + κ * (Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2 + Qz ^ 2 / az ^ 2)

/-- Isotropic mitosis scales all axes by `2^{1/3}`. -/
noncomputable def isoMitosis (ax ay az : ℝ) : ℝ × ℝ × ℝ :=
  (ax * (2 : ℝ) ^ (1 / 3 : ℝ), ay * (2 : ℝ) ^ (1 / 3 : ℝ),
    az * (2 : ℝ) ^ (1 / 3 : ℝ))

/-- Axial mitosis doubles the `z`-axis. -/
noncomputable def axialMitosis (ax ay az : ℝ) : ℝ × ℝ × ℝ := (ax, ay, 2 * az)

/-- Both isotropic and axial mitosis double the volume and pay the same
`a_0` creation cost `+ρ V`. -/
theorem mitosis_both_double_volume (ax ay az : ℝ) :
    (isoMitosis ax ay az).1 * (isoMitosis ax ay az).2.1 *
        (isoMitosis ax ay az).2.2 = 2 * (ax * ay * az) ∧
    (axialMitosis ax ay az).1 * (axialMitosis ax ay az).2.1 *
        (axialMitosis ax ay az).2.2 = 2 * (ax * ay * az) := by
  constructor
  · have h : (2 : ℝ) ^ (1 / 3 : ℝ) * (2 : ℝ) ^ (1 / 3 : ℝ) *
        (2 : ℝ) ^ (1 / 3 : ℝ) = 2 := by
      rw [← Real.rpow_add (by norm_num : (2 : ℝ) > 0)]
      rw [← Real.rpow_add (by norm_num : (2 : ℝ) > 0)]
      norm_num
    simp only [isoMitosis]
    calc ax * (2 : ℝ) ^ (1 / 3 : ℝ) * (ay * (2 : ℝ) ^ (1 / 3 : ℝ)) *
          (az * (2 : ℝ) ^ (1 / 3 : ℝ))
        = ax * ay * az * ((2 : ℝ) ^ (1 / 3 : ℝ) * (2 : ℝ) ^ (1 / 3 : ℝ) *
            (2 : ℝ) ^ (1 / 3 : ℝ)) := by ring
      _ = 2 * (ax * ay * az) := by rw [h]; ring
  · simp only [axialMitosis]
    ring

/-- Comparing congestion savings: axial mitosis along `z` strictly beats
isotropic mitosis iff
`(3/4 - (1 - 2^{-2/3})) q_z² > (1 - 2^{-2/3})(q_x² + q_y²)`, and strictly
beats doing nothing iff `ρ V < (3/4) κ q_z²`. -/
theorem axial_vs_isotropic_mitosis_beats_quadrupole {ρ κ ax ay az Qx Qy Qz : ℝ}
    (hκ : 0 < κ) (hax : 0 < ax) (hay : 0 < ay) (haz : 0 < az) :
    (anisoFreeEnergy ρ κ (axialMitosis ax ay az).1 (axialMitosis ax ay az).2.1
        (axialMitosis ax ay az).2.2 Qx Qy Qz <
      anisoFreeEnergy ρ κ (isoMitosis ax ay az).1 (isoMitosis ax ay az).2.1
        (isoMitosis ax ay az).2.2 Qx Qy Qz ↔
      (3 / 4 - (1 - (2 : ℝ) ^ (-(2 / 3 : ℝ)))) * (Qz / az) ^ 2 >
        (1 - (2 : ℝ) ^ (-(2 / 3 : ℝ))) * ((Qx / ax) ^ 2 + (Qy / ay) ^ 2)) ∧
    (anisoFreeEnergy ρ κ (axialMitosis ax ay az).1 (axialMitosis ax ay az).2.1
        (axialMitosis ax ay az).2.2 Qx Qy Qz <
      anisoFreeEnergy ρ κ ax ay az Qx Qy Qz ↔
      ρ * (ax * ay * az) < 3 / 4 * κ * (Qz / az) ^ 2) := by
  set t : ℝ := (2 : ℝ) ^ (1 / 3 : ℝ) with ht_def
  set s : ℝ := (2 : ℝ) ^ (-(2 / 3 : ℝ)) with hs_def
  have htpos : 0 < t := Real.rpow_pos_of_pos (by norm_num) _
  have hts : t * t * s = 1 := by
    rw [ht_def, hs_def]
    rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 2)]
    rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 2)]
    norm_num
  have ht2 : t ^ 2 ≠ 0 := pow_ne_zero 2 (ne_of_gt htpos)
  have hs_eq : s = (t ^ 2)⁻¹ := by
    have h : s * t ^ 2 = 1 := by
      rw [mul_comm]
      calc t ^ 2 * s = t * t * s := by ring
        _ = 1 := hts
    exact eq_inv_of_mul_eq_one_left h
  have haxne : ax ≠ 0 := ne_of_gt hax
  have hayne : ay ≠ 0 := ne_of_gt hay
  have hazne : az ≠ 0 := ne_of_gt haz
  have hiso_x : Qx ^ 2 / (ax * t) ^ 2 = Qx ^ 2 / ax ^ 2 * s := by
    rw [hs_eq]
    field_simp [haxne, ne_of_gt htpos, ht2]
  have hiso_y : Qy ^ 2 / (ay * t) ^ 2 = Qy ^ 2 / ay ^ 2 * s := by
    rw [hs_eq]
    field_simp [hayne, ne_of_gt htpos, ht2]
  have hiso_z : Qz ^ 2 / (az * t) ^ 2 = Qz ^ 2 / az ^ 2 * s := by
    rw [hs_eq]
    field_simp [hazne, ne_of_gt htpos, ht2]
  have hvol_iso : ax * t * (ay * t) * (az * t) = 2 * (ax * ay * az) := by
    have h2 : t * t * t = 2 := by
      rw [ht_def]
      rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 2)]
      rw [← Real.rpow_add (by norm_num : (0 : ℝ) < 2)]
      norm_num
    calc ax * t * (ay * t) * (az * t)
        = ax * ay * az * (t * t * t) := by ring
      _ = 2 * (ax * ay * az) := by rw [h2]; ring
  have hFiso : anisoFreeEnergy ρ κ (isoMitosis ax ay az).1 (isoMitosis ax ay az).2.1
      (isoMitosis ax ay az).2.2 Qx Qy Qz =
      ρ * (2 * (ax * ay * az)) +
        κ * (Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2 + Qz ^ 2 / az ^ 2) * s := by
    simp only [anisoFreeEnergy, isoMitosis]
    rw [hvol_iso, hiso_x, hiso_y, hiso_z]
    ring
  have hFaxl : anisoFreeEnergy ρ κ (axialMitosis ax ay az).1 (axialMitosis ax ay az).2.1
      (axialMitosis ax ay az).2.2 Qx Qy Qz =
      ρ * (2 * (ax * ay * az)) +
        κ * (Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2 + Qz ^ 2 / (2 * az) ^ 2) := by
    simp only [anisoFreeEnergy, axialMitosis]
    ring
  have hForig : anisoFreeEnergy ρ κ ax ay az Qx Qy Qz =
      ρ * (ax * ay * az) +
        κ * (Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2 + Qz ^ 2 / az ^ 2) := rfl
  have hz4 : Qz ^ 2 / (2 * az) ^ 2 = Qz ^ 2 / az ^ 2 / 4 := by
    field_simp [hazne]
    ring
  have haxl_cong : κ * (Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2 + Qz ^ 2 / (2 * az) ^ 2)
      = κ * (Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2) + κ * (Qz ^ 2 / az ^ 2) / 4 := by
    rw [hz4]; ring
  have hqx : (Qx / ax) ^ 2 = Qx ^ 2 / ax ^ 2 := by field_simp [haxne]
  have hqy : (Qy / ay) ^ 2 = Qy ^ 2 / ay ^ 2 := by field_simp [hayne]
  have hqz : (Qz / az) ^ 2 = Qz ^ 2 / az ^ 2 := by field_simp [hazne]
  constructor
  · rw [hFaxl, hFiso, haxl_cong]
    have hiff : (ρ * (2 * (ax * ay * az)) +
          (κ * (Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2) + κ * (Qz ^ 2 / az ^ 2) / 4) <
        ρ * (2 * (ax * ay * az)) +
          κ * (Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2 + Qz ^ 2 / az ^ 2) * s) ↔
        κ * ((Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2) * (1 - s) +
          (Qz ^ 2 / az ^ 2) * (1 / 4 - s)) < 0 := by
      have hsub : (ρ * (2 * (ax * ay * az)) +
            (κ * (Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2) + κ * (Qz ^ 2 / az ^ 2) / 4)) -
          (ρ * (2 * (ax * ay * az)) +
            κ * (Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2 + Qz ^ 2 / az ^ 2) * s)
          = κ * ((Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2) * (1 - s) +
              (Qz ^ 2 / az ^ 2) * (1 / 4 - s)) := by ring
      constructor
      · intro h
        rw [← hsub]
        linarith
      · intro h
        rw [← hsub] at h
        linarith
    rw [hiff, hqx, hqy, hqz]
    have hbase : κ * (((Qx ^ 2 / ax ^ 2) + (Qy ^ 2 / ay ^ 2)) * (1 - s) +
        (Qz ^ 2 / az ^ 2) * (1 / 4 - s)) < 0 ↔
        (Qx ^ 2 / ax ^ 2) * (1 - s) + (Qy ^ 2 / ay ^ 2) * (1 - s) +
          (Qz ^ 2 / az ^ 2) * (1 / 4 - s) < 0 := by
      constructor
      · intro h
        by_contra hc
        rw [not_lt] at hc
        have hmul := mul_nonneg (le_of_lt hκ) hc
        linarith
      · intro h
        have hform : ((Qx ^ 2 / ax ^ 2 + Qy ^ 2 / ay ^ 2) * (1 - s) +
            (Qz ^ 2 / az ^ 2) * (1 / 4 - s)) < 0 := by linarith
        exact mul_neg_of_pos_of_neg hκ hform
    rw [hbase]
    constructor <;> intro h <;> linarith
  · rw [hFaxl, hForig, haxl_cong, hqz]
    constructor
    · intro h
      linarith
    · intro h
      linarith

/-- Exact quadrupole shear variance of three directional loads. -/
noncomputable def quadrupoleVariance (qx qy qz : ℝ) : ℝ :=
  (qx - (qx + qy + qz) / 3) ^ 2 + (qy - (qx + qy + qz) / 3) ^ 2 +
    (qz - (qx + qy + qz) / 3) ^ 2

/-- Axial mitosis `q_z ↦ q_z/2` strictly reduces the quadrupole shear variance
iff `5 q_z > 2(q_x + q_y + q_z)`; in particular whenever `q_z ≥ 2 q̄`. -/
theorem axial_mitosis_reduces_quadrupole_variance {qx qy qz : ℝ}
    (hz : 0 < qz) (hbig : qz ≥ 2 * (qx + qy + qz) / 3) :
    quadrupoleVariance qx qy (qz / 2) < quadrupoleVariance qx qy qz := by
  have hdiff : quadrupoleVariance qx qy qz - quadrupoleVariance qx qy (qz / 2)
      = qz * (5 * qz - 2 * (qx + qy + qz)) / 6 := by
    unfold quadrupoleVariance
    ring
  have hpos : 0 < 5 * qz - 2 * (qx + qy + qz) := by linarith
  have hprod : 0 < qz * (5 * qz - 2 * (qx + qy + qz)) / 6 := by positivity
  linarith

/-! ## Finite-patch Buchert backreaction with shear -/

/-- Total volume of a finite weave domain. -/
noncomputable def domainVolume {P : Type*} [Fintype P] (V : P → ℝ) : ℝ :=
  ∑ p, V p

/-- Volume-weighted average `⟨f⟩_V`. -/
noncomputable def volumeAvg {P : Type*} [Fintype P] (V f : P → ℝ) : ℝ :=
  (∑ p, V p * f p) / domainVolume V

/-- Volume-weighted variance `Var_V(f) = ⟨f²⟩_V - ⟨f⟩_V²`. -/
noncomputable def volumeVar {P : Type*} [Fintype P] (V f : P → ℝ) : ℝ :=
  volumeAvg V (fun p => f p ^ 2) - (volumeAvg V f) ^ 2

/-- Local weave acceleration source `q_p = -(4πG/3)ρ_p + (8πG/3)ρ_{cell,p}`. -/
noncomputable def qLocal {P : Type*} (G : ℝ) (ρ ρcell : P → ℝ) (p : P) : ℝ :=
  -(4 * Real.pi * G / 3) * ρ p + (8 * Real.pi * G / 3) * ρcell p

/-- Effective Buchert cosmological constant with shear:
`Λ_tot = 8πG⟨ρ_cell⟩_V + 6 Var_V(H) - 2⟨σ²⟩_V`. -/
noncomputable def buchertLambda {P : Type*} [Fintype P] (G : ℝ) (V H σ ρcell : P → ℝ) : ℝ :=
  8 * Real.pi * G * volumeAvg V ρcell + 6 * volumeVar V H
    - 2 * volumeAvg V (fun p => σ p ^ 2)

/-- Kinematic Buchert backreaction `Q_D = 6 Var_V(H) - 2⟨σ²⟩_V`. -/
noncomputable def buchertKinematic {P : Type*} [Fintype P] (V H σ : P → ℝ) : ℝ :=
  6 * volumeVar V H - 2 * volumeAvg V (fun p => σ p ^ 2)

/-- **Finite-patch Buchert identity with shear**: from the local Rayleigh
equation `V̈_p = (3q_p + 6H_p² - 2σ_p²)V_p`,
`ä_D/a_D = -(4πG/3)⟨ρ⟩_V + Λ_tot/3`. -/
theorem buchert_backreaction_with_shear {P : Type*} [Fintype P]
    (G : ℝ) (V H σ ρ ρcell Vddot : P → ℝ)
    (hV : domainVolume V ≠ 0)
    (hlocal : ∀ p, Vddot p =
      (3 * qLocal G ρ ρcell p + 6 * H p ^ 2 - 2 * σ p ^ 2) * V p) :
    (∑ p, Vddot p) / (3 * domainVolume V) - 2 * (volumeAvg V H) ^ 2 =
      -(4 * Real.pi * G / 3) * volumeAvg V ρ
        + buchertLambda G V H σ ρcell / 3 := by
  set D : ℝ := domainVolume V with hD_def
  set Sρ : ℝ := ∑ p, V p * ρ p with hSρ
  set Sρc : ℝ := ∑ p, V p * ρcell p with hSρc
  set SH : ℝ := ∑ p, V p * H p with hSH
  set SH2 : ℝ := ∑ p, V p * H p ^ 2 with hSH2
  set Sσ2 : ℝ := ∑ p, V p * σ p ^ 2 with hSσ2
  have hDsum : D = ∑ p, V p := by rw [hD_def]; rfl
  have hD : D ≠ 0 := by rw [hD_def]; exact hV
  have hpoint : ∀ p, (3 * qLocal G ρ ρcell p + 6 * H p ^ 2 - 2 * σ p ^ 2) * V p =
      -(4 * Real.pi * G) * (V p * ρ p) + (8 * Real.pi * G) * (V p * ρcell p)
        + 6 * (V p * H p ^ 2) - 2 * (V p * σ p ^ 2) := by
    intro p
    unfold qLocal
    ring
  have hsum' : ∑ p, Vddot p =
      -(4 * Real.pi * G) * Sρ + (8 * Real.pi * G) * Sρc + 6 * SH2 - 2 * Sσ2 := by
    rw [Finset.sum_congr rfl (fun p _ => hlocal p)]
    rw [Finset.sum_congr rfl (fun p _ => hpoint p)]
    simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum]
    rw [← hSρ, ← hSρc, ← hSH2, ← hSσ2]
  rw [hsum']
  simp only [volumeAvg, volumeVar, domainVolume, buchertLambda]
  rw [← hDsum, ← hSρ, ← hSρc, ← hSH, ← hSH2, ← hSσ2]
  field_simp [hD]
  ring

/-- Kinematic backreaction is positive iff `3 Var_V(H) > ⟨σ²⟩_V`. -/
theorem buchert_shear_pos_iff {P : Type*} [Fintype P] (V H σ : P → ℝ) :
    buchertKinematic V H σ > 0 ↔
      3 * volumeVar V H > volumeAvg V (fun p => σ p ^ 2) := by
  unfold buchertKinematic
  constructor <;> intro h <;> linarith


#print axioms cellFreeEnergy_hasDerivAt
#print axioms cellFreeEnergy_unique_min
#print axioms mitosis_threshold_iff
#print axioms mitosisStep_below_crit
#print axioms mitosisStep_fixed_of_le_crit
#print axioms mitosis_lightSpeed_floor
#print axioms mitosis_chemicalPotential_eos_neg_one
#print axioms imperfect_containment_w_eff
#print axioms multipole_exterior_energy_scaling
#print axioms mitosis_both_double_volume
#print axioms axial_vs_isotropic_mitosis_beats_quadrupole
#print axioms axial_mitosis_reduces_quadrupole_variance
#print axioms buchert_backreaction_with_shear
#print axioms buchert_shear_pos_iff

end WavetimeP2
