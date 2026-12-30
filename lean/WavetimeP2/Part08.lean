import Mathlib
import WavetimeP2.Part07
import WavetimeP2.Part02

namespace WavetimeP2
open Filter Topology
open scoped BigOperators

/-! ## E₅ screw closure and AB-mesh crystallography -/

/-- Basal hexagonal quadratic form `q² + qr + r²`. -/
def hexNorm2 (v : Fin 2 → ℤ) : ℤ :=
  v 0 ^ 2 + v 0 * v 1 + v 1 ^ 2

theorem R_E5_preserves_hexNorm (v : Fin 2 → ℤ) :
    hexNorm2 (R_E5.mulVec v) = hexNorm2 v := by
  have h0 : (R_E5.mulVec v) 0 = -v 1 := by
    simp [R_E5, Matrix.mulVec]
    rfl
  have h1 : (R_E5.mulVec v) 1 = v 0 + v 1 := by
    simp [R_E5, Matrix.mulVec]
    rfl
  simp [hexNorm2, h0, h1]
  ring

/-- Exact six-point basal seed from Eq. (3). -/
def basalSeedSix : Set (Fin 2 → ℤ) :=
  {v | v = ![1, 0] ∨ v = ![0, 1] ∨ v = ![-1, 1] ∨
    v = ![-1, 0] ∨ v = ![0, -1] ∨ v = ![1, -1]}

theorem R_E5_orbit_eq_basalSeed :
    Set.range (fun n : Fin 6 => (R_E5 ^ (n : ℕ)).mulVec ![1, 0]) = basalSeedSix := by
  have h0 : (R_E5 ^ 0).mulVec ![1, 0] = ![1, 0] := by
    rw [pow_zero, Matrix.one_mulVec]
  have h1 : (R_E5 ^ 1).mulVec ![1, 0] = ![0, 1] := by
    ext i; fin_cases i <;> simp [R_E5, Matrix.mulVec, pow_succ]
  have h2 : (R_E5 ^ 2).mulVec ![1, 0] = ![-1, 1] := by
    ext i; fin_cases i <;> simp [R_E5, Matrix.mulVec, pow_succ]
  have h3 : (R_E5 ^ 3).mulVec ![1, 0] = ![-1, 0] := by
    ext i; fin_cases i <;> simp [R_E5, Matrix.mulVec, pow_succ]
  have h4 : (R_E5 ^ 4).mulVec ![1, 0] = ![0, -1] := by
    ext i; fin_cases i <;> simp [R_E5, Matrix.mulVec, pow_succ]
  have h5 : (R_E5 ^ 5).mulVec ![1, 0] = ![1, -1] := by
    ext i; fin_cases i <;> simp [R_E5, Matrix.mulVec, pow_succ]
  ext v
  constructor
  · rintro ⟨n, rfl⟩
    fin_cases n
    · left; exact h0
    · right; left; exact h1
    · right; right; left; exact h2
    · right; right; right; left; exact h3
    · right; right; right; right; left; exact h4
    · right; right; right; right; right; exact h5
  · intro hv
    simp only [basalSeedSix, Set.mem_setOf_eq] at hv
    rcases hv with rfl | rfl | rfl | rfl | rfl | rfl
    · exact ⟨0, h0⟩
    · exact ⟨1, h1⟩
    · exact ⟨2, h2⟩
    · exact ⟨3, h3⟩
    · exact ⟨4, h4⟩
    · exact ⟨5, h5⟩

/-- Parity offset `d_k = k mod 2 ∈ {0,1}` as a real number. -/
noncomputable def abParity (k : ℤ) : ℝ := if Even k then 0 else 1

/-- The exact AB-mesh site map `P(q,r,k)` from Eq. (1). -/
noncomputable def abPoint (q r k : ℤ) : Fin 3 → ℝ :=
  fun i =>
    if i = 0 then (q : ℝ) + (r : ℝ) / 2 + abParity k / 2
    else if i = 1 then Real.sqrt 3 * ((r : ℝ) / 2 + abParity k / 6)
    else (k : ℝ) * Real.sqrt 6 / 3

/-- 60° rotation in the basal plane. -/
noncomputable def rot60 (p : Fin 3 → ℝ) : Fin 3 → ℝ :=
  fun i =>
    if i = 0 then p 0 / 2 - Real.sqrt 3 * p 1 / 2
    else if i = 1 then Real.sqrt 3 * p 0 / 2 + p 1 / 2
    else p 2

/-- 120° rotation in the basal plane. -/
noncomputable def rot120 (p : Fin 3 → ℝ) : Fin 3 → ℝ :=
  fun i =>
    if i = 0 then -p 0 / 2 - Real.sqrt 3 * p 1 / 2
    else if i = 1 then Real.sqrt 3 * p 0 / 2 - p 1 / 2
    else p 2

/-- The AB half-layer translation carried by the 6₃ screw. -/
noncomputable def screwOffset : Fin 3 → ℝ :=
  fun i => if i = 0 then 1 / 2 else if i = 1 then Real.sqrt 3 / 6 else Real.sqrt 6 / 3

private lemma abParity_add_one (k : ℤ) :
    abParity (k + 1) = 1 - abParity k := by
  unfold abParity
  by_cases hk : Even k
  · have hk1 : ¬ Even (k + 1) := by
      intro h
      rcases hk with ⟨a, rfl⟩
      rcases h with ⟨b, hb⟩
      omega
    simp [hk, hk1]
  · have hk1 : Even (k + 1) := by
      rw [Int.even_iff] at hk ⊢
      omega
    simp [hk, hk1]

/-- The 6₃ screw closure of the AB mesh: 60° basal rotation plus the half-layer
shift maps every `P(q,r,k)` back to an AB site, with an explicit integer index map. -/
theorem abMesh_63_screw_closure (q r k : ℤ) :
    abPoint (-r) (q + r + (if Even k then (0 : ℤ) else 1)) (k + 1) =
      fun i => rot60 (abPoint q r k) i + screwOffset i := by
  funext i
  have hpar := abParity_add_one k
  have h3 : (Real.sqrt 3) ^ 2 = (3 : ℝ) := Real.sq_sqrt (by norm_num)
  have h33 : Real.sqrt 3 * Real.sqrt 3 = (3 : ℝ) := by rw [← sq, h3]
  fin_cases i
  · simp [abPoint, rot60, screwOffset]
    rw [hpar]
    by_cases hk : Even k
    · simp [abParity, hk]
      ring_nf
      rw [h3]
      ring
    · simp [abParity, hk]
      have hsq : Real.sqrt 3 * (Real.sqrt 3 * ((r : ℝ) / 2 + (6 : ℝ)⁻¹)) =
          (3 : ℝ) * ((r : ℝ) / 2 + (6 : ℝ)⁻¹) := by
        rw [← mul_assoc, h33]
      rw [hsq]
      ring
  · simp [abPoint, rot60, screwOffset]
    rw [hpar]
    by_cases hk : Even k <;> simp [abParity, hk]
    ring_nf
    ring
  · simp [abPoint, rot60, screwOffset]
    ring

/-- The 120° rotation preserves every A-layer (`k` even) directly, giving the
E₄ screw closure on the hexagonal mesh. -/
theorem abMesh_e4_preserves_A_layer (q r k : ℤ) (hk : Even k) :
    abPoint (-q - r) q k = rot120 (abPoint q r k) := by
  have hd : abParity k = 0 := by simp [abParity, hk]
  have h3 : Real.sqrt 3 * Real.sqrt 3 = (3 : ℝ) := by
    rw [← sq, Real.sq_sqrt (by norm_num)]
  funext i
  fin_cases i
  · simp [abPoint, rot120, hd]
    have hsq : Real.sqrt 3 * (Real.sqrt 3 * ((r : ℝ) / 2)) =
        (3 : ℝ) * ((r : ℝ) / 2) := by rw [← mul_assoc, h3]
    rw [hsq]
    ring
  · simp [abPoint, rot120, hd]
    ring
  · simp [abPoint, rot120, hd]

/-! ## CMB harmonic selection from screw symmetry -/

