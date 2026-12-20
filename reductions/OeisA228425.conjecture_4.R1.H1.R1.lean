import OMAReductions.R_OeisA228425_conjecture_4_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA228425_conjecture_4_R1_H1_R1

def H1 : Prop := ∀ m : ℕ, 5 < m → m ≡ 0 [MOD 6] → m = 6 → ∀ᶠ (n : ℕ) in Filter.atTop, ∃ x y : ℕ, 0 < x ∧ 0 < y ∧ x + y = n ∧ Nat.Prime (Nat.polygonalNumber 5 x + Nat.polygonalNumber m y)
def H2 : Prop := ∀ m : ℕ, 5 < m → m ≡ 0 [MOD 6] → m ≠ 6 → ∀ᶠ (n : ℕ) in Filter.atTop, ∃ x y : ℕ, 0 < x ∧ 0 < y ∧ x + y = n ∧ Nat.Prime (Nat.polygonalNumber 5 x + Nat.polygonalNumber m y)
theorem main : H1 → H2 → OMA.R_OeisA228425_conjecture_4_R1.H1 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 6
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_OeisA228425_conjecture_4_R1_H1_R1
