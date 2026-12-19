import OMAReductions.R_oeis_a117069_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a117069_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 300 < n → n = 301 → ((Finset.Icc 1 n).filter (fun j => 1 < OMA.S_oeis_a117069.a j ∧ ¬ (OMA.S_oeis_a117069.a j).Prime)).card < ((Finset.Icc 1 n).filter (fun j => (OMA.S_oeis_a117069.a j).Prime)).card
def H2 : Prop := ∀ n : ℕ, 300 < n → n ≠ 301 → ((Finset.Icc 1 n).filter (fun j => 1 < OMA.S_oeis_a117069.a j ∧ ¬ (OMA.S_oeis_a117069.a j).Prime)).card < ((Finset.Icc 1 n).filter (fun j => (OMA.S_oeis_a117069.a j).Prime)).card
theorem main : H1 → H2 → OMA.R_oeis_a117069_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 301
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_oeis_a117069_R1_H2_R1
