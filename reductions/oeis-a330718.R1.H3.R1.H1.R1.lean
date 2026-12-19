import OMAReductions.R_oeis_a330718_R1_H3_R1
import Mathlib

open OMA.S_oeis_a330718

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a330718_R1_H3_R1_H1_R1

def H1 : Prop := ∀ n : ℕ, 0<n → n = 1 → ((3:ℤ) ∣ a n ↔ n ∈ ([1,3,10,11,32,34,35,98,104,106,107,314,321,944,2834,8504] : List ℕ)) ∧ ((19:ℤ) ∣ a n ↔ n ∈ ([1,19,361] : List ℕ)) ∧ ((53:ℤ) ∣ a n ↔ n ∈ ([1,53,2809] : List ℕ))
def H2 : Prop := ∀ n : ℕ, 0<n → n ≠ 1 → ((3:ℤ) ∣ a n ↔ n ∈ ([1,3,10,11,32,34,35,98,104,106,107,314,321,944,2834,8504] : List ℕ)) ∧ ((19:ℤ) ∣ a n ↔ n ∈ ([1,19,361] : List ℕ)) ∧ ((53:ℤ) ∣ a n ↔ n ∈ ([1,53,2809] : List ℕ))
theorem main : H1 → H2 → OMA.R_oeis_a330718_R1_H3_R1.H1 := by
  intro hA hB n
  intro h1
  by_cases h : n = 1
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a330718_R1_H3_R1_H1_R1
