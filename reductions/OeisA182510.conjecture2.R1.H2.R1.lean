import OMAReductions.R_OeisA182510_conjecture2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA182510_conjecture2_R1_H2_R1

def H1 : Prop := ∀ n : ℕ, 3000000 < n → n = 3000001 → ((Finset.range n).filter (fun k => OeisA182510.a k < 0)).card < ((Finset.range n).filter (fun k => 0 < OeisA182510.a k)).card
def H2 : Prop := ∀ n : ℕ, 3000000 < n → n ≠ 3000001 → ((Finset.range n).filter (fun k => OeisA182510.a k < 0)).card < ((Finset.range n).filter (fun k => 0 < OeisA182510.a k)).card
theorem main : H1 → H2 → OMA.R_OeisA182510_conjecture2_R1.H2 := by
  intro hA hB n
  intro h1
  by_cases h : n = 3000001
  · exact hA n h1 h
  · exact hB n h1 h
end OMA.R_OeisA182510_conjecture2_R1_H2_R1
