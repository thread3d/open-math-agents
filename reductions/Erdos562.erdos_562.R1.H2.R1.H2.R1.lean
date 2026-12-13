import OMAReductions.R_Erdos562_erdos_562_R1_H2_R1
import Mathlib

open Combinatorics Filter Asymptotics Real

/-! Split at the least admissible value. -/

namespace OMA.R_Erdos562_erdos_562_R1_H2_R1_H2_R1

def H1 : Prop := ∀ r : ℕ, 3 ≤ r → r = 3 → ∀ᶠ n : ℕ in atTop, exp ((hypergraphRamsey r (n/4) : ℝ) / 2) ≤ hypergraphRamsey (r+1) n
def H2 : Prop := ∀ r : ℕ, 3 ≤ r → r ≠ 3 → ∀ᶠ n : ℕ in atTop, exp ((hypergraphRamsey r (n/4) : ℝ) / 2) ≤ hypergraphRamsey (r+1) n
theorem main : H1 → H2 → OMA.R_Erdos562_erdos_562_R1_H2_R1.H2 := by
  intro hA hB r
  intro h1
  by_cases h : r = 3
  · exact hA r h1 h
  · exact hB r h1 h
end OMA.R_Erdos562_erdos_562_R1_H2_R1_H2_R1
