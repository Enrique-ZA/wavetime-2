import Mathlib
open scoped BigOperators

noncomputable section
namespace WavetimeP2

def carSign {n : ℕ} (i : Fin n) (S : Finset (Fin n)) : ℤ :=
  (-1 : ℤ) ^ (S.filter (fun k => k < i)).card

lemma filter_lt_insert {n : ℕ} (i j : Fin n) (S : Finset (Fin n)) :
    (insert j S).filter (fun k => k < i) =
      (if j < i then insert j (S.filter (fun k => k < i)) else S.filter (fun k => k < i)) := by
  rw [Finset.filter_insert]

lemma carSign_insert_lt {n : ℕ} (i j : Fin n) (S : Finset (Fin n)) :
    carSign i (insert j S) = (if j < i ∧ j ∉ S then -1 else 1) * carSign i S := by
  unfold carSign
  rw [filter_lt_insert]
  by_cases hji : j < i
  · rw [if_pos hji]
    by_cases hjS : j ∈ S
    · have hjf : j ∈ S.filter (fun k => k < i) := by simp [hjS, hji]
      rw [Finset.insert_eq_of_mem hjf]
      simp [hji, hjS]
    · have hnot : j ∉ S.filter (fun k => k < i) := by simp [hjS]
      rw [Finset.card_insert_of_notMem hnot]
      rw [show (-1 : ℤ) ^ ((S.filter (fun k => k < i)).card + 1) =
          (-1) * (-1 : ℤ) ^ (S.filter (fun k => k < i)).card by
        rw [pow_succ]; ring]
      have hcond : j < i ∧ j ∉ S := ⟨hji, hjS⟩
      rw [if_pos hcond]
  · rw [if_neg hji]
    have hcond : ¬ (j < i ∧ j ∉ S) := by intro h; exact hji h.1
    rw [if_neg hcond]
    simp

lemma carSign_erase_lt {n : ℕ} (i j : Fin n) (S : Finset (Fin n)) :
    carSign i (S.erase j) = (if j < i ∧ j ∈ S then -1 else 1) * carSign i S := by
  by_cases hjS : j ∈ S
  · have hins : insert j (S.erase j) = S := Finset.insert_erase hjS
    have h := carSign_insert_lt (n := n) i j (S.erase j)
    have hnot : j ∉ S.erase j := Finset.notMem_erase j S
    rw [hins] at h
    by_cases hji : j < i
    · have hcd : j < i ∧ j ∉ S.erase j := ⟨hji, hnot⟩
      rw [if_pos hcd] at h
      have hval : carSign i S = - carSign i (S.erase j) := by rw [h]; ring
      rw [if_pos ⟨hji, hjS⟩]
      linarith
    · have hcd : ¬ (j < i ∧ j ∉ S.erase j) := by intro hh; exact hji hh.1
      rw [if_neg hcd] at h
      have hval : carSign i S = carSign i (S.erase j) := by simpa using h
      rw [if_neg (by intro hh; exact hji hh.1)]
      linarith
  · have herase : S.erase j = S := Finset.erase_eq_of_notMem hjS
    rw [herase]
    have hcond : ¬ (j < i ∧ j ∈ S) := by intro h; exact hjS h.2
    rw [if_neg hcond]
    simp

lemma carSign_erase_ne {n : ℕ} {i j : Fin n} (hij : i ≠ j) (S : Finset (Fin n))
    (hi : i ∈ S) (hj : j ∈ S) :
    carSign i S * carSign j (S.erase i) = - carSign j S * carSign i (S.erase j) := by
  have h1 := carSign_erase_lt (n := n) j i S
  have h2 := carSign_erase_lt (n := n) i j S
  rw [h1, h2]
  by_cases hijlt : i < j
  · have hnot : ¬ j < i := by exact not_lt.mpr (le_of_lt hijlt)
    have hc1 : (i < j ∧ i ∈ S) := ⟨hijlt, hi⟩
    have hc2 : ¬ (j < i ∧ j ∈ S) := by intro h; exact hnot h.1
    rw [if_pos hc1, if_neg hc2]
    ring
  · have hji : j < i := by
      rcases lt_or_gt_of_ne hij with h | h
      · exact absurd h hijlt
      · exact h
    have hc1 : ¬ (i < j ∧ i ∈ S) := by intro h; exact hijlt h.1
    have hc2 : (j < i ∧ j ∈ S) := ⟨hji, hj⟩
    rw [if_neg hc1, if_pos hc2]
    ring

