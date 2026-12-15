import OMAReductions.R_oeis_a002145_R1_H2_R1_H4_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a002145_R1_H2_R1_H4_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 1000000000000 < n → n % 24 = 18 → n = 1000000000001 → 0 < ((Finset.range n).filter (fun q => q.Prime ∧ q % 4 = 1 ∧ (n - q).Prime ∧ (n - q) % 4 = 1)).card
def H2 : Prop := ∀ n : ℕ, 1000000000000 < n → n % 24 = 18 → n ≠ 1000000000001 → 0 < ((Finset.range n).filter (fun q => q.Prime ∧ q % 4 = 1 ∧ (n - q).Prime ∧ (n - q) % 4 = 1)).card
theorem main : H1 → H2 → OMA.R_oeis_a002145_R1_H2_R1_H4_R1.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 1000000000001
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_oeis_a002145_R1_H2_R1_H4_R1_H2_R1
