import OMAReductions.R_Erdos929_erdos_929_parts_ii_R2
import Mathlib

open Filter Asymptotics

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos929_erdos_929_parts_ii_R2_H2_R1

def H1 : Prop := ∀ m : ℕ, 0 < m → m = 1 → ∀ᶠ k : ℕ in atTop, k ^ (m - 1) ≤ Erdos929.S k ^ m
def H2 : Prop := ∀ m : ℕ, 0 < m → m ≠ 1 → ∀ᶠ k : ℕ in atTop, k ^ (m - 1) ≤ Erdos929.S k ^ m
theorem main : H1 → H2 → OMA.R_Erdos929_erdos_929_parts_ii_R2.H2 := by
  intro hA hB m
  intro h1
  by_cases h : m = 1
  · exact hA m h1 h
  · exact hB m h1 h
end OMA.R_Erdos929_erdos_929_parts_ii_R2_H2_R1