lemma carSign_insert_other {n : ℕ} {i j : Fin n} (hij : i ≠ j) (S : Finset (Fin n))
    (hi : i ∉ S) (hj : j ∉ S) :
    carSign i S * carSign j (insert i S) = - carSign j S * carSign i (insert j S) := by
  have h1 := carSign_insert_lt (n := n) i j S
  have h2 := carSign_insert_lt (n := n) j i S
  rw [h1, h2]
  by_cases hijlt : i < j
  · have hnot : ¬ j < i := not_lt.mpr (le_of_lt hijlt)
    have hc1 : ¬ (j < i ∧ j ∉ S) := by intro h; exact hnot h.1
    have hc2 : (i < j ∧ i ∉ S) := ⟨hijlt, hi⟩
    rw [if_neg hc1, if_pos hc2]
    ring
  · have hji : j < i := by
      rcases lt_or_gt_of_ne hij with h | h
      · exact absurd h hijlt
      · exact h
    have hc1 : (j < i ∧ j ∉ S) := ⟨hji, hj⟩
    have hc2 : ¬ (i < j ∧ i ∉ S) := by intro h; exact hijlt h.1
    rw [if_pos hc1, if_neg hc2]
    ring

lemma carSign_erase_insert_ne {n : ℕ} {i j : Fin n} (hij : i ≠ j) (S : Finset (Fin n))
    (hi : i ∈ S) (hj : j ∉ S) :
    carSign j S * carSign i (insert j S) + carSign i S * carSign j (S.erase i) = 0 := by
  have h1 := carSign_insert_lt (n := n) i j S
  have h2 := carSign_erase_lt (n := n) j i S
  rw [h1, h2]
  by_cases hijlt : i < j
  · have hnot : ¬ j < i := not_lt.mpr (le_of_lt hijlt)
    have hc1 : ¬ (j < i ∧ j ∉ S) := by intro h; exact hnot h.1
    have hc2 : (i < j ∧ i ∈ S) := ⟨hijlt, hi⟩
    rw [if_neg hc1, if_pos hc2]
    ring
  · have hji : j < i := by
      rcases lt_or_gt_of_ne hij with h | h
      · exact absurd h hijlt
      · exact h
    have hc1 : (j < i ∧ j ∉ S) := ⟨hji, hj⟩
    have hc2 : ¬ (i < j ∧ i ∈ S) := by intro h; exact hijlt h.1
    rw [if_pos hc1, if_neg hc2]
    ring

lemma carSign_erase_insert_same {n : ℕ} (i : Fin n) (S : Finset (Fin n)) :
    carSign i S * carSign i (S.erase i) = 1 := by
  have h := carSign_erase_lt (n := n) i i S
  have hcond : ¬ (i < i ∧ i ∈ S) := by simp
  rw [if_neg hcond] at h
  rw [h]
  have hsq : carSign i S * carSign i S = 1 := by
    unfold carSign
    rw [← sq]
    have hpow : ((-1 : ℤ) ^ (S.filter (fun k => k < i)).card) ^ 2 = 1 := by
      rw [← pow_mul]
      have : (-1 : ℤ) ^ 2 = 1 := by norm_num
      rw [show (S.filter (fun k => k < i)).card * 2 = 2 * (S.filter (fun k => k < i)).card by ring]
      rw [pow_mul, this, one_pow]
    simpa using hpow
  simpa using hsq

end WavetimeP2

namespace WavetimeP2

noncomputable def carL {n : ℕ} (i : Fin n) :
    (Finset (Fin n) → ℤ) →ₗ[ℤ] (Finset (Fin n) → ℤ) where
  toFun v S := if i ∈ S then carSign i S * v (S.erase i) else 0
  map_add' := by
    intro v w
    ext S
    by_cases h : i ∈ S <;> simp [h, mul_add]
  map_smul' := by
    intro c v
    ext S
    by_cases h : i ∈ S <;> simp [h, mul_assoc] <;> ring

noncomputable def carD {n : ℕ} (i : Fin n) :
    (Finset (Fin n) → ℤ) →ₗ[ℤ] (Finset (Fin n) → ℤ) where
  toFun v S := if i ∈ S then 0 else carSign i S * v (insert i S)
  map_add' := by
    intro v w
    ext S
    by_cases h : i ∈ S <;> simp [h, mul_add]
  map_smul' := by
    intro c v
    ext S
    by_cases h : i ∈ S <;> simp [h, mul_assoc] <;> ring

theorem L_anticomm {n : ℕ} (i j : Fin n) :
    carL i ∘ₗ carL j + carL j ∘ₗ carL i = 0 := by
  apply LinearMap.ext
  intro v
  funext S
  simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.zero_apply]
  unfold carL
  by_cases h : i = j
  · subst h
    by_cases hi : i ∈ S <;> simp [hi]
  · by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [hi, hj, h, Ne.symm h]
    have hs := carSign_erase_ne (n := n) (i := i) (j := j) h S hi hj
    have hsimp : carSign i S * (carSign j (S.erase i) * v ((S.erase i).erase j)) +
        carSign j S * (carSign i (S.erase j) * v ((S.erase j).erase i)) = 0 := by
      have hcomm : (S.erase i).erase j = (S.erase j).erase i := by
        ext k; simp only [Finset.mem_erase]; tauto
      rw [hcomm]
      -- goal is factor * v; use hs
      linear_combination (v ((S.erase j).erase i)) * hs
    exact hsimp

