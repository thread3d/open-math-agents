import OMAReductions.R_oeis_a281312_R1_H1_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a281312_R1_H1_R1_H1_R1

def H1 : Prop := ∀ t : ℕ, 5≤t → t<1024 → ((2^2^t+1).Prime ∧ (2^(2^t+3)-1).Prime) → t = 5 → t=67 ∨ t=84 ∨ t=390 ∨ t=784
def H2 : Prop := ∀ t : ℕ, 5≤t → t<1024 → ((2^2^t+1).Prime ∧ (2^(2^t+3)-1).Prime) → t ≠ 5 → t=67 ∨ t=84 ∨ t=390 ∨ t=784
theorem main : H1 → H2 → OMA.R_oeis_a281312_R1_H1_R1.H1 := by
  intro hA hB t
  intro h1
  intro h2
  intro h3
  by_cases h : t = 5
  · exact hA t h1 h2 h3 h
  · exact hB t h1 h2 h3 h
end OMA.R_oeis_a281312_R1_H1_R1_H1_R1
