import OMAReductions.R_oeis_a359736_R2
import Mathlib

open OMA.S_oeis_a359736
open OMA.S_oeis_a359736 SquareDigitStream

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a359736_R2_H2_R1

def H1 : Prop := ∀ d : ℕ, 0 < d → d = 1 → ∀ N : ℕ, ∃ n≥N, cat (fun i => dsq (a i)) n ++ dstr d <+: cat a n
def H2 : Prop := ∀ d : ℕ, 0 < d → d ≠ 1 → ∀ N : ℕ, ∃ n≥N, cat (fun i => dsq (a i)) n ++ dstr d <+: cat a n
theorem main : H1 → H2 → OMA.R_oeis_a359736_R2.H2 := by
  intro hA hB d
  intro h1
  by_cases h : d = 1
  · exact hA d h1 h
  · exact hB d h1 h
end OMA.R_oeis_a359736_R2_H2_R1
