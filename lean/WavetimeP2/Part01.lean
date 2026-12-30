import Mathlib

/-!
# Wavetime Paper 2 — Part 01
Static vacuum gravity on a conformally flat 3D weave `γ_ij = ψ⁴ δ_ij`:

* Compute the Christoffel symbols and Ricci tensor directly from the metric and
  its first derivatives (Cartesian coordinates, no spherical poles).
* Cancel the `|∇ψ|²` terms in the 3D Ricci scalar to obtain the Lichnerowicz
  identity `R^(3)(ψ⁴δ) = -8 ψ⁻⁵ Δψ`.
* Prove the master static-vacuum identity for harmonic `u`, `ψ = 1+u`,
  `τ = (1-u)/(1+u)`:
  `τ R_ij - ∇_i∇_j τ = 2/(1+u)² (u u_ij - 3 u_i u_j + |∇u|² δ_ij)`.
* Specialize to the Schwarzschild monopole (all 9 residual components vanish),
  and record the multipole / mitosis conformally-flat no-go theorems.
-/

namespace WavetimeP2

open scoped BigOperators
open Filter Topology

/-- `1/z² → 0` as `z → +∞`. -/
theorem tendsto_one_div_sq_atTop :
    Tendsto (fun z : ℝ => (1 : ℝ) / z ^ 2) atTop (𝓝 0) := by
  have h : Tendsto (fun z : ℝ => (z ^ 2)⁻¹) atTop (𝓝 0) :=
    (tendsto_inv_atTop_zero (𝕜 := ℝ)).comp
      (tendsto_pow_atTop (by norm_num : (2 : ℕ) ≠ 0))
  simpa [one_div] using h

/-! ## Euclidean index calculus on `Fin 3` -/

/-- Kronecker delta on `Fin 3`. -/
def delta3 (i j : Fin 3) : ℝ := if i = j then 1 else 0

/-- The conformally flat spatial metric `γ_ij = ψ⁴ δ_ij`. -/
def conformalMetric3D (ψ : ℝ) (i j : Fin 3) : ℝ :=
  ψ ^ 4 * delta3 i j

/-- Its inverse metric `γ^{ij} = ψ⁻⁴ δ_ij`. -/
noncomputable def conformalMetricInv3D (ψ : ℝ) (i j : Fin 3) : ℝ :=
  (ψ ^ 4)⁻¹ * delta3 i j

/-- The conformal Christoffel symbols computed directly from the metric
`Γ^k_ij = ½ γ^{kl}(∂_i γ_{jl} + ∂_j γ_{il} - ∂_l γ_{ij})`,
using `∂_i γ_{jl} = 4 ψ³ ∂_iψ δ_{jl}`. -/
noncomputable def conformalChristoffel3D_fromMetric (ψ : ℝ) (dψ : Fin 3 → ℝ)
    (k i j : Fin 3) : ℝ :=
  (1 / 2 : ℝ) * ∑ l : Fin 3,
    conformalMetricInv3D ψ k l *
      (4 * ψ ^ 3 * dψ i * delta3 j l
        + 4 * ψ ^ 3 * dψ j * delta3 i l
        - 4 * ψ ^ 3 * dψ l * delta3 i j)

/-- Closed-form conformal Christoffel symbols
`Γ^k_ij = (2/ψ)(δ^k_i ψ_j + δ^k_j ψ_i - δ_ij ψ_k)`. -/
noncomputable def conformalChristoffel3D (ψ : ℝ) (dψ : Fin 3 → ℝ)
    (k i j : Fin 3) : ℝ :=
  (2 / ψ) * (delta3 k i * dψ j + delta3 k j * dψ i - delta3 i j * dψ k)

/-- The metric-derivative formula equals the closed form whenever `ψ ≠ 0`. -/
theorem conformalChristoffel3D_eq_formula {ψ : ℝ} (hψ : ψ ≠ 0)
    (dψ : Fin 3 → ℝ) (k i j : Fin 3) :
    conformalChristoffel3D_fromMetric ψ dψ k i j =
      conformalChristoffel3D ψ dψ k i j := by
  unfold conformalChristoffel3D_fromMetric conformalChristoffel3D
    conformalMetricInv3D
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [delta3, Fin.sum_univ_three] <;>
    field_simp [hψ] <;> ring