/-- E₅ screw invariance at 60° forces azimuthal harmonic differences between
two modes with the same vertical wavevector to obey `Δm ≡ 0 (mod 6)`. -/
theorem E5_mode_selection_mod6 (kz Lz : ℝ) (m m' : ℤ)
    (hm : ∃ n : ℤ, kz * Lz + (m : ℝ) * (Real.pi / 3) = 2 * Real.pi * n)
    (hm' : ∃ n' : ℤ, kz * Lz + (m' : ℝ) * (Real.pi / 3) = 2 * Real.pi * n') :
    ∃ q : ℤ, m - m' = 6 * q := by
  rcases hm with ⟨n, hn⟩
  rcases hm' with ⟨n', hn'⟩
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have hdiff : ((m : ℝ) - (m' : ℝ)) * (Real.pi / 3) =
      2 * Real.pi * ((n : ℝ) - (n' : ℝ)) := by linarith
  have hreal : (m : ℝ) - (m' : ℝ) = 6 * ((n : ℝ) - (n' : ℝ)) := by
    field_simp [hpi] at hdiff
    linarith
  refine ⟨n - n', ?_⟩
  have hcast : ((m - m' : ℤ) : ℝ) = ((6 * (n - n') : ℤ) : ℝ) := by
    push_cast
    linarith
  exact_mod_cast hcast

/-- E₄ 120° screw invariance similarly forces `Δm ≡ 0 (mod 3)`. -/
theorem E4_mode_selection_mod3 (kz Lz : ℝ) (m m' : ℤ)
    (hm : ∃ n : ℤ, kz * Lz + (m : ℝ) * (2 * Real.pi / 3) = 2 * Real.pi * n)
    (hm' : ∃ n' : ℤ, kz * Lz + (m' : ℝ) * (2 * Real.pi / 3) = 2 * Real.pi * n') :
    ∃ q : ℤ, m - m' = 3 * q := by
  rcases hm with ⟨n, hn⟩
  rcases hm' with ⟨n', hn'⟩
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have hdiff : ((m : ℝ) - (m' : ℝ)) * (2 * Real.pi / 3) =
      2 * Real.pi * ((n : ℝ) - (n' : ℝ)) := by linarith
  have hreal : (m : ℝ) - (m' : ℝ) = 3 * ((n : ℝ) - (n' : ℝ)) := by
    field_simp [hpi] at hdiff
    linarith
  refine ⟨n - n', ?_⟩
  have hcast : ((m - m' : ℤ) : ℝ) = ((3 * (n - n') : ℤ) : ℝ) := by
    push_cast
    linarith
  exact_mod_cast hcast

/-! ## Signed-winding dipole and routing flux -/

/-- Dipole potential of a `+N / -N` signed-winding pair at `±d/2`. -/
noncomputable def signedWindingPotential (N d z : ℝ) : ℝ :=
  N / (z - d / 2) - N / (z + d / 2)

/-- The `ℓ = 1` dipole moment turns on immediately: `z² u(z) → N d`, while
the `ℓ = 0` monopole term is identically zero by the `+N`/`-N` cancellation. -/
theorem signed_winding_dipole_limit (N d : ℝ) :
    Tendsto (fun z : ℝ => z ^ 2 * signedWindingPotential N d z) atTop (𝓝 (N * d)) := by
  let c : ℝ := d ^ 2 / 4
  have hz2 : Tendsto (fun z : ℝ => z ^ 2) atTop atTop :=
    tendsto_pow_atTop (by norm_num : (2 : ℕ) ≠ 0)
  have hden : Tendsto (fun z : ℝ => z ^ 2 - c) atTop atTop := by
    simpa [sub_eq_add_neg] using tendsto_atTop_add_const_right atTop (-c) hz2
  have hinv : Tendsto (fun z : ℝ => (z ^ 2 - c)⁻¹) atTop (𝓝 0) :=
    hden.inv_tendsto_atTop
  have hmain : Tendsto (fun z : ℝ => (N * d) * (1 + c * (z ^ 2 - c)⁻¹)) atTop
      (𝓝 (N * d)) := by
    have hlim : Tendsto (fun z : ℝ => 1 + c * (z ^ 2 - c)⁻¹) atTop (𝓝 1) := by
      have h := hinv.const_mul c
      simpa using (tendsto_const_nhds.add h)
    simpa using hlim.const_mul (N * d)
  refine hmain.congr' ?_
  filter_upwards [eventually_gt_atTop (|d| / 2 + 1)] with z hz
  have hzpos : 0 < z := by
    have : 0 ≤ |d| / 2 := by positivity
    linarith
  have hd_half_abs : |d / 2| < z := by
    rw [abs_div]
    have h2pos : (2 : ℝ) > 0 := by norm_num
    have : |d| / |(2 : ℝ)| = |d| / 2 := by norm_num
    rw [this]
    linarith [abs_nonneg d]
  have h1 : z - d / 2 ≠ 0 := by
    have hd : d / 2 ≤ |d / 2| := le_abs_self _
    linarith
  have h2 : z + d / 2 ≠ 0 := by
    have hd : -|d / 2| ≤ d / 2 := neg_abs_le _
    linarith
  have hc_eq : c = (d / 2) ^ 2 := by unfold c; ring
  have hsquare : (d / 2) ^ 2 < z ^ 2 := by
    nlinarith [sq_abs (d / 2), abs_nonneg (d / 2), hd_half_abs, hzpos]
  have hden0 : z ^ 2 - c ≠ 0 := by
    rw [hc_eq]
    linarith
  have hformula : z ^ 2 * signedWindingPotential N d z =
      N * d * z ^ 2 / (z ^ 2 - d ^ 2 / 4) := by
    have h2z1 : 2 * z - d ≠ 0 := by
      intro h
      apply h1
      linarith
    have h2z2 : 2 * z + d ≠ 0 := by
      intro h
      apply h2
      linarith
    have h2z1' : z * 2 - d ≠ 0 := by simpa [mul_comm] using h2z1
    have h2z2' : z * 2 + d ≠ 0 := by simpa [mul_comm] using h2z2
    have hden4' : z ^ 2 * 4 - d ^ 2 ≠ 0 := by
      intro h
      apply hden0
      rw [hc_eq]
      nlinarith
    unfold signedWindingPotential
    field_simp [h2z1', h2z2', hden4']
    ring
  rw [hformula]
  have hformc : N * d * z ^ 2 / (z ^ 2 - d ^ 2 / 4) =
      N * d * (1 + c / (z ^ 2 - c)) := by
    have hdc : d ^ 2 / 4 = c := by unfold c; ring
    rw [hdc]
    field_simp [hden0]
    ring
  rw [hformc]
  ring

/-- Unit routing budget: one hop plus `m` seam steps gives the Wavetime tick
`τ(m) = 1/(1+m)`. -/
noncomputable def routingBudget (m h : ℝ) : ℝ := h / (h + m * h)

theorem routing_budget_eq_tick {m h : ℝ} (hh : h ≠ 0) :
    routingBudget m h = 1 / (1 + m) := by
  unfold routingBudget
  field_simp [hh]

/-- 3D-flux normalization: `M_Pl^* = M_Pl / √(8π)` satisfies
`8π (M_Pl^*)² = M_Pl²`, fixing the `1/(16πG)` ADM stiffness convention. -/
noncomputable def mplStar (Mpl : ℝ) : ℝ := Mpl / Real.sqrt (8 * Real.pi)

theorem ep_mpl_star_flux_relation (Mpl : ℝ) :
    8 * Real.pi * (mplStar Mpl) ^ 2 = Mpl ^ 2 := by
  unfold mplStar
  have hpi : 0 < Real.pi := Real.pi_pos
  have hden : 0 < Real.sqrt (8 * Real.pi) := Real.sqrt_pos.mpr (by positivity)
  have hsq : (Real.sqrt (8 * Real.pi)) ^ 2 = 8 * Real.pi :=
    Real.sq_sqrt (by positivity)
  field_simp [ne_of_gt hden]
  nlinarith [hsq]

/-! ## Iterated multi-tick mitosis -/

/-- Single mitosis volume update: divide when `Q/V > mcrit`, otherwise stay. -/
noncomputable def mitosisVStep (Q mcrit V : ℝ) : ℝ :=
  if Q ≤ mcrit * V then V else 2 * V

/-- `n`-tick iteration of the mitosis update. -/
noncomputable def mitosisVolume (Q mcrit V0 : ℝ) : ℕ → ℝ
  | 0 => V0
  | n + 1 => mitosisVStep Q mcrit (mitosisVolume Q mcrit V0 n)

theorem mitosisVolume_succ (Q mcrit V0 : ℝ) (n : ℕ) :
    mitosisVolume Q mcrit V0 (n + 1) = mitosisVStep Q mcrit (mitosisVolume Q mcrit V0 n) := by
  rfl

theorem mitosisVolume_pos {Q mcrit V0 : ℝ} (hV0 : 0 < V0) (n : ℕ) :
    0 < mitosisVolume Q mcrit V0 n := by
  induction n with
  | zero => simpa [mitosisVolume] using hV0
  | succ n ih =>
    rw [mitosisVolume_succ]
    unfold mitosisVStep
    split_ifs
    · exact ih
    · positivity

private lemma nat_le_two_pow (n : ℕ) : n ≤ 2 ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 : 1 ≤ 2 ^ n := Nat.one_le_two_pow
    rw [pow_succ]
    nlinarith

/-- Every finite positive initial load terminates after finitely many ticks. -/
theorem mitosis_iterated_halts {Q mcrit V0 : ℝ} (hQ : 0 < Q) (hm : 0 < mcrit)
    (hV0 : 0 < V0) :
    ∃ N : ℕ, Q ≤ mcrit * mitosisVolume Q mcrit V0 N ∧
      mitosisVolume Q mcrit V0 (N + 1) = mitosisVolume Q mcrit V0 N := by
  have hratio : 0 < Q / (mcrit * V0) := by positivity
  obtain ⟨N, hN⟩ := exists_nat_gt (Q / (mcrit * V0))
  have hNge : Q / (mcrit * V0) < (N : ℝ) := hN
  have hpow : (N : ℝ) ≤ (2 : ℝ) ^ N := by
    exact_mod_cast nat_le_two_pow N
  have hV0ge : Q / (mcrit * V0) < (2 : ℝ) ^ N := lt_of_lt_of_le hNge hpow
  let P : ℕ → Prop := fun n => Q > mcrit * mitosisVolume Q mcrit V0 n
  have hnotall : ¬ ∀ n : ℕ, P n := by
    intro hall
    have hbound : ∀ n : ℕ, (2 : ℝ) ^ n * V0 ≤ mitosisVolume Q mcrit V0 n := by
      intro n
      induction n with
      | zero => simp [mitosisVolume]
      | succ n ih =>
        have hdiv : ¬ Q ≤ mcrit * mitosisVolume Q mcrit V0 n := by
          have := hall n; linarith
        rw [mitosisVolume_succ]
        unfold mitosisVStep
        rw [if_neg hdiv]
        rw [pow_succ]
        nlinarith [ih]
    have hcontra := hbound N
    have hboundq : mcrit * mitosisVolume Q mcrit V0 N ≥ mcrit * (2 ^ N * V0) := by
      nlinarith [hcontra]
    have := hall N
    have hQle' : Q ≤ mcrit * (2 ^ N * V0) := by
      calc Q = (mcrit * V0) * (Q / (mcrit * V0)) := by
            field_simp [ne_of_gt (mul_pos hm hV0)]
        _ ≤ (mcrit * V0) * (2 ^ N) := by
            apply mul_le_mul_of_nonneg_left (le_of_lt hV0ge) (by positivity)
        _ = mcrit * (2 ^ N * V0) := by ring
    linarith
  have hex : ∃ n, ¬ P n := by
    by_contra h
    push_neg at h
    exact hnotall h
  let N0 := Nat.find hex
  have hP : ¬ P N0 := Nat.find_spec hex
  have hstop : Q ≤ mcrit * mitosisVolume Q mcrit V0 N0 := by linarith
  have hstable : mitosisVolume Q mcrit V0 (N0 + 1) = mitosisVolume Q mcrit V0 N0 := by
    rw [mitosisVolume_succ]
    unfold mitosisVStep
    rw [if_pos hstop]
  exact ⟨N0, hstop, hstable⟩

theorem mitosis_iterated_speed_floor {c Q mcrit V0 : ℝ} (hc : 0 < c)
    (hQ : 0 < Q) (hm : 0 < mcrit) (hV0 : 0 < V0) :
    ∃ N : ℕ, ∀ n ≥ N,
      c / (1 + mcrit) ≤ c / (1 + Q / mitosisVolume Q mcrit V0 n) := by
  obtain ⟨N, hQle, hstable⟩ := mitosis_iterated_halts hQ hm hV0
  have hconst : ∀ d : ℕ,
      mitosisVolume Q mcrit V0 (N + d) = mitosisVolume Q mcrit V0 N := by
    intro d
    induction d with
    | zero => simp
    | succ d ih =>
      rw [show N + (d + 1) = (N + d) + 1 by omega, mitosisVolume_succ, ih]
      unfold mitosisVStep
      rw [if_pos hQle]
  refine ⟨N, ?_⟩
  intro n hn
  have hVn_eq : mitosisVolume Q mcrit V0 n = mitosisVolume Q mcrit V0 N := by
    rw [show n = N + (n - N) by omega]
    exact hconst (n - N)
  have hQle_n : Q ≤ mcrit * mitosisVolume Q mcrit V0 n := by
    rw [hVn_eq]; exact hQle
  have hVn : 0 < mitosisVolume Q mcrit V0 n := mitosisVolume_pos hV0 n
  have hratio : Q / mitosisVolume Q mcrit V0 n ≤ mcrit := by
    rw [div_le_iff₀ hVn]
    linarith
  have hdenpos : 0 < 1 + Q / mitosisVolume Q mcrit V0 n := by positivity
  have hdenle : 1 + Q / mitosisVolume Q mcrit V0 n ≤ 1 + mcrit := by linarith
  exact div_le_div_of_nonneg_left (le_of_lt hc) hdenpos hdenle


/-! ## Bowen–York ℓ = 1 spin solution and Bianchi-I shear -/

def cross3 (a b : Fin 3 → ℝ) : Fin 3 → ℝ :=
  ![a 1 * b 2 - a 2 * b 1,
    a 2 * b 0 - a 0 * b 2,
    a 0 * b 1 - a 1 * b 0]

def normSq3 (x : Fin 3 → ℝ) : ℝ := x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2

def normSq3_nonneg (x : Fin 3 → ℝ) : 0 ≤ normSq3 x := by
  simp [normSq3]
  positivity

def Kpart (J x : Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  cross3 J x i * x j + cross3 J x j * x i

def stdBasis (i : Fin 3) : Fin 3 → ℝ := fun k => if k = i then 1 else 0

def dKpart (J x : Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  if i = j then 2 * cross3 J x i
  else cross3 J (stdBasis i) j * x i + cross3 J x j

noncomputable def bowenYorkK (J x : Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  3 * (normSq3 x) ^ (-(5 / 2 : ℝ)) * Kpart J x i j


theorem bowenYorkK_symmetric (J x : Fin 3 → ℝ) (i j : Fin 3) :
    bowenYorkK J x i j = bowenYorkK J x j i := by
  unfold bowenYorkK Kpart
  ring

theorem bowenYorkK_traceless (J x : Fin 3 → ℝ) :
    ∑ i : Fin 3, bowenYorkK J x i i = 0 := by
  simp [bowenYorkK, Kpart, cross3, Fin.sum_univ_three]
  ring

lemma hasDerivAt_quad (a b c x : ℝ) :
    HasDerivAt (fun t : ℝ => a * t ^ 2 + b * t + c) (2 * a * x + b) x := by
  have h2 : HasDerivAt (fun t : ℝ => t ^ 2) (2 * x) x := by
    simpa [two_mul] using hasDerivAt_pow 2 x
  have h1 : HasDerivAt (fun t : ℝ => t) 1 x := hasDerivAt_id x
  have h := ((h2.const_mul a).add (h1.const_mul b)).add_const c
  convert h using 1 <;> ring

lemma hasDerivAt_Kpart_slice (J x : Fin 3 → ℝ) (i j : Fin 3) :
    HasDerivAt (fun t : ℝ => Kpart J (Function.update x i t) i j)
      (dKpart J x i j) (x i) := by
  fin_cases i <;> fin_cases j
  · have h := hasDerivAt_quad (a := 0) (b := 2 * J 1 * x 2 - 2 * J 2 * x 1) (c := 0) (x := x 0)
    convert h using 1
    · ext t; simp [Kpart, cross3, Function.update]; ring
    · simp [dKpart, cross3, stdBasis]
      try ring_nf
    · rfl
  · have h := hasDerivAt_quad (a := J 2) (b := -J 0 * x 2)
        (c := J 1 * x 1 * x 2 - J 2 * x 1 ^ 2) (x := x 0)
    convert h using 1
    · ext t; simp [Kpart, cross3, Function.update]; ring
    · simp [dKpart, cross3, stdBasis]
      try ring_nf
    · rfl
  · have h := hasDerivAt_quad (a := -J 1) (b := J 0 * x 1)
        (c := -J 2 * x 1 * x 2 + J 1 * x 2 ^ 2) (x := x 0)
    convert h using 1
    · ext t; simp [Kpart, cross3, Function.update]; ring
    · simp [dKpart, cross3, stdBasis]
      try ring_nf
    · rfl
  · have h := hasDerivAt_quad (a := -J 2) (b := J 1 * x 2)
        (c := J 2 * x 0 ^ 2 - J 0 * x 0 * x 2) (x := x 1)
    convert h using 1
    · ext t; simp [Kpart, cross3, Function.update]; ring
    · simp [dKpart, cross3, stdBasis]
      try ring_nf
    · rfl
  · have h := hasDerivAt_quad (a := 0) (b := 2 * J 2 * x 0 - 2 * J 0 * x 2) (c := 0) (x := x 1)
    convert h using 1
    · ext t; simp [Kpart, cross3, Function.update]; ring
    · simp [dKpart, cross3, stdBasis]
      try ring_nf
    · rfl
  · have h := hasDerivAt_quad (a := J 0) (b := -J 1 * x 0)
        (c := -J 0 * x 2 ^ 2 + J 2 * x 0 * x 2) (x := x 1)
    convert h using 1
    · ext t; simp [Kpart, cross3, Function.update]; ring
    · simp [dKpart, cross3, stdBasis]
      try ring_nf
    · rfl
  · have h := hasDerivAt_quad (a := J 1) (b := -J 2 * x 1)
        (c := J 0 * x 0 * x 1 - J 1 * x 0 ^ 2) (x := x 2)
    convert h using 1
    · ext t; simp [Kpart, cross3, Function.update]; ring
    · simp [dKpart, cross3, stdBasis]
      try ring_nf
    · rfl
  · have h := hasDerivAt_quad (a := -J 0) (b := J 2 * x 0)
        (c := J 0 * x 1 ^ 2 - J 1 * x 0 * x 1) (x := x 2)
    convert h using 1
    · ext t; simp [Kpart, cross3, Function.update]; ring
    · simp [dKpart, cross3, stdBasis]
      try ring_nf
    · rfl
  · have h := hasDerivAt_quad (a := 0) (b := 2 * J 0 * x 1 - 2 * J 1 * x 0) (c := 0) (x := x 2)
    convert h using 1
    · ext t; simp [Kpart, cross3, Function.update]; ring
    · simp [dKpart, cross3, stdBasis]
      try ring_nf
    · rfl

lemma hasDerivAt_normSq3_slice (x : Fin 3 → ℝ) (i : Fin 3) :
    HasDerivAt (fun t : ℝ => normSq3 (Function.update x i t)) (2 * x i) (x i) := by
  fin_cases i
  · have h := hasDerivAt_quad (a := 1) (b := 0) (c := x 1 ^ 2 + x 2 ^ 2) (x := x 0)
    convert h using 1
    · ext t; simp [normSq3, Function.update]; ring
    · simp
      try ring_nf
    · rfl
  · have h := hasDerivAt_quad (a := 1) (b := 0) (c := x 0 ^ 2 + x 2 ^ 2) (x := x 1)
    convert h using 1
    · ext t; simp [normSq3, Function.update]; ring
    · simp
      try ring_nf
    · rfl
  · have h := hasDerivAt_quad (a := 1) (b := 0) (c := x 0 ^ 2 + x 1 ^ 2) (x := x 2)
    convert h using 1
    · ext t; simp [normSq3, Function.update]; ring
    · simp
      try ring_nf
    · rfl

lemma hasDerivAt_bowenYorkK_slice (J x : Fin 3 → ℝ) (i j : Fin 3)
    (hx : normSq3 x ≠ 0) :
    HasDerivAt (fun t : ℝ => bowenYorkK J (Function.update x i t) i j)
      (3 * (normSq3 x) ^ (-(7 / 2 : ℝ)) *
        (normSq3 x * dKpart J x i j - 5 * x i * Kpart J x i j)) (x i) := by
  have hs := hasDerivAt_normSq3_slice x i
  have hsne : normSq3 x ≠ 0 := hx
  let s : ℝ → ℝ := fun t => normSq3 (Function.update x i t)
  have hs : HasDerivAt s (2 * x i) (x i) := by
    simpa [s] using hasDerivAt_normSq3_slice x i
  have hsval : s (x i) = normSq3 x := by
    simp [s, Function.update_eq_self]
  have hp : HasDerivAt (fun t : ℝ => (s t) ^ (-(5 / 2 : ℝ)))
      ((-(5 / 2 : ℝ)) * (normSq3 x) ^ (-(7 / 2 : ℝ)) * (2 * x i)) (x i) := by
    have hr : HasDerivAt (fun y : ℝ => y ^ (-(5 / 2 : ℝ)))
        ((-(5 / 2 : ℝ)) * (s (x i)) ^ (-(5 / 2 : ℝ) - 1)) (s (x i)) :=
      Real.hasDerivAt_rpow_const (x := s (x i)) (p := -(5 / 2 : ℝ))
        (Or.inl (by rw [hsval]; exact hsne))
    have hcomp := hr.comp (x i) hs
    rw [hsval] at hcomp
    simpa [Function.comp_def, show (-(5 / 2 : ℝ) - 1) = -(7 / 2 : ℝ) by norm_num] using hcomp
  have hP := hasDerivAt_Kpart_slice J x i j
  have hK := (hp.const_mul 3).mul hP
  convert hK using 1
  · ext t
    simp only [bowenYorkK, s, Pi.mul_apply]
    try ring
  · have hsadd : (normSq3 x) ^ (-(7 / 2 : ℝ)) * normSq3 x =
        (normSq3 x) ^ (-(5 / 2 : ℝ)) := by
      have hpos : 0 < normSq3 x := lt_of_le_of_ne (normSq3_nonneg x) (Ne.symm hx)
      calc
        (normSq3 x) ^ (-(7 / 2 : ℝ)) * normSq3 x
            = (normSq3 x) ^ (-(7 / 2 : ℝ)) * (normSq3 x) ^ (1 : ℝ) := by
                rw [Real.rpow_one]
        _ = (normSq3 x) ^ (-(7 / 2 : ℝ) + 1) := by
                rw [← Real.rpow_add hpos]
        _ = (normSq3 x) ^ (-(5 / 2 : ℝ)) := by norm_num
    simp only [hsval, Function.update_eq_self]
    rw [← hsadd]
    ring

theorem bowenYorkK_divergence_free (J : Fin 3 → ℝ) {x : Fin 3 → ℝ}
    (hx : x ≠ 0) (j : Fin 3) :
    ∑ i : Fin 3, deriv (fun t : ℝ => bowenYorkK J (Function.update x i t) i j) (x i) = 0 := by
  have hsne : normSq3 x ≠ 0 := by
    intro h
    apply hx
    funext k
    have hsum : x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 = 0 := by simpa [normSq3] using h
    have h0 : x 0 ^ 2 = 0 := by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)]
    have h1 : x 1 ^ 2 = 0 := by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)]
    have h2 : x 2 ^ 2 = 0 := by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)]
    have hx0 : x 0 = 0 := by nlinarith [sq_nonneg (x 0)]
    have hx1 : x 1 = 0 := by nlinarith [sq_nonneg (x 1)]
    have hx2 : x 2 = 0 := by nlinarith [sq_nonneg (x 2)]
    fin_cases k
    · exact hx0
    · exact hx1
    · exact hx2
  have hterm : ∀ i : Fin 3,
      deriv (fun t : ℝ => bowenYorkK J (Function.update x i t) i j) (x i) =
        3 * (normSq3 x) ^ (-(7 / 2 : ℝ)) *
          (normSq3 x * dKpart J x i j - 5 * x i * Kpart J x i j) := by
    intro i
    exact (hasDerivAt_bowenYorkK_slice J x i j hsne).deriv
  rw [Finset.sum_congr rfl (by intro i hi; rw [hterm i])]
  rw [← Finset.mul_sum]
  have hsum0 : ∑ i : Fin 3,
      (normSq3 x * dKpart J x i j - 5 * x i * Kpart J x i j) = 0 := by
    fin_cases j <;>
      simp [Fin.sum_univ_three, normSq3, dKpart, Kpart, cross3, stdBasis] <;>
      ring
  rw [hsum0, mul_zero]


noncomputable def bianchiIH (v : Fin 3 → ℝ) : ℝ := (∑ i, v i) / 3

noncomputable def bianchiIShear (v : Fin 3 → ℝ) (i : Fin 3) : ℝ := v i - bianchiIH v

noncomputable def bianchiIK (v : Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  if i = j then v i else 0

theorem bianchiI_kasner_constraint (v : Fin 3 → ℝ) :
    (tr3 (bianchiIK v)) ^ 2 - norm3 (bianchiIK v) = 0 ↔
      ∑ i : Fin 3, (bianchiIShear v i) ^ 2 = 6 * (bianchiIH v) ^ 2 := by
  simp [tr3, norm3, bianchiIK, bianchiIShear, bianchiIH, Fin.sum_univ_three]
  constructor <;> intro h <;> linarith

noncomputable def bianchiILagrangian (b v : Fin 3 → ℝ) : ℝ :=
  Real.exp (∑ i, b i) * ((∑ i, v i) ^ 2 - ∑ i, v i ^ 2)

lemma hasDerivAt_bianchi_sum_update (b : Fin 3 → ℝ) (i : Fin 3) :
    HasDerivAt (fun x : ℝ => ∑ j : Fin 3, Function.update b i x j) 1 (b i) := by
  fin_cases i
  · have h : HasDerivAt (fun x : ℝ => x + (b 1 + b 2)) 1 (b 0) := by
      have h1 : HasDerivAt (fun x : ℝ => x) 1 (b 0) := hasDerivAt_id (b 0)
      simpa using h1.add_const (b 1 + b 2)
    convert h using 1
    · ext x; simp [Fin.sum_univ_three, Function.update]; ring
    · rfl
  · have h : HasDerivAt (fun x : ℝ => x + (b 0 + b 2)) 1 (b 1) := by
      have h1 : HasDerivAt (fun x : ℝ => x) 1 (b 1) := hasDerivAt_id (b 1)
      simpa using h1.add_const (b 0 + b 2)
    convert h using 1
    · ext x; simp [Fin.sum_univ_three, Function.update]; ring
    · rfl
  · have h : HasDerivAt (fun x : ℝ => x + (b 0 + b 1)) 1 (b 2) := by
      have h1 : HasDerivAt (fun x : ℝ => x) 1 (b 2) := hasDerivAt_id (b 2)
      simpa using h1.add_const (b 0 + b 1)
    convert h using 1
    · ext x; simp [Fin.sum_univ_three, Function.update]; ring
    · rfl

lemma hasDerivAt_bianchi_kinetic_update (v : Fin 3 → ℝ) (i : Fin 3) :
    HasDerivAt (fun x : ℝ => (∑ j : Fin 3, Function.update v i x j) ^ 2 -
        ∑ j : Fin 3, (Function.update v i x j) ^ 2)
      (2 * (∑ j : Fin 3, v j) - 2 * v i) (v i) := by
  let S : ℝ → ℝ := fun x => ∑ j : Fin 3, Function.update v i x j
  have hS : HasDerivAt S 1 (v i) := hasDerivAt_bianchi_sum_update v i
  have hS2 : HasDerivAt (fun x => S x ^ 2) (2 * S (v i) * 1) (v i) := by
    have h := (hasDerivAt_pow 2 (S (v i))).comp (v i) hS
    simpa [Function.comp_def] using h
  have hQ : HasDerivAt (fun x : ℝ => ∑ j : Fin 3, (Function.update v i x j) ^ 2)
      (2 * v i) (v i) := by
    have hsum : HasDerivAt (fun x : ℝ => ∑ j : Fin 3,
        (Function.update v i x j) ^ 2) (∑ j : Fin 3,
          (2 * v i * (if j = i then 1 else 0))) (v i) := by
      refine HasDerivAt.sum (u := Finset.univ) (A := fun j x =>
        (Function.update v i x j) ^ 2) (A' := fun j => 2 * v i * (if j = i then 1 else 0)) ?_ |>.congr_deriv ?_
      · intro j _
        by_cases hji : j = i
        · subst j
          have hx : HasDerivAt (fun x : ℝ => x ^ 2) (2 * v i) (v i) := by
            simpa using hasDerivAt_pow 2 (v i)
          convert hx using 1
          · ext x; simp [Function.update]
          · simp
        · have hconst : HasDerivAt (fun x : ℝ => (Function.update v i x j) ^ 2) 0 (v i) := by
            have hc : (fun x : ℝ => (Function.update v i x j) ^ 2) =
                fun _ : ℝ => (v j) ^ 2 := by
              ext x; simp [Function.update, hji]
            rw [hc]
            exact hasDerivAt_const (v i) ((v j) ^ 2)
          simpa [hji] using hconst
      · simp [Fin.sum_univ_three]
    simpa using hsum
  have hsub := hS2.sub hQ
  convert hsub using 1
  simp [S, Function.update_eq_self]

lemma bianchiL_update_apply (b v : Fin 3 → ℝ) (i : Fin 3) (x : ℝ) :
    bianchiILagrangian (Function.update b i x) v =
      Real.exp (∑ j : Fin 3, Function.update b i x j) *
        ((∑ j : Fin 3, v j) ^ 2 - ∑ j : Fin 3, v j ^ 2) := by
  rfl

theorem bianchiILagrangian_hasDerivAt_b (b v : Fin 3 → ℝ) (i : Fin 3) :
    HasDerivAt (fun x : ℝ => bianchiILagrangian (Function.update b i x) v)
      (Real.exp (∑ j : Fin 3, b j) * ((∑ j : Fin 3, v j) ^ 2 - ∑ j : Fin 3, v j ^ 2))
      (b i) := by
  have hsum := hasDerivAt_bianchi_sum_update b i
  have hexp : HasDerivAt (fun x : ℝ => Real.exp (∑ j : Fin 3, Function.update b i x j))
      (Real.exp (∑ j : Fin 3, b j)) (b i) := by
    have h := hsum.exp
    simpa [Function.update_eq_self] using h
  have h := hexp.mul_const ((∑ j : Fin 3, v j) ^ 2 - ∑ j : Fin 3, v j ^ 2)
  convert h using 1
  ext x; rfl

theorem bianchiILagrangian_hasDerivAt_v (b v : Fin 3 → ℝ) (i : Fin 3) :
    HasDerivAt (fun x : ℝ => bianchiILagrangian b (Function.update v i x))
      (Real.exp (∑ j : Fin 3, b j) * (2 * (∑ j : Fin 3, v j) - 2 * v i)) (v i) := by
  have hK := hasDerivAt_bianchi_kinetic_update v i
  have h := hK.const_mul (Real.exp (∑ j : Fin 3, b j))
  convert h using 1
  ext x; rfl


def bianchiIEulerLagrangeResidual (v a : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  2 * ((∑ j, v j) * ((∑ j, v j) - v i) + ((∑ j, a j) - a i)) -
    ((∑ j, v j) ^ 2 - ∑ j, v j ^ 2)

theorem bianchiI_EL_iff_residual (b v a : Fin 3 → ℝ) (i : Fin 3) :
    (2 * Real.exp (∑ j, b j) *
        ((∑ j, v j) * ((∑ j, v j) - v i) + ((∑ j, a j) - a i)) -
      Real.exp (∑ j, b j) * ((∑ j, v j) ^ 2 - ∑ j, v j ^ 2) = 0) ↔
      bianchiIEulerLagrangeResidual v a i = 0 := by
  unfold bianchiIEulerLagrangeResidual
  have hpos : 0 < Real.exp (∑ j, b j) := Real.exp_pos _
  constructor
  · intro h
    have h' : Real.exp (∑ j, b j) *
        (2 * ((∑ j, v j) * ((∑ j, v j) - v i) + ((∑ j, a j) - a i)) -
          ((∑ j, v j) ^ 2 - ∑ j, v j ^ 2)) = 0 := by
      rw [← h]
      ring
    rcases mul_eq_zero.mp h' with hexp | hres
    · exact absurd hexp (ne_of_gt hpos)
    · exact hres
  · intro h
    rw [show 2 * Real.exp (∑ j, b j) *
        ((∑ j, v j) * ((∑ j, v j) - v i) + ((∑ j, a j) - a i)) -
      Real.exp (∑ j, b j) * ((∑ j, v j) ^ 2 - ∑ j, v j ^ 2) =
      Real.exp (∑ j, b j) *
        (2 * ((∑ j, v j) * ((∑ j, v j) - v i) + ((∑ j, a j) - a i)) -
          ((∑ j, v j) ^ 2 - ∑ j, v j ^ 2)) by ring]
    rw [h, mul_zero]

theorem bianchiI_shear_evolution_from_euler_lagrange (v a : Fin 3 → ℝ)
    (hEL : ∀ i, bianchiIEulerLagrangeResidual v a i = 0) :
    ∀ i : Fin 3,
      (a i - (∑ j, a j) / 3) +
        (∑ j, v j) * (v i - (∑ j, v j) / 3) = 0 := by
  intro i
  have hsum : ∑ j : Fin 3, bianchiIEulerLagrangeResidual v a j = 0 := by
    apply Finset.sum_eq_zero
    intro j _
    exact hEL j
  have hrel : (∑ j, v j) ^ 2 + 3 * (∑ j, v j ^ 2) + 4 * (∑ j, a j) = 0 := by
    simp [bianchiIEulerLagrangeResidual, Fin.sum_univ_three] at hsum
    simp [Fin.sum_univ_three]
    linear_combination hsum
  simp [Fin.sum_univ_three] at hrel
  have hEi := hEL i
  simp [bianchiIEulerLagrangeResidual, Fin.sum_univ_three] at hEi
  simp [Fin.sum_univ_three]
  linear_combination (1 / 6 : ℝ) * hrel - (1 / 2 : ℝ) * hEi



/-! ## Discrete-to-continuum harmonic bridge (second-order coefficient) -/

noncomputable def euclidNorm3 (x : Fin 3 → ℝ) : ℝ :=
  Real.sqrt (∑ k : Fin 3, x k ^ 2)

noncomputable def discreteSchwLaplacian (M : ℝ) (h : ℝ) (x : Fin 3 → ℝ) : ℝ :=
  (1 / h ^ 2) * ∑ i : Fin 3,
    (M / (2 * euclidNorm3 (Function.update x i (x i + h))) +
      M / (2 * euclidNorm3 (Function.update x i (x i - h))) -
      2 * (M / (2 * euclidNorm3 x)))

/-- Coefficient of `h²` in the discrete 6-point stencil applied to
`u(x) = M/(2‖x‖)`. -/
noncomputable def discreteDirectionCoeff (M : ℝ) (x : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  (M / 2) * (3 * x i ^ 2 - (∑ k : Fin 3, x k ^ 2)) /
    (∑ k : Fin 3, x k ^ 2) ^ (5 / 2 : ℝ)

/-- The second-order discrete Laplacian coefficient of the Schwarzschild
monopole vanishes identically, matching the continuum harmonicity
`schw_laplace_zero`. -/
theorem discrete_harmonic_bridge_second_order (M : ℝ) (x : Fin 3 → ℝ)
    (hx : ∑ k : Fin 3, x k ^ 2 ≠ 0) :
    ∑ i : Fin 3, discreteDirectionCoeff M x i = 0 := by
  unfold discreteDirectionCoeff
  simp [Fin.sum_univ_three, div_eq_mul_inv]
  field_simp [hx]
  ring

lemma hasDerivAt_shift_rpow (R p : ℝ) (hR : 0 < R) (s : ℝ) (hs : -R < s) :
    HasDerivAt (fun t : ℝ => (R + t) ^ p) (p * (R + s) ^ (p - 1)) s := by
  have hpos : 0 < R + s := by linarith
  have hp : HasDerivAt (fun y : ℝ => y ^ p) (p * (R + s) ^ (p - 1)) (R + s) :=
    Real.hasDerivAt_rpow_const (x := R + s) (p := p) (Or.inl (ne_of_gt hpos))
  have hx : HasDerivAt (fun t : ℝ => R + t) 1 s := by
    simpa using (hasDerivAt_id s).const_add R
  have hcomp := hp.comp s hx
  simpa [Function.comp_def, mul_one] using hcomp

lemma iteratedDeriv_shift_rpow_zero (R p : ℝ) (hR : 0 < R) :
    iteratedDeriv 0 (fun s : ℝ => (R + s) ^ p) 0 = R ^ p := by
  simp

lemma iteratedDeriv_one_shift_rpow (R p : ℝ) (hR : 0 < R) :
    iteratedDeriv 1 (fun s : ℝ => (R + s) ^ p) 0 = p * R ^ (p - 1) := by
  rw [iteratedDeriv_one]
  have h := (hasDerivAt_shift_rpow R p hR 0 (by linarith)).deriv
  simpa using h

lemma eventually_deriv_shift_rpow (R p : ℝ) (hR : 0 < R) :
    (fun s : ℝ => deriv (fun t : ℝ => (R + t) ^ p) s) =ᶠ[𝓝 0]
      (fun s : ℝ => p * (R + s) ^ (p - 1)) := by
  have hmem : Set.Ioi (-R) ∈ 𝓝 (0 : ℝ) :=
    isOpen_Ioi.mem_nhds (show (-R : ℝ) < 0 by linarith)
  filter_upwards [hmem] with s hs
  exact (hasDerivAt_shift_rpow R p hR s hs).deriv

lemma iteratedDeriv_two_shift_rpow (R p : ℝ) (hR : 0 < R) :
    iteratedDeriv 2 (fun s : ℝ => (R + s) ^ p) 0 =
      p * (p - 1) * R ^ (p - 2) := by
  rw [show (2 : ℕ) = 1 + 1 by norm_num, iteratedDeriv_succ]
  -- deriv (iteratedDeriv 1 f) at 0
  have hEq := eventually_deriv_shift_rpow R p hR
  have hEq1 : (fun s : ℝ => iteratedDeriv 1 (fun t : ℝ => (R + t) ^ p) s)
      =ᶠ[𝓝 0] (fun s : ℝ => p * (R + s) ^ (p - 1)) := by
    simp_rw [iteratedDeriv_one]
    exact hEq
  have hderiv_eq : deriv (fun s : ℝ => iteratedDeriv 1 (fun t : ℝ => (R + t) ^ p) s) 0 =
      deriv (fun s : ℝ => p * (R + s) ^ (p - 1)) 0 :=
    Filter.EventuallyEq.deriv_eq hEq1
  rw [hderiv_eq]
  have hd : HasDerivAt (fun s : ℝ => p * (R + s) ^ (p - 1))
      (p * ((p - 1) * R ^ ((p - 1) - 1))) 0 := by
    have hbase := hasDerivAt_shift_rpow R (p - 1) hR 0 (by linarith)
    have h := hbase.const_mul p
    convert h using 1
    ring
  have := hd.deriv
  rw [this]
  ring



lemma taylor_shift_rpow_two (R p : ℝ) (hR : 0 < R) (s : ℝ) :
    taylorWithinEval (fun x : ℝ => (R + x) ^ p) 2 (Set.Ioi (-R)) 0 s =
      R ^ p + (p * R ^ (p - 1)) * s + (1 / 2 : ℝ) * (p * (p - 1) * R ^ (p - 2)) * s ^ 2 := by
  rw [taylor_within_apply]
  have hcont : ∀ n : ℕ, ContDiffAt ℝ (n : ℕ∞) (fun x : ℝ => (R + x) ^ p) 0 := by
    intro n
    have hpos : 0 < R + 0 := by linarith
    have hp : ContDiffAt ℝ (n : ℕ∞) (fun y : ℝ => y ^ p) (R + 0) :=
      Real.contDiffAt_rpow_const (x := R + 0) (p := p) (n := n) (Or.inl (ne_of_gt hpos))
    have hx : ContDiffAt ℝ (n : ℕ∞) (fun x : ℝ => R + x) 0 := by fun_prop
    simpa [Function.comp_def] using hp.comp 0 hx
  have h0 : iteratedDerivWithin 0 (fun x : ℝ => (R + x) ^ p) (Set.Ioi (-R)) 0 = R ^ p := by
    rw [iteratedDerivWithin_eq_iteratedDeriv isOpen_Ioi.uniqueDiffOn]
    · exact iteratedDeriv_shift_rpow_zero R p hR
    · exact hcont 0
    · show (-R : ℝ) < 0; linarith
  have h1 : iteratedDerivWithin 1 (fun x : ℝ => (R + x) ^ p) (Set.Ioi (-R)) 0 =
      p * R ^ (p - 1) := by
    rw [iteratedDerivWithin_eq_iteratedDeriv isOpen_Ioi.uniqueDiffOn]
    · exact iteratedDeriv_one_shift_rpow R p hR
    · exact hcont 1
    · show (-R : ℝ) < 0; linarith
  have h2 : iteratedDerivWithin 2 (fun x : ℝ => (R + x) ^ p) (Set.Ioi (-R)) 0 =
      p * (p - 1) * R ^ (p - 2) := by
    rw [iteratedDerivWithin_eq_iteratedDeriv isOpen_Ioi.uniqueDiffOn]
    · exact iteratedDeriv_two_shift_rpow R p hR
    · exact hcont 2
    · show (-R : ℝ) < 0; linarith
  simp [Finset.sum_range_succ, Nat.factorial, h0, h1, h2]
  ring



lemma rpow_neg_half_taylor (R : ℝ) (hR : 0 < R) :
    (fun s : ℝ => (R + s) ^ (-(1 / 2 : ℝ)) -
      (R ^ (-(1 / 2 : ℝ)) + (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) * s +
        (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * s ^ 2))
      =o[𝓝 0] (fun s : ℝ => s ^ 2) := by
  let p : ℝ := -(1 / 2 : ℝ)
  let f : ℝ → ℝ := fun s => (R + s) ^ p
  have hcd : ContDiffOn ℝ 2 f (Set.Ioi (-R)) := by
    have h1 : ContDiffOn ℝ 2 (fun s : ℝ => R + s) (Set.Ioi (-R)) := by fun_prop
    have h2 : ContDiffOn ℝ 2 (fun _ : ℝ => p) (Set.Ioi (-R)) := contDiffOn_const
    have hr := h1.rpow h2 (by
      intro s hs
      have : -R < s := hs
      linarith)
    simpa [f, p] using hr
  have h := taylor_isLittleO (f := f) (n := 2) (x₀ := 0)
    (s := Set.Ioi (-R)) (convex_Ioi (-R)) (by
      show (-R : ℝ) < 0; linarith) hcd
  have hmem : Set.Ioi (-R) ∈ 𝓝 (0 : ℝ) :=
    isOpen_Ioi.mem_nhds (show (-R : ℝ) < 0 by linarith)
  rw [nhdsWithin_eq_nhds.mpr hmem] at h
  have hval : ∀ s : ℝ, taylorWithinEval f 2 (Set.Ioi (-R)) 0 s =
      R ^ p + (p * R ^ (p - 1)) * s + (1 / 2 : ℝ) * (p * (p - 1) * R ^ (p - 2)) * s ^ 2 := by
    intro s
    simpa [f] using taylor_shift_rpow_two R p hR s
  have hp : p = -(1 / 2 : ℝ) := rfl
  have hfun : (fun x : ℝ => f x - taylorWithinEval f 2 (Set.Ioi (-R)) 0 x) =
      (fun s : ℝ => (R + s) ^ (-(1 / 2 : ℝ)) -
        (R ^ (-(1 / 2 : ℝ)) + (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) * s +
          (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * s ^ 2)) := by
    funext s
    rw [hval s]
    simp [f, hp]
    ring
  rw [hfun] at h
  simpa using h



noncomputable def taylorQ (R s : ℝ) : ℝ :=
  R ^ (-(1 / 2 : ℝ)) + (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) * s +
    (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * s ^ 2

noncomputable def taylorErr (R s : ℝ) : ℝ :=
  (R + s) ^ (-(1 / 2 : ℝ)) - taylorQ R s

lemma taylorErr_div_sq_tendsto_zero (R : ℝ) (hR : 0 < R) :
    Tendsto (fun s : ℝ => taylorErr R s / s ^ 2) (𝓝 0) (𝓝 0) := by
  have h := rpow_neg_half_taylor R hR
  simpa [taylorErr, taylorQ] using h.tendsto_div_nhds_zero

lemma taylorErr_comp_div_h2_tendsto_zero (R c : ℝ) (hR : 0 < R) :
    Tendsto (fun h : ℝ => taylorErr R (c * h + h ^ 2) / h ^ 2) (𝓝[≠] 0) (𝓝 0) := by
  have hh : Tendsto (fun h : ℝ => h) (𝓝[≠] 0) (𝓝 0) :=
    tendsto_id.mono_left nhdsWithin_le_nhds
  have hs : Tendsto (fun h : ℝ => c * h + h ^ 2) (𝓝[≠] 0) (𝓝 0) := by
    simpa using (tendsto_const_nhds.mul hh).add (hh.pow 2)
  have herr : Tendsto (fun h : ℝ => taylorErr R (c * h + h ^ 2) / (c * h + h ^ 2) ^ 2)
      (𝓝[≠] 0) (𝓝 0) := by
    exact (taylorErr_div_sq_tendsto_zero R hR).comp hs
  have hlin : Tendsto (fun h : ℝ => c + h) (𝓝[≠] 0) (𝓝 c) := by
    simpa using tendsto_const_nhds.add hh
  have hscale : Tendsto (fun h : ℝ => (c + h) ^ 2) (𝓝[≠] 0) (𝓝 (c ^ 2)) := by
    simpa using hlin.pow 2
  have hscale' : Tendsto (fun h : ℝ => (c * h + h ^ 2) ^ 2 / h ^ 2) (𝓝[≠] 0) (𝓝 (c ^ 2)) := by
    refine hscale.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with h hhne
    have hhne' : h ≠ 0 := by simpa using hhne
    field_simp [hhne']
  have hprod := herr.mul hscale'
  have hprod' : Tendsto (fun h : ℝ => (c * h + h ^ 2) ^ 2 / h ^ 2 *
      (taylorErr R (c * h + h ^ 2) / (c * h + h ^ 2) ^ 2)) (𝓝[≠] 0) (𝓝 0) := by
    simpa [mul_comm] using hprod
  refine hprod'.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with h hhne
  have hhne' : h ≠ 0 := by simpa using hhne
  by_cases hw : c * h + h ^ 2 = 0
  · simp [hw, taylorErr, taylorQ]
  · have hch : c + h ≠ 0 := by
      intro hch
      apply hw
      calc c * h + h ^ 2 = h * (c + h) := by ring
        _ = 0 := by rw [hch, mul_zero]
    field_simp [hw, hhne', hch]

lemma q_second_diff_limit (R xi : ℝ) (hR : 0 < R) :
    Tendsto (fun h : ℝ =>
      (taylorQ R (2 * xi * h + h ^ 2) + taylorQ R (-2 * xi * h + h ^ 2) -
        2 * taylorQ R 0) / h ^ 2)
      (𝓝[≠] 0) (𝓝 (2 * (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) +
        8 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * xi ^ 2)) := by
  have hh : Tendsto (fun h : ℝ => h) (𝓝[≠] 0) (𝓝 0) :=
    tendsto_id.mono_left nhdsWithin_le_nhds
  have hlim : Tendsto (fun h : ℝ =>
      2 * (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) +
        8 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * xi ^ 2 +
        2 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * h ^ 2)
      (𝓝[≠] 0)
      (𝓝 (2 * (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) +
        8 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * xi ^ 2)) := by
    have hconst : Tendsto (fun _ : ℝ =>
        2 * (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) +
          8 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * xi ^ 2) (𝓝[≠] 0)
        (𝓝 (2 * (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) +
          8 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * xi ^ 2)) := tendsto_const_nhds
    have hterm : Tendsto (fun h : ℝ =>
        2 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * h ^ 2) (𝓝[≠] 0) (𝓝 0) := by
      have h2 := (hh.pow 2).const_mul (2 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)))
      simpa using h2
    simpa using hconst.add hterm
  refine hlim.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with h hhne
  have hhne' : h ≠ 0 := by simpa using hhne
  unfold taylorQ
  field_simp [hhne']
  ring

lemma directional_second_diff_tendsto (M R xi : ℝ) (hR : 0 < R) :
    Tendsto (fun h : ℝ =>
      (M / 2) * (((R + (2 * xi * h + h ^ 2)) ^ (-(1 / 2 : ℝ))) +
        ((R + (-2 * xi * h + h ^ 2)) ^ (-(1 / 2 : ℝ))) -
        2 * R ^ (-(1 / 2 : ℝ))) / h ^ 2)
      (𝓝[≠] 0) (𝓝 ((M / 2) * (3 * xi ^ 2 - R) / R ^ (5 / 2 : ℝ))) := by
  have herr_plus := taylorErr_comp_div_h2_tendsto_zero R (2 * xi) hR
  have herr_minus := taylorErr_comp_div_h2_tendsto_zero R (-2 * xi) hR
  have hq := q_second_diff_limit R xi hR
  have hsum := (herr_plus.add herr_minus).add hq
  have hkey : (fun h : ℝ =>
      ((R + (2 * xi * h + h ^ 2)) ^ (-(1 / 2 : ℝ)) +
        (R + (-2 * xi * h + h ^ 2)) ^ (-(1 / 2 : ℝ)) -
        2 * R ^ (-(1 / 2 : ℝ))) / h ^ 2) =
      fun h : ℝ =>
        taylorErr R (2 * xi * h + h ^ 2) / h ^ 2 +
        taylorErr R (-2 * xi * h + h ^ 2) / h ^ 2 +
        (taylorQ R (2 * xi * h + h ^ 2) + taylorQ R (-2 * xi * h + h ^ 2) -
          2 * taylorQ R 0) / h ^ 2 := by
    funext h
    simp [taylorErr, taylorQ]
    ring
  have hsum' : Tendsto (fun h : ℝ =>
      ((R + (2 * xi * h + h ^ 2)) ^ (-(1 / 2 : ℝ)) +
        (R + (-2 * xi * h + h ^ 2)) ^ (-(1 / 2 : ℝ)) -
        2 * R ^ (-(1 / 2 : ℝ))) / h ^ 2) (𝓝[≠] 0)
      (𝓝 (2 * (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) +
        8 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * xi ^ 2)) := by
    rw [hkey]
    simpa using hsum
  have hlim_eq : 2 * (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) +
      8 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * xi ^ 2 =
      (3 * xi ^ 2 - R) / R ^ (5 / 2 : ℝ) := by
    have hpos : 0 < R := hR
    rw [Real.rpow_neg (le_of_lt hpos) (3 / 2 : ℝ), Real.rpow_neg (le_of_lt hpos) (5 / 2 : ℝ)]
    field_simp [ne_of_gt hpos]
    have hpow : R ^ (5 / 2 : ℝ) = R ^ (3 / 2 : ℝ) * R := by
      calc R ^ (5 / 2 : ℝ) = R ^ ((3 / 2 : ℝ) + 1) := by norm_num
        _ = R ^ (3 / 2 : ℝ) * R ^ (1 : ℝ) := by rw [Real.rpow_add hpos]
        _ = R ^ (3 / 2 : ℝ) * R := by rw [Real.rpow_one]
    rw [hpow]
    ring
  have hscaled := hsum'.const_mul (M / 2)
  have hcongr : (fun h : ℝ => (M / 2) *
      ((R + (2 * xi * h + h ^ 2)) ^ (-(1 / 2 : ℝ)) +
        (R + (-2 * xi * h + h ^ 2)) ^ (-(1 / 2 : ℝ)) -
        2 * R ^ (-(1 / 2 : ℝ))) / h ^ 2) =
      fun h : ℝ => (M / 2) *
      (((R + (2 * xi * h + h ^ 2)) ^ (-(1 / 2 : ℝ)) +
        (R + (-2 * xi * h + h ^ 2)) ^ (-(1 / 2 : ℝ)) -
        2 * R ^ (-(1 / 2 : ℝ))) / h ^ 2) := by
    funext h; ring
  rw [hcongr]
  have hfinal := hscaled.congr' (by
    filter_upwards with h
    rfl)
  -- hscaled has limit (M/2)*((3xi^2-R)/R^(5/2)) after rewriting hlim_eq
  have hlim2 : (M / 2) * (2 * (-(1 / 2 : ℝ) * R ^ (-(3 / 2 : ℝ))) +
      8 * (3 / 8 : ℝ) * R ^ (-(5 / 2 : ℝ)) * xi ^ 2) =
      (M / 2) * (3 * xi ^ 2 - R) / R ^ (5 / 2 : ℝ) := by
    rw [hlim_eq]
    ring
  rw [hlim2] at hscaled
  exact hscaled


#print axioms bianchiILagrangian_hasDerivAt_b
#print axioms bianchiILagrangian_hasDerivAt_v
lemma normSq3_pos_of_ne_zero {x : Fin 3 → ℝ} (hx : x ≠ 0) : 0 < normSq3 x := by
  have hnonneg : 0 ≤ normSq3 x := normSq3_nonneg x
  rcases lt_or_eq_of_le hnonneg with h | h
  · exact h
  · exfalso
    apply hx
    have hsum : x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 = 0 := by
      simpa [normSq3] using h.symm
    have h0 : x 0 = 0 := by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)]
    have h1 : x 1 = 0 := by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)]
    have h2 : x 2 = 0 := by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)]
    funext i
    fin_cases i <;> assumption

lemma normSq3_update_plus (x : Fin 3 → ℝ) (i : Fin 3) (h : ℝ) :
    normSq3 (Function.update x i (x i + h)) =
      normSq3 x + 2 * x i * h + h ^ 2 := by
  fin_cases i <;> simp [normSq3, Fin.sum_univ_three, Function.update] <;> ring

lemma normSq3_update_minus (x : Fin 3 → ℝ) (i : Fin 3) (h : ℝ) :
    normSq3 (Function.update x i (x i - h)) =
      normSq3 x - 2 * x i * h + h ^ 2 := by
  fin_cases i <;> simp [normSq3, Fin.sum_univ_three, Function.update] <;> ring

lemma normSq3_eq_sum (x : Fin 3 → ℝ) :
    normSq3 x = ∑ k : Fin 3, x k ^ 2 := by
  simp [normSq3, Fin.sum_univ_three]

lemma euclidNorm3_eq_sqrt_normSq3 (x : Fin 3 → ℝ) :
    euclidNorm3 x = Real.sqrt (normSq3 x) := by
  unfold euclidNorm3 normSq3
  congr 1
  simp [Fin.sum_univ_three]

lemma div_sqrt_eq_rpow (M A : ℝ) (hA : 0 < A) :
    M / (2 * Real.sqrt A) = (M / 2) * A ^ (-(1 / 2 : ℝ)) := by
  have hsqrt : Real.sqrt A = A ^ (1 / 2 : ℝ) := Real.sqrt_eq_rpow A
  have hneg : A ^ (-(1 / 2 : ℝ)) = (A ^ (1 / 2 : ℝ))⁻¹ :=
    Real.rpow_neg (le_of_lt hA) (1 / 2 : ℝ)
  rw [hsqrt, hneg]
  field_simp [ne_of_gt (Real.rpow_pos_of_pos hA (1 / 2 : ℝ))]

lemma eventually_pos_shift (R c : ℝ) (hR : 0 < R) :
    ∀ᶠ h in 𝓝[≠] 0, 0 < R + 2 * c * h + h ^ 2 := by
  have hid : Tendsto (fun h : ℝ => h) (𝓝 0) (𝓝 0) := tendsto_id
  have hlin : Tendsto (fun h : ℝ => R + 2 * c * h) (𝓝 0) (𝓝 R) := by
    simpa using tendsto_const_nhds.add (tendsto_const_nhds.mul hid)
  have hquad : Tendsto (fun h : ℝ => h ^ 2) (𝓝 0) (𝓝 0) := by
    simpa using hid.pow 2
  have hlim0 : Tendsto (fun h : ℝ => R + 2 * c * h + h ^ 2) (𝓝 0) (𝓝 R) := by
    simpa [add_assoc] using hlin.add hquad
  have hlim : Tendsto (fun h : ℝ => R + 2 * c * h + h ^ 2) (𝓝[≠] 0) (𝓝 R) :=
    hlim0.mono_left nhdsWithin_le_nhds
  exact hlim.eventually (isOpen_Ioi.mem_nhds hR)

theorem discrete_harmonic_bridge_tendsto (M : ℝ) {x : Fin 3 → ℝ} (hx : x ≠ 0) :
    Tendsto (fun h : ℝ => discreteSchwLaplacian M h x) (𝓝[≠] 0) (𝓝 0) := by
  let R : ℝ := normSq3 x
  have hR : 0 < R := by simpa [R] using normSq3_pos_of_ne_zero hx
  let D : Fin 3 → ℝ → ℝ := fun i h =>
    (M / 2) * (((R + (2 * (x i) * h + h ^ 2)) ^ (-(1 / 2 : ℝ))) +
      ((R + (-2 * (x i) * h + h ^ 2)) ^ (-(1 / 2 : ℝ))) -
      2 * R ^ (-(1 / 2 : ℝ))) / h ^ 2
  have hterm : ∀ i : Fin 3,
      Tendsto (fun h : ℝ => D i h)
        (𝓝[≠] 0) (𝓝 (discreteDirectionCoeff M x i)) := by
    intro i
    have h := directional_second_diff_tendsto M R (x i) hR
    have h' : Tendsto (fun h : ℝ => D i h)
        (𝓝[≠] 0) (𝓝 ((M / 2) * (3 * (x i) ^ 2 - R) / R ^ (5 / 2 : ℝ))) := by
      simpa [D] using h
    have heq : (M / 2) * (3 * (x i) ^ 2 - R) / R ^ (5 / 2 : ℝ) =
        discreteDirectionCoeff M x i := by
      simp [discreteDirectionCoeff, R, normSq3, Fin.sum_univ_three]
    simpa [heq] using h'
  have hsum := ((hterm 0).add (hterm 1)).add (hterm 2)
  have hsum' : Tendsto (fun h : ℝ => ∑ i : Fin 3, D i h)
      (𝓝[≠] 0) (𝓝 (∑ i : Fin 3, discreteDirectionCoeff M x i)) := by
    simpa [Fin.sum_univ_three] using hsum
  have hRsum : 0 < ∑ k : Fin 3, x k ^ 2 := by
    rw [← normSq3_eq_sum]
    simpa [R] using hR
  have hsum_limit : (∑ i : Fin 3, discreteDirectionCoeff M x i) = 0 :=
    discrete_harmonic_bridge_second_order M x (ne_of_gt hRsum)
  have hsum0 := hsum'.congr' (by
    filter_upwards with h
    rfl)
  -- eventually rewrite discreteSchwLaplacian as sum of hterm expressions
  have hplus : ∀ i : Fin 3, ∀ᶠ h in 𝓝[≠] 0, 0 < R + 2 * x i * h + h ^ 2 := fun i =>
    eventually_pos_shift R (x i) hR
  have hminus : ∀ i : Fin 3, ∀ᶠ h in 𝓝[≠] 0, 0 < R - 2 * x i * h + h ^ 2 := by
    intro i
    have h := eventually_pos_shift R (-x i) hR
    simpa [sub_eq_add_neg, mul_neg] using h
  have hp0 := hplus 0; have hp1 := hplus 1; have hp2 := hplus 2
  have hm0 := hminus 0; have hm1 := hminus 1; have hm2 := hminus 2
  have hevent : ∀ᶠ h in 𝓝[≠] 0, discreteSchwLaplacian M h x =
      ∑ i : Fin 3, D i h := by
    filter_upwards [hp0, hp1, hp2, hm0, hm1, hm2] with h hp0 hp1 hp2 hm0 hm1 hm2
    unfold discreteSchwLaplacian
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    have hposPlus : 0 < normSq3 (Function.update x i (x i + h)) := by
      rw [normSq3_update_plus]
      fin_cases i <;> simp_all [R]
    have hposMinus : 0 < normSq3 (Function.update x i (x i - h)) := by
      rw [normSq3_update_minus]
      fin_cases i <;> simp_all [R]
    have hposX : 0 < normSq3 x := by simpa [R] using hR
    rw [euclidNorm3_eq_sqrt_normSq3, euclidNorm3_eq_sqrt_normSq3,
      euclidNorm3_eq_sqrt_normSq3]
    rw [normSq3_update_plus, normSq3_update_minus]
    have hpA : 0 < normSq3 x + 2 * x i * h + h ^ 2 := by
      simpa [normSq3_update_plus] using hposPlus
    have hmA : 0 < normSq3 x - 2 * x i * h + h ^ 2 := by
      simpa [normSq3_update_minus] using hposMinus
    rw [div_sqrt_eq_rpow M (normSq3 x + 2 * x i * h + h ^ 2) hpA,
      div_sqrt_eq_rpow M (normSq3 x - 2 * x i * h + h ^ 2) hmA,
      div_sqrt_eq_rpow M (normSq3 x) hposX]
    simp [D, R]
    ring
  have hfinal := hsum0.congr' (by
    filter_upwards [hevent] with h hh
    exact hh.symm)
  simpa [hsum_limit] using hfinal


#print axioms discrete_harmonic_bridge_tendsto
#print axioms discrete_harmonic_bridge_second_order
#print axioms bowenYorkK_symmetric
#print axioms bowenYorkK_traceless
#print axioms bowenYorkK_divergence_free
#print axioms bianchiI_kasner_constraint
#print axioms bianchiI_EL_iff_residual
#print axioms bianchiI_shear_evolution_from_euler_lagrange
#print axioms R_E5_preserves_hexNorm
#print axioms R_E5_orbit_eq_basalSeed
#print axioms abMesh_63_screw_closure
#print axioms abMesh_e4_preserves_A_layer
#print axioms E5_mode_selection_mod6
#print axioms E4_mode_selection_mod3
#print axioms signed_winding_dipole_limit
#print axioms routing_budget_eq_tick
#print axioms ep_mpl_star_flux_relation
#print axioms mitosisVolume_pos
#print axioms mitosis_iterated_halts
#print axioms mitosis_iterated_speed_floor

end WavetimeP2
