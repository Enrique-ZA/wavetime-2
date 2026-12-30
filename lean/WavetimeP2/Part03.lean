import Mathlib

namespace WavetimeP2
open Filter Topology
open scoped BigOperators

/-! ## Relative-tick cochain and transport cocycle -/

/-- Vertex 0-cochain differential `(d₀ n)(p,q) = n(q) - n(p)`. -/
def relativeTickCochain {P : Type*} (n : P → ℝ) (p q : P) : ℝ := n q - n p

/-- Transport weight `W_z(p,q) = exp(-z (d₀ n)(p,q))`. -/
noncomputable def relativeTickTransport {P : Type*} (z : ℝ) (n : P → ℝ) (p q : P) : ℝ :=
  Real.exp (-z * relativeTickCochain n p q)

theorem relativeTickCochain_invariant_shift {P : Type*} (n : P → ℝ) (C : ℝ) (p q : P) :
    relativeTickCochain (fun x => n x + C) p q = relativeTickCochain n p q := by
  unfold relativeTickCochain
  ring

theorem relativeTickCochain_antisymm {P : Type*} (n : P → ℝ) (p q : P) :
    relativeTickCochain n p q = -relativeTickCochain n q p := by
  unfold relativeTickCochain
  ring

theorem relativeTickTransport_cocycle {P : Type*} (z : ℝ) (n : P → ℝ) (p q r : P) :
    relativeTickTransport z n p q * relativeTickTransport z n q r =
      relativeTickTransport z n p r := by
  unfold relativeTickTransport relativeTickCochain
  rw [← Real.exp_add]
  congr 1
  ring

theorem relativeTickTransport_antisymm {P : Type*} (z : ℝ) (n : P → ℝ) (p q : P) :
    relativeTickTransport z n p q * relativeTickTransport z n q p = 1 := by
  rw [relativeTickTransport_cocycle]
  unfold relativeTickTransport relativeTickCochain
  simp

theorem relativeTickTransport_cycle_trivial {P : Type*} (z : ℝ) (n : P → ℝ) (p q r : P) :
    relativeTickTransport z n p q * relativeTickTransport z n q r *
      relativeTickTransport z n r p = 1 := by
  rw [relativeTickTransport_cocycle, relativeTickTransport_antisymm]

theorem relativeTickTransport_self {P : Type*} (z : ℝ) (n : P → ℝ) (p : P) :
    relativeTickTransport z n p p = 1 := by
  unfold relativeTickTransport relativeTickCochain
  simp

/-! ## Exact ball-volume defect on round `S³` and `H³` -/

noncomputable def ballVolS3 (a r : ℝ) : ℝ :=
  2 * Real.pi * a ^ 3 * (r / a - (1 / 2) * Real.sin (2 * r / a))

noncomputable def ballVolH3 (a r : ℝ) : ℝ :=
  2 * Real.pi * a ^ 3 * ((1 / 2) * Real.sinh (2 * r / a) - r / a)

private lemma sin_taylor_littleO :
    (fun y : ℝ => Real.sin y - (y - y ^ 3 / 6 + y ^ 5 / 120))
      =o[𝓝 0] (fun y : ℝ => y ^ 6) := by
  have h := taylor_isLittleO_univ (x₀ := 0) (n := 6) (f := Real.sin) (by exact Real.contDiff_sin)
  convert h using 1
  · ext x
    rw [taylor_within_apply]
    simp only [iteratedDerivWithin_univ]
    simp [Finset.sum_range_succ, Nat.factorial]
    norm_num
    ring
  · ext x
    simp

private lemma sinh_taylor_littleO :
    (fun y : ℝ => Real.sinh y - (y + y ^ 3 / 6 + y ^ 5 / 120))
      =o[𝓝 0] (fun y : ℝ => y ^ 6) := by
  have h := taylor_isLittleO_univ (x₀ := 0) (n := 6) (f := Real.sinh) (by exact Real.contDiff_sinh)
  convert h using 1
  · ext x
    rw [taylor_within_apply]
    simp only [iteratedDerivWithin_univ]
    simp [Finset.sum_range_succ, Nat.factorial]
    norm_num
    ring
  · ext x
    simp

