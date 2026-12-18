import OMAReductions.R_OeisA38098_conjecture2_R3
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA38098_conjecture2_R3_H2_R1

def H1 : Prop := ∀ m : ℕ, 2 ≤ m → m ≤ 15646 → m = 2 → (15648^2 : ℕ).primeCounting*m^2 < (m^2).primeCounting*15648^2
def H2 : Prop := ∀ m : ℕ, 2 ≤ m → m ≤ 15646 → m ≠ 2 → (15648^2 : ℕ).primeCounting*m^2 < (m^2).primeCounting*15648^2
theorem main : H1 → H2 → OMA.R_OeisA38098_conjecture2_R3.H2 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 2
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_OeisA38098_conjecture2_R3_H2_R1
