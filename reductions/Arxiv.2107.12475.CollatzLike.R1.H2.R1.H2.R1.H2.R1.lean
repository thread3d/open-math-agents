import OMAReductions.R_Arxiv_2107_12475_CollatzLike_R1_H2_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_Arxiv_2107_12475_CollatzLike_R1_H2_R1_H2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 8 < n → (n % 162 = 0 ∨ n % 162 = 54) → 3 ^ 7 ∣ n → (n / 2 / 3 ^ padicValNat 3 (n / 2) % 9 = 4 ∨ n / 2 / 3 ^ padicValNat 3 (n / 2) % 9 = 7) → n = 9 → 2 ∈ Nat.digits 3 (2 ^ n)
def H2 : Prop := ∀ n : ℕ, 8 < n → (n % 162 = 0 ∨ n % 162 = 54) → 3 ^ 7 ∣ n → (n / 2 / 3 ^ padicValNat 3 (n / 2) % 9 = 4 ∨ n / 2 / 3 ^ padicValNat 3 (n / 2) % 9 = 7) → n ≠ 9 → 2 ∈ Nat.digits 3 (2 ^ n)
theorem main : H1 → H2 → OMA.R_Arxiv_2107_12475_CollatzLike_R1_H2_R1_H2_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  intro h3
  intro h4
  by_cases h : n = 9
  · exact hA n h1 h2 h3 h4 h
  · exact hB n h1 h2 h3 h4 h
end OMA.R_Arxiv_2107_12475_CollatzLike_R1_H2_R1_H2_R1_H2_R1