theorem D_anticomm {n : ℕ} (i j : Fin n) :
    carD i ∘ₗ carD j + carD j ∘ₗ carD i = 0 := by
  apply LinearMap.ext
  intro v
  funext S
  simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.zero_apply]
  unfold carD
  by_cases h : i = j
  · subst h
    by_cases hi : i ∈ S <;> simp [hi]
  · by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [hi, hj, h, Ne.symm h]
    have hs := carSign_insert_other (n := n) (i := i) (j := j) h S hi hj
    have hcomm : insert j (insert i S) = insert i (insert j S) := by
      ext k; simp only [Finset.mem_insert]; tauto
    rw [hcomm]
    linear_combination (v (insert i (insert j S))) * hs

end WavetimeP2

namespace WavetimeP2

theorem CAR_identity {n : ℕ} (i j : Fin n) :
    carD j ∘ₗ carL i + carL i ∘ₗ carD j = if i = j then LinearMap.id else 0 := by
  by_cases hij : i = j
  · subst hij
    rw [if_pos rfl]
    apply LinearMap.ext
    intro v
    funext S
    simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.id_apply]
    unfold carD carL
    by_cases hi : i ∈ S <;> simp [hi]
    · have hsign := carSign_erase_insert_same (n := n) i S
      rw [← mul_assoc, hsign, one_mul]
    · have hinsert : carSign i (insert i S) = carSign i S := by
        have hh := carSign_insert_lt (n := n) i i S
        have hc : ¬(i < i ∧ i ∉ S) := by simp
        rw [if_neg hc] at hh
        simpa using hh
      have hsq : carSign i S * carSign i S = 1 := by
        unfold carSign
        rw [← sq]
        have hpow : ((-1 : ℤ) ^ (S.filter (fun k => k < i)).card) ^ 2 = 1 := by
          rw [← pow_mul]
          have : (-1 : ℤ) ^ 2 = 1 := by norm_num
          rw [show (S.filter (fun k => k < i)).card * 2 = 2 * (S.filter (fun k => k < i)).card by ring]
          rw [pow_mul, this, one_pow]
        simpa using hpow
      rw [hinsert, ← mul_assoc, hsq, one_mul]
  · rw [if_neg hij]
    apply LinearMap.ext
    intro v
    funext S
    simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.zero_apply]
    unfold carD carL
    by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;>
      simp [hi, hj, hij, Ne.symm hij]
    have hsign := carSign_erase_insert_ne (n := n) (i := i) (j := j) hij S hi hj
    have hcomm : (insert j S).erase i = insert j (S.erase i) := by
      ext k
      by_cases hki : k = i
      · subst hki
        simp [hij, Ne.symm hij]
      · by_cases hkj : k = j
        · subst hkj
          simp [Ne.symm hij]
        · simp [hki, hkj]
    rw [hcomm]
    linear_combination (v (insert j (S.erase i))) * hsign

end WavetimeP2

namespace WavetimeP2

theorem L_pauli {n : ℕ} (i : Fin n) : carL i ∘ₗ carL i = 0 := by
  apply LinearMap.ext
  intro v
  funext S
  simp only [LinearMap.comp_apply, LinearMap.zero_apply]
  unfold carL
  by_cases hi : i ∈ S <;> simp [hi]

theorem D_pauli {n : ℕ} (i : Fin n) : carD i ∘ₗ carD i = 0 := by
  apply LinearMap.ext
  intro v
  funext S
  simp only [LinearMap.comp_apply, LinearMap.zero_apply]
  unfold carD
  by_cases hi : i ∈ S <;> simp [hi]


theorem pauli_exclusion {n : ℕ} (i : Fin n) :
    carL i ∘ₗ carL i = 0 ∧ carD i ∘ₗ carD i = 0 :=
  ⟨L_pauli i, D_pauli i⟩

theorem integer_CAR_exterior_algebra :
    (∀ n (i j : Fin n), carL i ∘ₗ carL j + carL j ∘ₗ carL i = 0) ∧
    (∀ n (i j : Fin n), carD i ∘ₗ carD j + carD j ∘ₗ carD i = 0) ∧
    (∀ n (i j : Fin n), carD j ∘ₗ carL i + carL i ∘ₗ carD j =
      if i = j then LinearMap.id else 0) ∧
    (∀ n (i : Fin n), carL i ∘ₗ carL i = 0 ∧ carD i ∘ₗ carD i = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n i j
    exact L_anticomm i j
  · intro n i j
    exact D_anticomm i j
  · intro n i j
    exact CAR_identity i j
  · intro n i
    exact pauli_exclusion i

#print axioms filter_lt_insert
#print axioms carSign_insert_lt
#print axioms carSign_erase_lt
#print axioms carSign_erase_ne
#print axioms carSign_insert_other
#print axioms carSign_erase_insert_ne
#print axioms carSign_erase_insert_same
#print axioms L_anticomm
#print axioms D_anticomm
#print axioms CAR_identity
#print axioms L_pauli
#print axioms D_pauli
#print axioms pauli_exclusion
#print axioms integer_CAR_exterior_algebra

end WavetimeP2