private lemma tendsto_error_div_x5 {f : ℝ → ℝ} (h : f =o[𝓝 0] fun x : ℝ => x ^ 6) :
    Tendsto (fun x : ℝ => f x / x ^ 5) (𝓝[>] 0) (𝓝 0) := by
  have h6 : Tendsto (fun x : ℝ => f x / x ^ 6) (𝓝 0) (𝓝 0) :=
    h.tendsto_div_nhds_zero
  have hx : Tendsto (fun x : ℝ => x) (𝓝[>] 0) (𝓝 0) :=
    tendsto_nhds_of_tendsto_nhdsWithin (Filter.tendsto_id'.mpr le_rfl)
  have hmul : Tendsto (fun x : ℝ => (f x / x ^ 6) * x) (𝓝[>] 0) (𝓝 0) := by
    have h6' := h6.mono_left (nhdsWithin_le_nhds (s := Set.Ioi 0))
    simpa using h6'.mul hx
  refine hmul.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hxpos
  have hx0 : x ≠ 0 := by simpa using hxpos.ne'
  field_simp [hx0]

private lemma tendsto_fracS3 :
    Tendsto (fun x : ℝ => (x ^ 3 - (3 / 2) * x + (3 / 4) * Real.sin (2 * x)) / x ^ 5)
      (𝓝[>] 0) (𝓝 (1 / 5)) := by
  let f : ℝ → ℝ := fun y => Real.sin y - (y - y ^ 3 / 6 + y ^ 5 / 120)
  have hf5 : Tendsto (fun y : ℝ => f y / y ^ 5) (𝓝[>] 0) (𝓝 0) :=
    tendsto_error_div_x5 sin_taylor_littleO
  have hmul : Tendsto (fun x : ℝ => 2 * x) (𝓝[>] 0) (𝓝[>] 0) := by
    rw [tendsto_nhdsWithin_iff]
    constructor
    · have hid : Tendsto (fun x : ℝ => x) (𝓝[>] 0) (𝓝 0) :=
        tendsto_nhds_of_tendsto_nhdsWithin (Filter.tendsto_id'.mpr le_rfl)
      simpa using hid.const_mul (2 : ℝ)
    · filter_upwards [self_mem_nhdsWithin] with x hx
      have hxpos : 0 < x := by simpa using hx
      change 0 < 2 * x
      positivity
  have hcomp := hf5.comp hmul
  have hcomp' : Tendsto (fun x : ℝ => f (2 * x) / x ^ 5) (𝓝[>] 0) (𝓝 0) := by
    have h32 : Tendsto (fun x : ℝ => (32 : ℝ) * (f (2 * x) / (2 * x) ^ 5))
        (𝓝[>] 0) (𝓝 0) := by
      simpa using hcomp.const_mul (32 : ℝ)
    refine h32.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with x hx
    have hx0 : x ≠ 0 := by simpa using hx.ne'
    field_simp [hx0]
    ring
  have hfrac : Tendsto
      (fun x : ℝ => (1 / 5 : ℝ) + (3 / 4) * (f (2 * x) / x ^ 5))
      (𝓝[>] 0) (𝓝 (1 / 5)) := by
    have h := (hcomp'.const_mul (3 / 4 : ℝ)).const_add (1 / 5)
    simpa using h
  refine hfrac.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hx0 : x ≠ 0 := by simpa using hx.ne'
  unfold f
  field_simp [hx0]
  ring

private lemma tendsto_fracH3 :
    Tendsto (fun x : ℝ => (x ^ 3 + (3 / 2) * x - (3 / 4) * Real.sinh (2 * x)) / x ^ 5)
      (𝓝[>] 0) (𝓝 (-1 / 5)) := by
  let f : ℝ → ℝ := fun y => Real.sinh y - (y + y ^ 3 / 6 + y ^ 5 / 120)
  have hf5 : Tendsto (fun y : ℝ => f y / y ^ 5) (𝓝[>] 0) (𝓝 0) :=
    tendsto_error_div_x5 sinh_taylor_littleO
  have hmul : Tendsto (fun x : ℝ => 2 * x) (𝓝[>] 0) (𝓝[>] 0) := by
    rw [tendsto_nhdsWithin_iff]
    constructor
    · have hid : Tendsto (fun x : ℝ => x) (𝓝[>] 0) (𝓝 0) :=
        tendsto_nhds_of_tendsto_nhdsWithin (Filter.tendsto_id'.mpr le_rfl)
      simpa using hid.const_mul (2 : ℝ)
    · filter_upwards [self_mem_nhdsWithin] with x hx
      have hxpos : 0 < x := by simpa using hx
      change 0 < 2 * x
      positivity
  have hcomp := hf5.comp hmul
  have hcomp' : Tendsto (fun x : ℝ => f (2 * x) / x ^ 5) (𝓝[>] 0) (𝓝 0) := by
    have h32 : Tendsto (fun x : ℝ => (32 : ℝ) * (f (2 * x) / (2 * x) ^ 5))
        (𝓝[>] 0) (𝓝 0) := by
      simpa using hcomp.const_mul (32 : ℝ)
    refine h32.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with x hx
    have hx0 : x ≠ 0 := by simpa using hx.ne'
    field_simp [hx0]
    ring
  have hfrac : Tendsto
      (fun x : ℝ => (-1 / 5 : ℝ) - (3 / 4) * (f (2 * x) / x ^ 5))
      (𝓝[>] 0) (𝓝 (-1 / 5)) := by
    have hmul3 : Tendsto (fun x : ℝ => (3 / 4 : ℝ) * (f (2 * x) / x ^ 5))
        (𝓝[>] 0) (𝓝 0) := by
      simpa using hcomp'.const_mul (3 / 4 : ℝ)
    have hconst : Tendsto (fun _ : ℝ => (-1 / 5 : ℝ)) (𝓝[>] 0) (𝓝 (-1 / 5)) :=
      tendsto_const_nhds
    have h2 := hconst.sub hmul3
    simpa using h2
  refine hfrac.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hx0 : x ≠ 0 := by simpa using hx.ne'
  unfold f
  field_simp [hx0]
  ring


private lemma tendsto_div_pos_nhdsGT_zero {c : ℝ} (hc : 0 < c) :
    Tendsto (fun r : ℝ => r / c) (𝓝[>] 0) (𝓝[>] 0) := by
  rw [tendsto_nhdsWithin_iff]
  constructor
  · have hid : Tendsto (fun r : ℝ => r) (𝓝[>] 0) (𝓝 0) :=
      tendsto_nhds_of_tendsto_nhdsWithin (Filter.tendsto_id'.mpr le_rfl)
    simpa using hid.div_const c
  · filter_upwards [self_mem_nhdsWithin] with r hr
    have hrpos : 0 < r := by simpa using hr
    exact div_pos hrpos hc

theorem ballVolume_S3_ricciScalar_defect {a : ℝ} (ha : 0 < a) :
    Tendsto (fun r : ℝ => (1 - ballVolS3 a r / ((4 / 3) * Real.pi * r ^ 3)) / r ^ 2)
      (𝓝[>] 0) (𝓝 ((6 / a ^ 2) / 30)) := by
  have hcomp := tendsto_fracS3.comp (tendsto_div_pos_nhdsGT_zero ha)
  have hscale := hcomp.div_const (a ^ 2)
  -- replace auxiliary limit function with the exact volume-defect quotient
  have hlim : Tendsto
      (fun r : ℝ => (1 - ballVolS3 a r / ((4 / 3) * Real.pi * r ^ 3)) / r ^ 2)
      (𝓝[>] 0) (𝓝 ((1 / 5) / a ^ 2)) := by
    refine hscale.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with r hr
    have hrpos : 0 < r := by simpa using hr
    have ha0 : a ≠ 0 := ne_of_gt ha
    unfold ballVolS3
    simp only [Function.comp_def]
    ring_nf
    field_simp [ha0, hrpos.ne']
    ring
  convert hlim using 1
  field_simp [ne_of_gt ha]
  ring

theorem ballVolume_H3_ricciScalar_defect {a : ℝ} (ha : 0 < a) :
    Tendsto (fun r : ℝ => (1 - ballVolH3 a r / ((4 / 3) * Real.pi * r ^ 3)) / r ^ 2)
      (𝓝[>] 0) (𝓝 ((-6 / a ^ 2) / 30)) := by
  have hcomp := tendsto_fracH3.comp (tendsto_div_pos_nhdsGT_zero ha)
  have hscale := hcomp.div_const (a ^ 2)
  have hlim : Tendsto
      (fun r : ℝ => (1 - ballVolH3 a r / ((4 / 3) * Real.pi * r ^ 3)) / r ^ 2)
      (𝓝[>] 0) (𝓝 ((-1 / 5) / a ^ 2)) := by
    refine hscale.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with r hr
    have hrpos : 0 < r := by simpa using hr
    have ha0 : a ≠ 0 := ne_of_gt ha
    unfold ballVolH3
    simp only [Function.comp_def]
    ring_nf
    field_simp [ha0, hrpos.ne']
    ring
  convert hlim using 1
  field_simp [ne_of_gt ha]
  ring



/-! ## Multicomponent weave-cell modes -/

def kronecker3 (i j : Fin 3) : ℝ := if i = j then 1 else 0

noncomputable def trace3 (M : Fin 3 → Fin 3 → ℝ) : ℝ := M 0 0 + M 1 1 + M 2 2

noncomputable def tracelessPart (M : Fin 3 → Fin 3 → ℝ) (i j : Fin 3) : ℝ :=
  M i j - (trace3 M / 3) * kronecker3 i j

theorem symmetric_trace_traceless_decomp (M : Fin 3 → Fin 3 → ℝ) :
    (∀ i j, M i j = (trace3 M / 3) * kronecker3 i j + tracelessPart M i j) ∧
      (∑ i : Fin 3, tracelessPart M i i = 0) := by
  constructor
  · intro i j
    unfold tracelessPart
    ring
  · unfold tracelessPart trace3 kronecker3
    simp [Fin.sum_univ_three]
    ring

/-- Explicit six-element basis for symmetric `3 × 3` matrices: three diagonal
entries and three off-diagonal symmetric pairs. -/
noncomputable def symmetric3Basis (k : Fin 6) : Fin 3 → Fin 3 → ℝ :=
  fun i j =>
    match k.val with
    | 0 => if i = 0 ∧ j = 0 then 1 else 0
    | 1 => if i = 1 ∧ j = 1 then 1 else 0
    | 2 => if i = 2 ∧ j = 2 then 1 else 0
    | 3 => if (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) then 1 else 0
    | 4 => if (i = 0 ∧ j = 2) ∨ (i = 2 ∧ j = 0) then 1 else 0
    | _ => if (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 1) then 1 else 0

theorem symmetric3Basis_linearIndependent : LinearIndependent ℝ symmetric3Basis := by
  rw [Fintype.linearIndependent_iff]
  intro g hg k
  have h00 := congr_fun (congr_fun hg 0) 0
  have h11 := congr_fun (congr_fun hg 1) 1
  have h22 := congr_fun (congr_fun hg 2) 2
  have h01 := congr_fun (congr_fun hg 0) 1
  have h02 := congr_fun (congr_fun hg 0) 2
  have h12 := congr_fun (congr_fun hg 1) 2
  fin_cases k
  · simpa [symmetric3Basis, Fin.sum_univ_succ] using h00
  · simpa [symmetric3Basis, Fin.sum_univ_succ] using h11
  · simpa [symmetric3Basis, Fin.sum_univ_succ] using h22
  · simpa [symmetric3Basis, Fin.sum_univ_succ] using h01
  · simpa [symmetric3Basis, Fin.sum_univ_succ] using h02
  · simpa [symmetric3Basis, Fin.sum_univ_succ] using h12

theorem symmetric3Basis_span (M : Fin 3 → Fin 3 → ℝ)
    (hM : ∀ i j, M i j = M j i) :
    ∃ c : Fin 6 → ℝ, ∀ i j, M i j = ∑ k : Fin 6, c k * symmetric3Basis k i j := by
  let c : Fin 6 → ℝ := fun k =>
    match k.val with
    | 0 => M 0 0
    | 1 => M 1 1
    | 2 => M 2 2
    | 3 => M 0 1
    | 4 => M 0 2
    | _ => M 1 2
  refine ⟨c, ?_⟩
  intro i j
  fin_cases i <;> fin_cases j <;> simp [c, symmetric3Basis, Fin.sum_univ_succ]
  all_goals first
    | exact hM 2 0
    | exact hM 2 1
    | exact hM 1 0
    | ring

/-- Coordinate basis for the `1 + 3 + 1 + 5 = 10` ADM mode counting. -/
noncomputable def weaveCellModeBasis (k : Fin 10) : Fin 10 → ℝ := Pi.single k 1

/-- Cubic-star contact directions `±eᵢ`. -/
def cubicStarContact : Fin 6 → Fin 3 → ℝ :=
  fun k i =>
    if k = 0 ∧ i = 0 then 1 else if k = 1 ∧ i = 0 then -1
    else if k = 2 ∧ i = 1 then 1 else if k = 3 ∧ i = 1 then -1
    else if k = 4 ∧ i = 2 then 1 else if k = 5 ∧ i = 2 then -1 else 0

/-- The exact twelve unit-neighbour contact vectors of the close-packed AB
hexagonal mesh from Nelson, *Dimensionless Invariants and Convergence on a
Close-Packed Hexagonal Mesh*, §3.1: six basal vectors plus three in each
adjacent layer. Coordinates lie in `Q(√2, √3)`. -/
noncomputable def hexStarContact : Fin 12 → Fin 3 → ℝ :=
  fun k i =>
    match k.val with
    | 0 => if i = 0 then 1 else 0
    | 1 => if i = 0 then 1 / 2 else if i = 1 then Real.sqrt 3 / 2 else 0
    | 2 => if i = 0 then -1 / 2 else if i = 1 then Real.sqrt 3 / 2 else 0
    | 3 => if i = 0 then -1 else 0
    | 4 => if i = 0 then -1 / 2 else if i = 1 then -Real.sqrt 3 / 2 else 0
    | 5 => if i = 0 then 1 / 2 else if i = 1 then -Real.sqrt 3 / 2 else 0
    | 6 => if i = 0 then 1 / 2 else if i = 1 then Real.sqrt 3 / 6
      else if i = 2 then Real.sqrt 6 / 3 else 0
    | 7 => if i = 0 then -1 / 2 else if i = 1 then Real.sqrt 3 / 6
      else if i = 2 then Real.sqrt 6 / 3 else 0
    | 8 => if i = 1 then -Real.sqrt 3 / 3 else if i = 2 then Real.sqrt 6 / 3 else 0
    | 9 => if i = 0 then 1 / 2 else if i = 1 then Real.sqrt 3 / 6
      else if i = 2 then -Real.sqrt 6 / 3 else 0
    | 10 => if i = 0 then -1 / 2 else if i = 1 then Real.sqrt 3 / 6
      else if i = 2 then -Real.sqrt 6 / 3 else 0
    | _ => if i = 1 then -Real.sqrt 3 / 3 else if i = 2 then -Real.sqrt 6 / 3 else 0

lemma sqrt3_sq : (Real.sqrt 3) ^ 2 = (3 : ℝ) := by
  rw [Real.sq_sqrt (by norm_num)]

lemma sqrt6_sq : (Real.sqrt 6) ^ 2 = (6 : ℝ) := by
  rw [Real.sq_sqrt (by norm_num)]

lemma cubicStarContact_sum_zero (i : Fin 3) :
    ∑ k : Fin 6, cubicStarContact k i = 0 := by
  fin_cases i <;> norm_num [cubicStarContact, Fin.sum_univ_succ]

lemma cubicStarContact_second_moment (i j : Fin 3) :
    ∑ k : Fin 6, cubicStarContact k i * cubicStarContact k j =
      2 * kronecker3 i j := by
  fin_cases i <;> fin_cases j <;>
    norm_num [cubicStarContact, kronecker3, Fin.sum_univ_succ]

lemma hexStarContact_sum_zero (i : Fin 3) :
    ∑ k : Fin 12, hexStarContact k i = 0 := by
  fin_cases i <;> simp [hexStarContact, Fin.sum_univ_succ] <;> ring_nf

lemma hexStarContact_second_moment (i j : Fin 3) :
    ∑ k : Fin 12, hexStarContact k i * hexStarContact k j =
      4 * kronecker3 i j := by
  fin_cases i <;> fin_cases j <;>
    simp [hexStarContact, kronecker3, Fin.sum_univ_succ] <;> ring_nf <;>
    simp [sqrt3_sq, sqrt6_sq] <;> norm_num

/-- The cubic-star and exact AB close-packed contact shells carry isotropic second
moments, with trace weights `2` and `4`; together with the trace/traceless
decomposition and the explicit six-dimensional symmetric basis this counts
`1 + 3 + 1 + 5 = 10` independent ADM modes. -/
theorem weaveCell_multipole_10modes :
    (∀ M : Fin 3 → Fin 3 → ℝ,
      (∀ i j, M i j = (trace3 M / 3) * kronecker3 i j + tracelessPart M i j) ∧
        (∑ i : Fin 3, tracelessPart M i i = 0)) ∧
      LinearIndependent ℝ symmetric3Basis ∧
      LinearIndependent ℝ weaveCellModeBasis ∧
      (∀ i : Fin 3, ∑ k : Fin 6, cubicStarContact k i = 0) ∧
      (∀ i : Fin 3, ∑ k : Fin 12, hexStarContact k i = 0) ∧
      (∀ i j : Fin 3,
        ∑ k : Fin 6, cubicStarContact k i * cubicStarContact k j =
          2 * kronecker3 i j) ∧
      (∀ i j : Fin 3,
        ∑ k : Fin 12, hexStarContact k i * hexStarContact k j =
          4 * kronecker3 i j) := by
  refine ⟨symmetric_trace_traceless_decomp, symmetric3Basis_linearIndependent, ?_, ?_, ?_, ?_, ?_⟩
  · rw [Fintype.linearIndependent_iff]
    intro g hg k
    have hk := congr_fun hg k
    simpa [weaveCellModeBasis, Pi.single_apply, Finset.sum_apply, mul_comm] using hk
  · exact cubicStarContact_sum_zero
  · exact hexStarContact_sum_zero
  · exact cubicStarContact_second_moment
  · exact hexStarContact_second_moment

/-! ## Ollivier–Ricci signed examples -/

/-- A finite coupling of probability measures on a finite vertex type. -/
structure FiniteCoupling {V : Type*} [Fintype V] (μ ν : V → ℝ)
    (π : V → V → ℝ) : Prop where
  left : ∀ p, ∑ q, π p q = μ p
  right : ∀ q, ∑ p, π p q = ν q
  nonneg : ∀ p q, 0 ≤ π p q

/-- Finite-graph transport cost `∑ p q π p q d p q`. -/
noncomputable def finiteTransportCost {V : Type*} [Fintype V]
    (d : V → V → ℝ) (π : V → V → ℝ) : ℝ :=
  ∑ p, ∑ q, π p q * d p q

/-- Kantorovich dual objective `∑ p f p (μ p - ν p)`. -/
noncomputable def finiteDualValue {V : Type*} [Fintype V]
    (f μ ν : V → ℝ) : ℝ :=
  ∑ p, f p * (μ p - ν p)

/-- One-Lipschitz condition for a finite-graph metric. -/
def finiteLipschitz1 {V : Type*} (d : V → V → ℝ) (f : V → ℝ) : Prop :=
  ∀ p q, |f p - f q| ≤ d p q

/-- Every finite coupling dominates the Kantorovich dual value, so a coupling
that attains a dual value is optimal. -/
theorem finite_coupling_cost_ge_dual {V : Type*} [Fintype V] {d : V → V → ℝ}
    {μ ν : V → ℝ} {π : V → V → ℝ} {f : V → ℝ}
    (hπ : FiniteCoupling μ ν π) (hf : finiteLipschitz1 d f) :
    finiteDualValue f μ ν ≤ finiteTransportCost d π := by
  unfold finiteDualValue finiteTransportCost
  have hμ : ∀ p, μ p = ∑ q, π p q := fun p => (hπ.left p).symm
  have hν : ∀ p, ν p = ∑ q, π q p := fun p => (hπ.right p).symm
  have hrewrite : (∑ p, f p * (μ p - ν p)) =
      (∑ p, ∑ q, (f p - f q) * π p q) := by
    calc
      (∑ p, f p * (μ p - ν p))
          = ∑ p, (f p * (∑ q, π p q) - f p * (∑ q, π q p)) := by
            apply Finset.sum_congr rfl
            intro p hp
            rw [hμ p, hν p, mul_sub]
      _ = (∑ p, ∑ q, f p * π p q) - (∑ p, ∑ q, f p * π q p) := by
            rw [Finset.sum_sub_distrib]
            congr 1
            · apply Finset.sum_congr rfl
              intro p hp
              rw [Finset.mul_sum]
            · apply Finset.sum_congr rfl
              intro p hp
              rw [Finset.mul_sum]
      _ = ∑ p, ∑ q, (f p - f q) * π p q := by
            have hswap : (∑ p, ∑ q, f p * π q p) = ∑ p, ∑ q, f q * π p q := by
              rw [Finset.sum_comm]
            rw [hswap]
            rw [← Finset.sum_sub_distrib]
            apply Finset.sum_congr rfl
            intro p hp
            rw [← Finset.sum_sub_distrib]
            apply Finset.sum_congr rfl
            intro q hq
            ring
  rw [hrewrite]
  apply Finset.sum_le_sum
  intro p hp
  apply Finset.sum_le_sum
  intro q hq
  have hfd : f p - f q ≤ d p q := (le_abs_self _).trans (hf p q)
  have hnonneg := hπ.nonneg p q
  calc (f p - f q) * π p q ≤ d p q * π p q := mul_le_mul_of_nonneg_right hfd hnonneg
    _ = π p q * d p q := by ring

/-- Flat six-cycle `C₆` with its uniform lazy-diffusion measures and a
constant-speed matching coupling. -/
noncomputable def cycle6Dist (i j : Fin 6) : ℝ :=
  (Nat.min ((i.val + 6 - j.val) % 6) ((j.val + 6 - i.val) % 6) : ℝ)

noncomputable def muC6_0 (i : Fin 6) : ℝ :=
  if i = 0 then 1/3 else if i = 1 then 1/3 else if i = 5 then 1/3 else 0

noncomputable def muC6_1 (i : Fin 6) : ℝ :=
  if i = 1 then 1/3 else if i = 0 then 1/3 else if i = 2 then 1/3 else 0

noncomputable def piC6 (i j : Fin 6) : ℝ :=
  if i = 0 ∧ j = 0 then 1/3 else if i = 1 ∧ j = 1 then 1/3
  else if i = 5 ∧ j = 2 then 1/3 else 0

noncomputable def fC6 (i : Fin 6) : ℝ :=
  if i = 0 then 2 else if i = 1 then 1 else if i = 2 then 0
  else if i = 3 then 1 else if i = 4 then 2 else 3

lemma coupling_C6 : FiniteCoupling muC6_0 muC6_1 piC6 := by
  constructor
  · intro p
    fin_cases p <;> norm_num [piC6, muC6_0]
  · intro q
    fin_cases q <;> norm_num [piC6, muC6_1]
  · intro p q
    fin_cases p <;> fin_cases q <;> norm_num [piC6, muC6_1]

lemma cost_C6 : finiteTransportCost cycle6Dist piC6 = 1 := by
  unfold finiteTransportCost
  norm_num [cycle6Dist, piC6, Fin.sum_univ_succ]

lemma lipschitz_fC6 : finiteLipschitz1 cycle6Dist fC6 := by
  intro p q
  fin_cases p <;> fin_cases q <;> norm_num [cycle6Dist, fC6]

lemma dual_C6 : finiteDualValue fC6 muC6_0 muC6_1 = 1 := by
  unfold finiteDualValue muC6_0 muC6_1 fC6
  norm_num [Fin.sum_univ_succ]

lemma optimalCost_C6 :
    finiteTransportCost cycle6Dist piC6 = 1 ∧
      ∀ π, FiniteCoupling muC6_0 muC6_1 π → 1 ≤ finiteTransportCost cycle6Dist π := by
  constructor
  · exact cost_C6
  · intro π hπ
    rw [← dual_C6]
    exact finite_coupling_cost_ge_dual hπ lipschitz_fC6

/-- Complete graph `K₃` with the signed curvature example `W₁ = 1/4`. -/
noncomputable def k3Dist (i j : Fin 3) : ℝ := if i = j then 0 else 1

noncomputable def muK3_0 (i : Fin 3) : ℝ := if i = 0 then 1/2 else 1/4

noncomputable def muK3_1 (i : Fin 3) : ℝ := if i = 1 then 1/2 else 1/4

noncomputable def piK3 (i j : Fin 3) : ℝ :=
  if i = 0 ∧ j = 0 then 1/4 else if i = 1 ∧ j = 1 then 1/4
  else if i = 2 ∧ j = 2 then 1/4 else if i = 0 ∧ j = 1 then 1/4 else 0

noncomputable def fK3 (i : Fin 3) : ℝ := if i = 0 then 1 else 0

lemma coupling_K3 : FiniteCoupling muK3_0 muK3_1 piK3 := by
  constructor
  · intro p
    fin_cases p <;> norm_num [piK3, muK3_0, Fin.sum_univ_succ]
  · intro q
    fin_cases q <;> norm_num [piK3, muK3_1, Fin.sum_univ_succ]
  · intro p q
    fin_cases p <;> fin_cases q <;> norm_num [piK3]

lemma cost_K3 : finiteTransportCost k3Dist piK3 = 1/4 := by
  unfold finiteTransportCost
  norm_num [k3Dist, piK3, Fin.sum_univ_succ]

lemma lipschitz_fK3 : finiteLipschitz1 k3Dist fK3 := by
  intro p q
  fin_cases p <;> fin_cases q <;> norm_num [k3Dist, fK3]

lemma dual_K3 : finiteDualValue fK3 muK3_0 muK3_1 = 1/4 := by
  unfold finiteDualValue muK3_0 muK3_1 fK3
  norm_num [Fin.sum_univ_succ]

lemma optimalCost_K3 :
    finiteTransportCost k3Dist piK3 = 1/4 ∧
      ∀ π, FiniteCoupling muK3_0 muK3_1 π →
        1/4 ≤ finiteTransportCost k3Dist π := by
  constructor
  · exact cost_K3
  · intro π hπ
    rw [← dual_K3]
    exact finite_coupling_cost_ge_dual hπ lipschitz_fK3

/-- Double-star tree `S(2,2)` with two adjacent centers and four leaves. -/
noncomputable def treeDist (i j : Fin 6) : ℝ :=
  match i.val, j.val with
  | 0,0 => 0 | 1,1 => 0 | 2,2 => 0 | 3,3 => 0 | 4,4 => 0 | 5,5 => 0
  | 0,1 => 1 | 1,0 => 1 | 0,2 => 1 | 2,0 => 1 | 0,3 => 1 | 3,0 => 1
  | 1,4 => 1 | 4,1 => 1 | 1,5 => 1 | 5,1 => 1
  | 0,4 => 2 | 4,0 => 2 | 0,5 => 2 | 5,0 => 2
  | 1,2 => 2 | 2,1 => 2 | 1,3 => 2 | 3,1 => 2
  | 2,3 => 2 | 3,2 => 2 | 4,5 => 2 | 5,4 => 2
  | _, _ => 3

noncomputable def muS2_0 (i : Fin 6) : ℝ :=
  if i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 then 1/4 else 0

noncomputable def muS2_1 (i : Fin 6) : ℝ :=
  if i = 0 ∨ i = 1 ∨ i = 4 ∨ i = 5 then 1/4 else 0

noncomputable def piS2 (i j : Fin 6) : ℝ :=
  if i = 0 ∧ j = 0 then 1/4 else if i = 1 ∧ j = 1 then 1/4
  else if i = 2 ∧ j = 4 then 1/4 else if i = 3 ∧ j = 5 then 1/4 else 0

noncomputable def fS2 (i : Fin 6) : ℝ :=
  if i = 0 then 2 else if i = 1 then 1 else if i = 2 then 3
  else if i = 3 then 3 else 0

lemma coupling_S2 : FiniteCoupling muS2_0 muS2_1 piS2 := by
  constructor
  · intro p
    fin_cases p <;> norm_num [piS2, muS2_0, Fin.sum_univ_succ]
  · intro q
    fin_cases q <;> norm_num [piS2, muS2_1, Fin.sum_univ_succ]
  · intro p q
    fin_cases p <;> fin_cases q <;> norm_num [piS2]

lemma cost_S2 : finiteTransportCost treeDist piS2 = 3/2 := by
  unfold finiteTransportCost
  norm_num [treeDist, piS2, Fin.sum_univ_succ]

lemma lipschitz_fS2 : finiteLipschitz1 treeDist fS2 := by
  intro p q
  fin_cases p <;> fin_cases q <;> norm_num [treeDist, fS2]

lemma dual_S2 : finiteDualValue fS2 muS2_0 muS2_1 = 3/2 := by
  unfold finiteDualValue muS2_0 muS2_1 fS2
  norm_num [Fin.sum_univ_succ]

lemma optimalCost_S2 :
    finiteTransportCost treeDist piS2 = 3/2 ∧
      ∀ π, FiniteCoupling muS2_0 muS2_1 π →
        3/2 ≤ finiteTransportCost treeDist π := by
  constructor
  · exact cost_S2
  · intro π hπ
    rw [← dual_S2]
    exact finite_coupling_cost_ge_dual hπ lipschitz_fS2

/-- Standard edge-normalized Ollivier–Ricci curvature from edge length and
1-Wasserstein distance of the two lazy-diffusion measures. -/
noncomputable def ollivierCurvature (edgeLength w1 : ℝ) : ℝ :=
  1 - w1 / edgeLength

/-- The three lazy-diffusion sign regimes computed from actual finite-graph
optimal transport: the flat `C₆` cycle has `W₁ = 1`, `K₃` has `W₁ = 1/4`,
and the double-star tree `S(2,2)` has `W₁ = 3/2`. -/
theorem ollivierRicci_signed_examples :
    ollivierCurvature 1 (finiteTransportCost cycle6Dist piC6) = 0 ∧
      0 < ollivierCurvature 1 (finiteTransportCost k3Dist piK3) ∧
      ollivierCurvature 1 (finiteTransportCost treeDist piS2) < 0 := by
  have hC6 := optimalCost_C6.1
  have hK3 := optimalCost_K3.1
  have hS2 := optimalCost_S2.1
  unfold ollivierCurvature
  rw [hC6, hK3, hS2]
  norm_num

/-! ## Tick-weighted optical-distance example -/

/-- Two-site optical distance with local Wavetime mass cost `m`. -/
noncomputable def tickOpticalDist (h : ℝ) (m : Fin 2 → ℝ) (p q : Fin 2) : ℝ :=
  if p = q then 0 else h * (1 + (m p + m q) / 2)

noncomputable def tickMu0 : Fin 2 → ℝ := fun p => if p = 0 then 1 else 0
noncomputable def tickMu1 : Fin 2 → ℝ := fun p => if p = 1 then 1 else 0
noncomputable def tickPi (p q : Fin 2) : ℝ := if p = 0 ∧ q = 1 then 1 else 0

lemma coupling_tickWeighted : FiniteCoupling tickMu0 tickMu1 tickPi := by
  constructor
  · intro p; fin_cases p <;> simp [tickPi, tickMu0, Fin.sum_univ_succ]
  · intro q; fin_cases q <;> simp [tickPi, tickMu1, Fin.sum_univ_succ]
  · intro p q; fin_cases p <;> fin_cases q <;> simp [tickPi]

lemma cost_tickWeighted (h : ℝ) (m : Fin 2 → ℝ) :
    finiteTransportCost (tickOpticalDist h m) tickPi =
      h * (1 + (m 0 + m 1) / 2) := by
  unfold finiteTransportCost
  simp [tickPi, tickOpticalDist, Fin.sum_univ_succ]

theorem tickWeighted_curvature (h : ℝ) (m : Fin 2 → ℝ)
    (hd : h * (1 + (m 0 + m 1) / 2) ≠ 0) :
    ollivierCurvature (tickOpticalDist h m 0 1)
        (finiteTransportCost (tickOpticalDist h m) tickPi) = 0 := by
  have hdist : tickOpticalDist h m 0 1 = h * (1 + (m 0 + m 1) / 2) := by
    simp [tickOpticalDist]
  rw [cost_tickWeighted, hdist]
  unfold ollivierCurvature
  change 1 - (h * (1 + (m 0 + m 1) / 2)) / (h * (1 + (m 0 + m 1) / 2)) = 0
  rw [div_self hd]
  ring

/-! ### Genuine tick-weighted K₃ curvature example -/

/-- The three-vertex complete graph with optical edge lengths
`d(p,q) = h(1 + (m_p + m_q)/2)`. -/
noncomputable def tickOpticalDist3 (h : ℝ) (m : Fin 3 → ℝ) : Fin 3 → Fin 3 → ℝ :=
  fun p q => if p = q then 0 else h * (1 + (m p + m q) / 2)

/-- Local mass cost supported on vertex `1`. -/
noncomputable def tickMass (t : ℝ) : Fin 3 → ℝ :=
  fun i => if i = 1 then t else 0

/-- Tick-slowed lazy diffusion centered at vertex `1`, with hop rate scaled by
Wavetime's local tick rate `τ(t) = 1 / (1 + t)`. -/
noncomputable def muK3_tick (t : ℝ) (i : Fin 3) : ℝ :=
  if i = 1 then 1 - 1 / (2 * (1 + t)) else 1 / (4 * (1 + t))

noncomputable def piK3Tick (t : ℝ) (i j : Fin 3) : ℝ :=
  if i = 0 ∧ j = 0 then 1 / (4 * (1 + t))
  else if i = 0 ∧ j = 1 then (2 * t + 1) / (4 * (1 + t))
  else if i = 1 ∧ j = 1 then 1 / 4
  else if i = 2 ∧ j = 1 then t / (4 * (1 + t))
  else if i = 2 ∧ j = 2 then 1 / (4 * (1 + t))
  else 0

lemma coupling_tickK3 (t : ℝ) (ht : 0 ≤ t) :
    FiniteCoupling muK3_0 (muK3_tick t) (piK3Tick t) := by
  have hden : 0 < 1 + t := by linarith
  have hden_ne : 1 + t ≠ 0 := ne_of_gt hden
  constructor
  · intro p
    fin_cases p <;> simp [piK3Tick, muK3_0, Fin.sum_univ_succ] <;>
      field_simp [hden_ne] <;> ring
  · intro q
    fin_cases q <;> simp [piK3Tick, muK3_tick, Fin.sum_univ_succ] <;>
      field_simp [hden_ne] <;> ring
  · intro p q
    fin_cases p <;> fin_cases q <;> simp [piK3Tick] <;> positivity

lemma cost_tickK3 (h t : ℝ) :
    finiteTransportCost (tickOpticalDist3 h (tickMass t)) (piK3Tick t) =
      ((3 * t + 1) / (4 * (1 + t))) * tickOpticalDist3 h (tickMass t) 0 1 := by
  unfold finiteTransportCost
  simp [piK3Tick, tickOpticalDist3, tickMass, Fin.sum_univ_succ]
  ring

lemma lipschitz_tickK3_dist1 (h t : ℝ) (hh : 0 < h) (ht : 0 ≤ t) :
    finiteLipschitz1 (tickOpticalDist3 h (tickMass t))
      (fun p => tickOpticalDist3 h (tickMass t) p 1) := by
  have hpos : 0 < 1 + t / 2 := by linarith
  have hd_pos : 0 < h * (1 + t / 2) := mul_pos hh hpos
  intro p q
  fin_cases p <;> fin_cases q <;>
    simp [tickOpticalDist3, tickMass, abs_of_pos hd_pos, hh.le]

lemma dual_tickK3 (h t : ℝ) (ht : 0 ≤ t) :
    finiteDualValue (fun p => tickOpticalDist3 h (tickMass t) p 1) muK3_0 (muK3_tick t) =
      ((3 * t + 1) / (4 * (1 + t))) * tickOpticalDist3 h (tickMass t) 0 1 := by
  have hden_ne : 1 + t ≠ 0 := by linarith
  unfold finiteDualValue muK3_0 muK3_tick
  simp [Fin.sum_univ_succ, tickOpticalDist3, tickMass]
  field_simp [hden_ne]
  ring

lemma optimalCost_tickK3 (h t : ℝ) (hh : 0 < h) (ht : 0 ≤ t) :
    finiteTransportCost (tickOpticalDist3 h (tickMass t)) (piK3Tick t) =
      ((3 * t + 1) / (4 * (1 + t))) * tickOpticalDist3 h (tickMass t) 0 1 ∧
      ∀ π, FiniteCoupling muK3_0 (muK3_tick t) π →
        ((3 * t + 1) / (4 * (1 + t))) * tickOpticalDist3 h (tickMass t) 0 1 ≤
          finiteTransportCost (tickOpticalDist3 h (tickMass t)) π := by
  constructor
  · exact cost_tickK3 h t
  · intro π hπ
    rw [← dual_tickK3 h t ht]
    exact finite_coupling_cost_ge_dual hπ (lipschitz_tickK3_dist1 h t hh ht)

noncomputable def tickK3Curvature (h t : ℝ) : ℝ :=
  ollivierCurvature (tickOpticalDist3 h (tickMass t) 0 1)
    (finiteTransportCost (tickOpticalDist3 h (tickMass t)) (piK3Tick t))

theorem tickK3Curvature_eq (h t : ℝ) (hh : 0 < h) (ht : 0 ≤ t) :
    tickK3Curvature h t = (t + 3) / (4 * (1 + t)) := by
  unfold tickK3Curvature ollivierCurvature
  rw [(optimalCost_tickK3 h t hh ht).1]
  have hd_ne : tickOpticalDist3 h (tickMass t) 0 1 ≠ 0 := by
    simp [tickOpticalDist3, tickMass]
    constructor
    · exact ne_of_gt hh
    · linarith
  have hden_ne : 1 + t ≠ 0 := by linarith
  rw [mul_div_cancel_right₀ _ hd_ne]
  field_simp [hden_ne]
  ring

theorem tickWeighted_K3_curvature_strict_decreasing (h t t' : ℝ) (hh : 0 < h)
    (ht : 0 ≤ t) (ht' : 0 ≤ t') (hlt : t < t') :
    tickK3Curvature h t' < tickK3Curvature h t := by
  rw [tickK3Curvature_eq h t' hh ht', tickK3Curvature_eq h t hh ht]
  have h1 : 0 < 4 * (1 + t') := by linarith
  have h2 : 0 < 4 * (1 + t) := by linarith
  rw [div_lt_div_iff₀ h1 h2]
  nlinarith

theorem tickWeighted_K3_curvature_values (h : ℝ) (hh : 0 < h) :
    tickK3Curvature h 0 = 3 / 4 ∧ tickK3Curvature h 1 = 1 / 2 := by
  constructor
  · rw [tickK3Curvature_eq h 0 hh (by norm_num)]
    norm_num
  · rw [tickK3Curvature_eq h 1 hh (by norm_num)]
    norm_num

#print axioms relativeTickCochain_invariant_shift
#print axioms relativeTickCochain_antisymm
#print axioms relativeTickTransport_cocycle
#print axioms relativeTickTransport_antisymm
#print axioms relativeTickTransport_cycle_trivial
#print axioms relativeTickTransport_self
#print axioms ballVolume_S3_ricciScalar_defect
#print axioms ballVolume_H3_ricciScalar_defect
#print axioms symmetric_trace_traceless_decomp
#print axioms symmetric3Basis_linearIndependent
#print axioms symmetric3Basis_span
#print axioms cubicStarContact_sum_zero
#print axioms cubicStarContact_second_moment
#print axioms hexStarContact_sum_zero
#print axioms hexStarContact_second_moment
#print axioms finite_coupling_cost_ge_dual
#print axioms optimalCost_C6
#print axioms optimalCost_K3
#print axioms optimalCost_S2
#print axioms weaveCell_multipole_10modes
#print axioms tickWeighted_curvature
#print axioms optimalCost_tickK3
#print axioms tickK3Curvature_eq
#print axioms tickWeighted_K3_curvature_strict_decreasing
#print axioms tickWeighted_K3_curvature_values
#print axioms ollivierRicci_signed_examples

end WavetimeP2