/-- The Ricci tensor computed from the connection and its derivative
(chain rule applied to `Γ^k_ij = (2/ψ) A^k_ij`):
`R_ij = ∂_k Γ^k_ij - ∂_j Γ^k_ik + Γ^k_kl Γ^l_ij - Γ^k_jl Γ^l_ik`. -/
noncomputable def conformalRicci3D (ψ : ℝ) (dψ : Fin 3 → ℝ)
    (ddψ : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  (∑ k : Fin 3,
      ((-(2 / ψ ^ 2)) * dψ k *
        (delta3 k i * dψ j + delta3 k j * dψ i - delta3 i j * dψ k)
      + (2 / ψ) * (delta3 k i * ddψ k j + delta3 k j * ddψ k i
          - delta3 i j * ddψ k k)))
  - (∑ k : Fin 3,
      ((-(2 / ψ ^ 2)) * dψ j *
        (delta3 k i * dψ k + delta3 k k * dψ i - delta3 i k * dψ k)
      + (2 / ψ) * (delta3 k i * ddψ k j + delta3 k k * ddψ i j
          - delta3 i k * ddψ k j)))
  + (∑ k : Fin 3, ∑ l : Fin 3,
      ((2 / ψ) * (delta3 k k * dψ l + delta3 k l * dψ k - delta3 k l * dψ k)) *
      ((2 / ψ) * (delta3 l i * dψ j + delta3 l j * dψ i - delta3 i j * dψ l)))
  - (∑ k : Fin 3, ∑ l : Fin 3,
      ((2 / ψ) * (delta3 k j * dψ l + delta3 k l * dψ j - delta3 j l * dψ k)) *
      ((2 / ψ) * (delta3 l i * dψ k + delta3 l k * dψ i - delta3 i k * dψ l)))

/-- Closed-form Ricci tensor of `ψ⁴ δ_ij` for symmetric Hessian and `ψ ≠ 0`. -/
theorem conformalRicci3D_eq {ψ : ℝ} (hψ : ψ ≠ 0) {dψ : Fin 3 → ℝ}
    {ddψ : Fin 3 → Fin 3 → ℝ} (hH : ∀ i j, ddψ i j = ddψ j i) (i j : Fin 3) :
    conformalRicci3D ψ dψ ddψ i j =
      -(2 / ψ) * ddψ i j + (6 / ψ ^ 2) * dψ i * dψ j
        - (2 / ψ * (∑ k : Fin 3, ddψ k k)
            + 2 / ψ ^ 2 * (∑ k : Fin 3, dψ k ^ 2)) * delta3 i j := by
  have h01 := hH 0 1
  have h02 := hH 0 2
  have h12 := hH 1 2
  unfold conformalRicci3D
  fin_cases i <;> fin_cases j <;>
    simp [delta3, Fin.sum_univ_three, h01, h02, h12] <;>
    field_simp [hψ] <;> ring

/-- Ricci scalar `R^(3) = γ^{ij} R_ij`. -/
noncomputable def conformalRicciScalar3D (ψ : ℝ) (dψ : Fin 3 → ℝ)
    (ddψ : Fin 3 → Fin 3 → ℝ) : ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3,
    conformalMetricInv3D ψ i j * conformalRicci3D ψ dψ ddψ i j

/-- Exact 3D Lichnerowicz cancellation:
`R^(3)(ψ⁴ δ) = -8 ψ⁻⁵ Δψ`. -/
theorem conformal3D_ricciScalar_eq {ψ : ℝ} (hψ : ψ ≠ 0) {dψ : Fin 3 → ℝ}
    {ddψ : Fin 3 → Fin 3 → ℝ} (hH : ∀ i j, ddψ i j = ddψ j i) :
    conformalRicciScalar3D ψ dψ ddψ =
      -8 * ψ ^ (-5 : ℤ) * (∑ k : Fin 3, ddψ k k) := by
  unfold conformalRicciScalar3D
  simp only [conformalRicci3D_eq hψ hH]
  simp [conformalMetricInv3D, delta3, Fin.sum_univ_three]
  field_simp [hψ]
  ring

/-- Covariant Hessian of a scalar `τ` in the conformal metric:
`∇_i ∇_j τ = τ_ij - ∑_k Γ^k_ij τ_k`. -/
noncomputable def conformalCovHessian3D (ψ : ℝ) (dψ : Fin 3 → ℝ)
    (dτ : Fin 3 → ℝ) (ddτ : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  ddτ i j - ∑ k : Fin 3, conformalChristoffel3D ψ dψ k i j * dτ k

/-- Curved coordinate Laplacian `Δ_γ τ = γ^{ij} ∇_i ∇_j τ`. -/
noncomputable def curvedLaplacian3D (ψ : ℝ) (dψ : Fin 3 → ℝ)
    (dτ : Fin 3 → ℝ) (ddτ : Fin 3 → Fin 3 → ℝ) : ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3,
    conformalMetricInv3D ψ i j *
      conformalCovHessian3D ψ dψ dτ ddτ i j

/-- Expanded curved Laplacian of a scalar on the conformally flat weave. -/
theorem curvedLaplacian3D_eq {ψ : ℝ} (hψ : ψ ≠ 0) (dψ dτ : Fin 3 → ℝ)
    {ddτ : Fin 3 → Fin 3 → ℝ} (hHτ : ∀ i j, ddτ i j = ddτ j i) :
    curvedLaplacian3D ψ dψ dτ ddτ =
      ψ ^ (-4 : ℤ) * (∑ i : Fin 3, ddτ i i)
        + 2 * ψ ^ (-5 : ℤ) * (∑ i : Fin 3, dτ i * dψ i) := by
  unfold curvedLaplacian3D conformalCovHessian3D conformalMetricInv3D
    conformalChristoffel3D
  simp [delta3, Fin.sum_univ_three]
  field_simp [hψ]
  ring

/-- Curved tick Laplacian identity:
`Δ_γ τ = ψ⁻⁵ (Δ(ψ τ) - τ Δψ)` for symmetric `ddτ`. -/
theorem conformal3D_laplacian_tick_eq {ψ τ : ℝ} (hψ : ψ ≠ 0)
    (dψ dτ : Fin 3 → ℝ) {ddψ ddτ : Fin 3 → Fin 3 → ℝ}
    (hHτ : ∀ i j, ddτ i j = ddτ j i) :
    curvedLaplacian3D ψ dψ dτ ddτ =
      ψ ^ (-5 : ℤ) *
        ((∑ i : Fin 3, (ψ * ddτ i i + 2 * dτ i * dψ i + τ * ddψ i i))
          - τ * (∑ i : Fin 3, ddψ i i)) := by
  rw [curvedLaplacian3D_eq hψ dψ dτ hHτ]
  simp only [Fin.sum_univ_three]
  field_simp [hψ]
  ring

/-! ## The master static-vacuum identity -/

/-- Tick field `τ = (1 - u)/(1 + u)` built from a harmonic potential `u`. -/
noncomputable def tickFromU (u : ℝ) : ℝ := (1 - u) / (1 + u)

/-- Analytic gradient of `τ(u)`. -/
noncomputable def dTickFromU (u : ℝ) (du : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  -2 / (1 + u) ^ 2 * du i

/-- Analytic Hessian of `τ(u)`. -/
noncomputable def ddTickFromU (u : ℝ) (du : Fin 3 → ℝ) (ddu : Fin 3 → Fin 3 → ℝ)
    (i j : Fin 3) : ℝ :=
  -2 / (1 + u) ^ 2 * ddu i j + 4 / (1 + u) ^ 3 * du i * du j

/-- The static vacuum tensor residual `τ R_ij - ∇_i∇_j τ` in terms of the jet
`(u, ∇u, ∇²u)` of the harmonic potential. -/
noncomputable def staticVacuumResidual (u : ℝ) (du : Fin 3 → ℝ)
    (ddu : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  tickFromU u * conformalRicci3D (1 + u) du ddu i j -
    conformalCovHessian3D (1 + u) du (dTickFromU u du)
      (ddTickFromU u du ddu) i j

/-- **Master static-vacuum identity**: for any harmonic `u` (`Δu = 0`),
`τ = (1-u)/(1+u)` and `ψ = 1+u`,
`τ R_ij - ∇_i∇_j τ = 2/(1+u)² (u u_ij - 3 u_i u_j + |∇u|² δ_ij)`. -/
theorem static_vacuum_residual_master_identity
    (u : ℝ) (du : Fin 3 → ℝ) (ddu : Fin 3 → Fin 3 → ℝ)
    (hψ : 1 + u ≠ 0) (hH : ∀ i j, ddu i j = ddu j i)
    (hLap : ∑ k : Fin 3, ddu k k = 0) (i j : Fin 3) :
    staticVacuumResidual u du ddu i j =
      2 / (1 + u) ^ 2 *
        (u * ddu i j - 3 * du i * du j
          + (∑ k : Fin 3, du k ^ 2) * delta3 i j) := by
  unfold staticVacuumResidual tickFromU conformalCovHessian3D
    dTickFromU ddTickFromU conformalChristoffel3D
  rw [conformalRicci3D_eq hψ hH, hLap]
  fin_cases i <;> fin_cases j <;>
    simp [delta3, Fin.sum_univ_three] <;>
    field_simp [hψ] <;> ring

/-! ## Schwarzschild monopole (ℓ = 0) -/

/-- Value of the Cartesian monopole potential `u = M/(2 r)`. -/
noncomputable def schwU (M r : ℝ) : ℝ := M / (2 * r)

/-- Gradient of the monopole potential. -/
noncomputable def schwDU (M r : ℝ) (x : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  -(M / 2) * x i / r ^ 3

/-- Hessian of the monopole potential. -/
noncomputable def schwDDU (M r : ℝ) (x : Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  (M / 2) * (3 * x i * x j - r ^ 2 * delta3 i j) / r ^ 5

/-- The monopole Hessian is symmetric. -/
theorem schwDDU_symm (M r : ℝ) (x : Fin 3 → ℝ) :
    ∀ i j, schwDDU M r x i j = schwDDU M r x j i := by
  intro i j
  unfold schwDDU
  fin_cases i <;> fin_cases j <;> simp [delta3] <;> ring

/-- The monopole potential is harmonic away from the origin. -/
theorem schw_laplace_zero (M r : ℝ) (x : Fin 3 → ℝ) (hr : r ≠ 0)
    (hx : ∑ k : Fin 3, x k ^ 2 = r ^ 2) :
    ∑ k : Fin 3, schwDDU M r x k k = 0 := by
  have hcalc : ∑ k : Fin 3, schwDDU M r x k k =
      (M / 2) / r ^ 5 * (3 * (∑ k : Fin 3, x k ^ 2) - 3 * r ^ 2) := by
    unfold schwDDU
    simp [delta3, Fin.sum_univ_three]
    ring
  rw [hcalc, hx]
  field_simp [hr]
  ring

/-- **Schwarzschild from two linear harmonic fields**: for the monopole
`u = M/(2r)`, all nine components of the static vacuum residual vanish;
equivalently `τ R_ij = ∇_i∇_j τ` identically. -/
theorem schwarzschild_from_two_harmonic_fields (M r : ℝ) (x : Fin 3 → ℝ)
    (hr : r ≠ 0) (hx : ∑ k : Fin 3, x k ^ 2 = r ^ 2)
    (hψ : 1 + M / (2 * r) ≠ 0) :
    ∀ i j, staticVacuumResidual (schwU M r) (schwDU M r x) (schwDDU M r x) i j = 0 := by
  intro i j
  have hLap : ∑ k : Fin 3, schwDDU M r x k k = 0 :=
    schw_laplace_zero M r x hr hx
  rw [static_vacuum_residual_master_identity (schwU M r) (schwDU M r x)
    (schwDDU M r x) hψ (schwDDU_symm M r x) hLap i j]
  have hgradSq : (∑ k : Fin 3, schwDU M r x k ^ 2) =
      (M / 2) ^ 2 * (∑ k : Fin 3, x k ^ 2) / r ^ 6 := by
    unfold schwDU
    simp [Fin.sum_univ_three]
    ring
  have hquad : schwU M r * schwDDU M r x i j
      - 3 * schwDU M r x i * schwDU M r x j
      + (∑ k : Fin 3, schwDU M r x k ^ 2) * delta3 i j = 0 := by
    rw [hgradSq, hx]
    unfold schwU schwDU schwDDU
    fin_cases i <;> fin_cases j <;> simp [delta3] <;> field_simp [hr] <;> ring
  rw [hquad, mul_zero]

/-- The Schwarzschild tick `τ = (1-u)/(1+u)` equals Paper 1's mass-cost form
`(1 + 2u/(1-u))⁻¹`. -/
theorem tickFromU_eq_massCost_form (u : ℝ) (h1 : 1 + u ≠ 0) (h2 : 1 - u ≠ 0) :
    tickFromU u = (1 + 2 * u / (1 - u))⁻¹ := by
  unfold tickFromU
  have h : 1 + 2 * u / (1 - u) = (1 + u) / (1 - u) := by
    field_simp [h2]
    ring
  rw [h]
  field_simp [h1, h2]

/-! ## Mitosis, multipoles, and the conformally-flat no-go -/

/-- Axial two-monopole potential of symmetric mitosis
`u(0,0,z) = (M/2)(1/(z-d/2) + 1/(z+d/2))` for `z > d/2`. -/
noncomputable def mitAxisU (M d z : ℝ) : ℝ :=
  (M / 2) * (1 / (z - d / 2) + 1 / (z + d / 2))

/-- Exact far-field remainder along the axis: the dipole term vanishes. -/
theorem mitosis_axis_remainder (M d z : ℝ) (hz : z > |d| / 2) :
    mitAxisU M d z - M / z = M * d ^ 2 / (4 * z * (z ^ 2 - d ^ 2 / 4)) := by
  have h1 : z - d / 2 ≠ 0 := by
    have : d / 2 ≤ |d| / 2 := by
      have := le_abs_self d
      linarith
    linarith [abs_nonneg d]
  have h2 : z + d / 2 ≠ 0 := by
    have : -d / 2 ≤ |d| / 2 := by
      have := neg_le_abs d
      linarith
    linarith [abs_nonneg d]
  have h3 : z ≠ 0 := by
    have : 0 ≤ |d| / 2 := by positivity
    linarith
  have h4 : z ^ 2 - d ^ 2 / 4 ≠ 0 := by
    nlinarith [sq_nonneg z, sq_nonneg d, abs_nonneg d, sq_abs d]
  have h5 : 2 * z - d ≠ 0 := by
    rw [show 2 * z - d = 2 * (z - d / 2) by ring]
    exact mul_ne_zero (by norm_num) h1
  have h6 : 2 * z + d ≠ 0 := by
    rw [show 2 * z + d = 2 * (z + d / 2) by ring]
    exact mul_ne_zero (by norm_num) h2
  have h7 : 4 * z ^ 2 - d ^ 2 ≠ 0 := by
    rw [show 4 * z ^ 2 - d ^ 2 = 4 * (z ^ 2 - d ^ 2 / 4) by ring]
    exact mul_ne_zero (by norm_num) h4
  have h10 : z ^ 2 * 4 - d ^ 2 ≠ 0 := by
    rw [show z ^ 2 * 4 - d ^ 2 = 4 * (z ^ 2 - d ^ 2 / 4) by ring]
    exact mul_ne_zero (by norm_num) h4
  unfold mitAxisU
  field_simp [h1, h2, h3, h4, h5, h6, h7, h10]
  ring

/-- The dipole coefficient along the axis vanishes: `z²(u - M/z) → 0`. -/
theorem mitosis_twoMonopole_dipole_vanishes (M d : ℝ) :
    Tendsto (fun z : ℝ => z ^ 2 * (mitAxisU M d z - M / z)) atTop (𝓝 0) := by
  have hev : ∀ᶠ z : ℝ in atTop, z > |d| / 2 := eventually_gt_atTop _
  have hz2 : Tendsto (fun z : ℝ => (1 : ℝ) / z ^ 2) atTop (𝓝 0) :=
    tendsto_one_div_sq_atTop
  have hden : Tendsto (fun z : ℝ => 1 - d ^ 2 / (4 * z ^ 2)) atTop (𝓝 1) := by
    have h1 := hz2.const_mul (d ^ 2 / 4)
    have h2 := (tendsto_const_nhds (x := (1 : ℝ))).sub h1
    have heq : (fun z : ℝ => 1 - d ^ 2 / (4 * z ^ 2))
        = fun z : ℝ => 1 - d ^ 2 / 4 * ((1 : ℝ) / z ^ 2) := by
      funext z; ring
    rw [heq]
    simpa using h2
  have hinv : Tendsto (fun z : ℝ => (1 - d ^ 2 / (4 * z ^ 2))⁻¹) atTop (𝓝 1) := by
    have := hden.inv₀ (by norm_num : (1 : ℝ) ≠ 0)
    simpa using this
  have h1z : Tendsto (fun z : ℝ => (1 : ℝ) / z) atTop (𝓝 0) := by
    simpa [one_div] using (tendsto_inv_atTop_zero (𝕜 := ℝ))
  have hlim : Tendsto
      (fun z : ℝ => (M * d ^ 2 / 4) * ((1 / z) *
        ((1 - d ^ 2 / (4 * z ^ 2))⁻¹))) atTop (𝓝 0) := by
    have h := (h1z.mul hinv).const_mul (M * d ^ 2 / 4)
    simpa [mul_assoc] using h
  refine hlim.congr' ?_
  filter_upwards [hev] with z hz
  rw [mitosis_axis_remainder M d z hz]
  have hz0 : z ≠ 0 := by
    have : 0 ≤ |d| / 2 := by positivity
    linarith
  have h4 : z ^ 2 - d ^ 2 / 4 ≠ 0 := by
    nlinarith [sq_nonneg z, sq_nonneg d, abs_nonneg d, sq_abs d]
  field_simp [hz0, h4]
  try ring

/-- The quadrupole coefficient along the axis:
`z³(u - M/z) → M d²/4`. -/
theorem mitosis_twoMonopole_quadrupole_nonzero (M d : ℝ) :
    Tendsto (fun z : ℝ => z ^ 3 * (mitAxisU M d z - M / z)) atTop
      (𝓝 (M * d ^ 2 / 4)) := by
  have hev : ∀ᶠ z : ℝ in atTop, z > |d| / 2 := eventually_gt_atTop _
  have hz2 : Tendsto (fun z : ℝ => (1 : ℝ) / z ^ 2) atTop (𝓝 0) :=
    tendsto_one_div_sq_atTop
  have hden : Tendsto (fun z : ℝ => 1 - d ^ 2 / (4 * z ^ 2)) atTop (𝓝 1) := by
    have h1 := hz2.const_mul (d ^ 2 / 4)
    have h2 := (tendsto_const_nhds (x := (1 : ℝ))).sub h1
    have heq : (fun z : ℝ => 1 - d ^ 2 / (4 * z ^ 2))
        = fun z : ℝ => 1 - d ^ 2 / 4 * ((1 : ℝ) / z ^ 2) := by
      funext z; ring
    rw [heq]
    simpa using h2
  have hinv : Tendsto (fun z : ℝ => (1 - d ^ 2 / (4 * z ^ 2))⁻¹) atTop (𝓝 1) := by
    have := hden.inv₀ (by norm_num : (1 : ℝ) ≠ 0)
    simpa using this
  have hlim : Tendsto
      (fun z : ℝ => (M * d ^ 2 / 4) * ((1 - d ^ 2 / (4 * z ^ 2))⁻¹))
      atTop (𝓝 (M * d ^ 2 / 4)) := by
    simpa using hinv.const_mul (M * d ^ 2 / 4)
  refine hlim.congr' ?_
  filter_upwards [hev] with z hz
  rw [mitosis_axis_remainder M d z hz]
  have hz0 : z ≠ 0 := by
    have : 0 ≤ |d| / 2 := by positivity
    linarith
  have h4 : z ^ 2 - d ^ 2 / 4 ≠ 0 := by
    nlinarith [sq_nonneg z, sq_nonneg d, abs_nonneg d, sq_abs d]
  field_simp [hz0, h4]
  try ring

/-- Combined axis far-field statement: conserved monopole `M`, vanishing dipole
`z²(u - M/z) → 0`, and leading quadrupole `z³(u - M/z) → M d²/4`. -/
theorem mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero (M d : ℝ) :
    Tendsto (fun z : ℝ => z ^ 2 * (mitAxisU M d z - M / z)) atTop (𝓝 0) ∧
      Tendsto (fun z : ℝ => z ^ 3 * (mitAxisU M d z - M / z)) atTop
        (𝓝 (M * d ^ 2 / 4)) := by
  exact ⟨mitosis_twoMonopole_dipole_vanishes M d,
    mitosis_twoMonopole_quadrupole_nonzero M d⟩

/-- Equatorial two-monopole potential `u(ρ,0,0) = M/√(ρ² + d²/4)`. -/
noncomputable def mitEquatorU (M d rho : ℝ) : ℝ :=
  M / Real.sqrt (rho ^ 2 + d ^ 2 / 4)

/-- Leading equatorial quadrupole correction `ρ³(u - M/ρ) → -M d²/8`. -/
theorem mitosis_equator_quadrupole (M d : ℝ) (hd : d ≠ 0) :
    Tendsto (fun rho : ℝ => rho ^ 3 * (mitEquatorU M d rho - M / rho)) atTop
      (𝓝 (-(M * d ^ 2) / 8)) := by
  have hd2 : 0 < d ^ 2 / 4 := by
    have : 0 < d ^ 2 := sq_pos_of_ne_zero hd
    positivity
  have hz2 : Tendsto (fun rho : ℝ => (1 : ℝ) / rho ^ 2) atTop (𝓝 0) :=
    tendsto_one_div_sq_atTop
  have ht : Tendsto (fun rho : ℝ => Real.sqrt (rho ^ 2 + d ^ 2 / 4) / rho) atTop (𝓝 1) := by
    have hsq : Tendsto (fun rho : ℝ => 1 + (d ^ 2 / 4) * ((1 : ℝ) / rho ^ 2))
        atTop (𝓝 1) := by
      have h := hz2.const_mul (d ^ 2 / 4)
      simpa using (tendsto_const_nhds (x := (1 : ℝ))).add h
    have hsqrt := (Real.continuous_sqrt.tendsto (1 : ℝ)).comp hsq
    have hsqrt1 : Tendsto (fun rho : ℝ => Real.sqrt (1 + (d ^ 2 / 4) * ((1 : ℝ) / rho ^ 2)))
        atTop (𝓝 1) := by
      simpa [Function.comp_def, Real.sqrt_one] using hsqrt
    refine hsqrt1.congr' ?_
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with rho hr
    have hrpos : 0 < rho := hr
    have hsq_eq : rho ^ 2 + d ^ 2 / 4 = rho ^ 2 * (1 + (d ^ 2 / 4) * ((1 : ℝ) / rho ^ 2)) := by
      field_simp [ne_of_gt hrpos]
      try ring
    rw [hsq_eq, Real.sqrt_mul (sq_nonneg rho), Real.sqrt_sq (le_of_lt hrpos)]
    field_simp [ne_of_gt hrpos]
  have hprod : Tendsto
      (fun rho : ℝ => (Real.sqrt (rho ^ 2 + d ^ 2 / 4) / rho) *
        (1 + Real.sqrt (rho ^ 2 + d ^ 2 / 4) / rho)) atTop (𝓝 2) := by
    have h := ht.mul ((tendsto_const_nhds (x := (1 : ℝ))).add ht)
    have h2 : (1 : ℝ) * (1 + 1) = 2 := by norm_num
    simpa [h2] using h
  have hinv := hprod.inv₀ (by norm_num : (2 : ℝ) ≠ 0)
  have hlim : Tendsto
      (fun rho : ℝ => (-(M * d ^ 2 / 4)) *
        ((Real.sqrt (rho ^ 2 + d ^ 2 / 4) / rho) *
          (1 + Real.sqrt (rho ^ 2 + d ^ 2 / 4) / rho))⁻¹) atTop
      (𝓝 (-(M * d ^ 2 / 4) * (1 / 2))) := by
    simpa [one_div] using hinv.const_mul (-(M * d ^ 2 / 4))
  have hval : (-(M * d ^ 2 / 4)) * (1 / 2) = -(M * d ^ 2) / 8 := by ring
  rw [hval] at hlim
  refine hlim.congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with rho hr
  have hrpos : 0 < rho := hr
  have hs : 0 < rho ^ 2 + d ^ 2 / 4 := by positivity
  have hsqpos : 0 < Real.sqrt (rho ^ 2 + d ^ 2 / 4) := Real.sqrt_pos.mpr hs
  unfold mitEquatorU
  field_simp [ne_of_gt hrpos, ne_of_gt hsqpos]
  have hfac : (rho + Real.sqrt ((4 * rho ^ 2 + d ^ 2) / 4)) *
      (rho - Real.sqrt ((4 * rho ^ 2 + d ^ 2) / 4)) = -(d ^ 2 / 4) := by
    have hs2 : Real.sqrt ((4 * rho ^ 2 + d ^ 2) / 4) ^ 2 =
        (4 * rho ^ 2 + d ^ 2) / 4 := by
      apply Real.sq_sqrt
      positivity
    rw [show (rho + Real.sqrt ((4 * rho ^ 2 + d ^ 2) / 4)) *
        (rho - Real.sqrt ((4 * rho ^ 2 + d ^ 2) / 4))
        = rho ^ 2 - Real.sqrt ((4 * rho ^ 2 + d ^ 2) / 4) ^ 2 by ring, hs2]
    ring
  calc
    -(M * d ^ 2) = M * 4 * (-(d ^ 2 / 4)) := by ring
    _ = M * 4 * ((rho + Real.sqrt ((4 * rho ^ 2 + d ^ 2) / 4)) *
        (rho - Real.sqrt ((4 * rho ^ 2 + d ^ 2) / 4))) := by rw [hfac]
    _ = M * 4 * (rho + Real.sqrt ((4 * rho ^ 2 + d ^ 2) / 4)) *
        (rho - Real.sqrt ((4 * rho ^ 2 + d ^ 2) / 4)) := by ring

/-! ## Conformally flat no-go theorems -/

/-- Dipole jet at `(1,0,0)` for `u = p z / r³` with `r = |x|`:
`u = 0`, `∇u = (0,0,p)`, `∂₀∂₂u = ∂₂∂₀u = -3p`, and all other
second derivatives vanish. -/
noncomputable def dipoleU (p : ℝ) : ℝ := 0
noncomputable def dipoleDU (p : ℝ) : Fin 3 → ℝ := ![0, 0, p]
noncomputable def dipoleDDU (p : ℝ) : Fin 3 → Fin 3 → ℝ :=
  fun i j => if (i = 0 ∧ j = 2) ∨ (i = 2 ∧ j = 0) then -3 * p else 0

/-- The dipole jet satisfies `Δu = 0` and Hessian symmetry. -/
theorem dipole_laplace (p : ℝ) :
    ∑ k : Fin 3, dipoleDDU p k k = 0 := by
  simp [dipoleDDU, Fin.sum_univ_three]

/-- **Dipole no-go**: a harmonic dipole has `R^(3) = 0` and `Δ_γ τ = 0`,
yet the static vacuum residual at `(1,0,0)` is
`τ R_zz - ∇_z∇_z τ = -4 p² ≠ 0` for `p ≠ 0`. -/
theorem conformallyFlat_dipole_noGo {p : ℝ} (hp : p ≠ 0) :
    staticVacuumResidual (dipoleU p) (dipoleDU p) (dipoleDDU p) 2 2 = -4 * p ^ 2 ∧
    staticVacuumResidual (dipoleU p) (dipoleDU p) (dipoleDDU p) 2 2 ≠ 0 := by
  have hsym : ∀ i j, dipoleDDU p i j = dipoleDDU p j i := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [dipoleDDU]
  have hid := static_vacuum_residual_master_identity (dipoleU p) (dipoleDU p)
    (dipoleDDU p) (by simp [dipoleU]) hsym (dipole_laplace p) 2 2
  have hval : staticVacuumResidual (dipoleU p) (dipoleDU p) (dipoleDDU p) 2 2
      = -4 * p ^ 2 := by
    rw [hid]
    simp [dipoleU, dipoleDU, dipoleDDU, delta3, Fin.sum_univ_three]
    ring
  refine ⟨hval, ?_⟩
  rw [hval]
  have hsq : 0 < p ^ 2 := sq_pos_of_ne_zero hp
  linarith

/-- Midpoint value `u(0,0,0) = 2M/d` of symmetric two-monopole mitosis. -/
noncomputable def mitosisMidU (M d : ℝ) : ℝ := 2 * M / d

/-- Midpoint gradient of symmetric mitosis vanishes by reflection symmetry. -/
noncomputable def mitosisMidDU : Fin 3 → ℝ := fun _ => 0

/-- Midpoint Hessian of symmetric two-monopole mitosis:
`diag(-8M/d³, -8M/d³, 16M/d³)`. -/
noncomputable def mitosisMidDDU (M d : ℝ) (i j : Fin 3) : ℝ :=
  if i = j then
    if i = 2 then 16 * M / d ^ 3 else -8 * M / d ^ 3
  else 0

/-- The midpoint mitosis Hessian is symmetric and harmonic. -/
theorem mitosisMid_symm (M d : ℝ) :
    ∀ i j, mitosisMidDDU M d i j = mitosisMidDDU M d j i := by
  intro i j
  unfold mitosisMidDDU
  by_cases hij : i = j
  · subst hij; simp
  · have hji : j ≠ i := fun h => hij h.symm
    simp [hij, hji]

theorem mitosisMid_laplace (M d : ℝ) :
    ∑ k : Fin 3, mitosisMidDDU M d k k = 0 := by
  unfold mitosisMidDDU
  simp [Fin.sum_univ_three]
  ring

/-- **Mitosis no-go**: symmetric two-monopole mitosis is harmonic
(`R^(3) = 0`, `Δ_γ τ = 0`), yet at the midpoint its static vacuum residual is
nonzero for `M > 0, d > 0`. -/
theorem conformallyFlat_mitosis_noGo {M d : ℝ} (hM : M > 0) (hd : d > 0) :
    staticVacuumResidual (mitosisMidU M d) mitosisMidDU (mitosisMidDDU M d) 2 2 ≠ 0 ∧
    staticVacuumResidual (mitosisMidU M d) mitosisMidDU (mitosisMidDDU M d) 0 0 ≠ 0 := by
  have hψ : 1 + mitosisMidU M d ≠ 0 := by
    unfold mitosisMidU
    have hpos : 0 < M / d := div_pos hM hd
    have h2 : 0 < 2 * M / d := by positivity
    linarith
  have hres : ∀ i j,
      staticVacuumResidual (mitosisMidU M d) mitosisMidDU (mitosisMidDDU M d) i j
        = 2 / (1 + mitosisMidU M d) ^ 2 *
            (mitosisMidU M d * mitosisMidDDU M d i j) := by
    intro i j
    rw [static_vacuum_residual_master_identity (mitosisMidU M d) mitosisMidDU
      (mitosisMidDDU M d) hψ (mitosisMid_symm M d) (mitosisMid_laplace M d) i j]
    simp [mitosisMidDU, delta3]
  have hd3 : d ^ 3 ≠ 0 := pow_ne_zero 3 (ne_of_gt hd)
  have h1u : 1 + 2 * M / d ≠ 0 := hψ
  have h2 : staticVacuumResidual (mitosisMidU M d) mitosisMidDU (mitosisMidDDU M d) 2 2
      = 2 / (1 + 2 * M / d) ^ 2 * (2 * M / d * (16 * M / d ^ 3)) := by
    simpa [mitosisMidU, mitosisMidDDU] using hres 2 2
  have h0 : staticVacuumResidual (mitosisMidU M d) mitosisMidDU (mitosisMidDDU M d) 0 0
      = 2 / (1 + 2 * M / d) ^ 2 * (2 * M / d * (-8 * M / d ^ 3)) := by
    simpa [mitosisMidU, mitosisMidDDU] using hres 0 0
  constructor
  · rw [h2]
    exact mul_ne_zero (div_ne_zero (by norm_num) (pow_ne_zero 2 h1u))
      (mul_ne_zero (div_ne_zero (by positivity) (ne_of_gt hd))
        (div_ne_zero (by positivity) hd3))
  · rw [h0]
    exact mul_ne_zero (div_ne_zero (by norm_num) (pow_ne_zero 2 h1u))
      (mul_ne_zero (div_ne_zero (by positivity) (ne_of_gt hd))
        (div_ne_zero (by linarith [mul_pos hM hM]) hd3))


#print axioms tendsto_one_div_sq_atTop
#print axioms conformalChristoffel3D_eq_formula
#print axioms conformalRicci3D_eq
#print axioms conformal3D_ricciScalar_eq
#print axioms curvedLaplacian3D_eq
#print axioms conformal3D_laplacian_tick_eq
#print axioms static_vacuum_residual_master_identity
#print axioms schwDDU_symm
#print axioms schw_laplace_zero
#print axioms schwarzschild_from_two_harmonic_fields
#print axioms tickFromU_eq_massCost_form
#print axioms mitosis_axis_remainder
#print axioms mitosis_twoMonopole_dipole_vanishes
#print axioms mitosis_twoMonopole_quadrupole_nonzero
#print axioms mitosis_twoMonopole_dipole_vanishes_quadrupole_nonzero
#print axioms mitosis_equator_quadrupole
#print axioms dipole_laplace
#print axioms conformallyFlat_dipole_noGo
#print axioms mitosisMid_symm
#print axioms mitosisMid_laplace
#print axioms conformallyFlat_mitosis_noGo

end WavetimeP2
