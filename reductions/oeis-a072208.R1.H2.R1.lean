import OMAReductions.R_oeis_a072208_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a072208_R1_H2_R1

def H1 : Prop := ∀ k : ℕ, 400 ≤ k → k < 10000 → k = 400 → 54 < (Nat.digits 10 ((Nat.factorial k / 10 ^ (k / 4)) % 10 ^ 1024)).count 8
def H2 : Prop := ∀ k : ℕ, 400 ≤ k → k < 10000 → k ≠ 400 → 54 < (Nat.digits 10 ((Nat.factorial k / 10 ^ (k / 4)) % 10 ^ 1024)).count 8
theorem main : H1 → H2 → OMA.R_oeis_a072208_R1.H2 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 400
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a072208_R1_H2_R1
