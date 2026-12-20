import OMAReductions.R_oeis_a351928_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a351928_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 12 < k → k % 4374 ∈ ({0, 2, 8, 24, 26, 72, 80, 126, 164, 186, 188, 218, 240, 242, 332, 378, 386, 474, 488, 494, 560, 566, 636, 648, 650, 728, 774, 864, 872, 882, 992, 1028} : Finset ℕ) → k = 13 → ¬ OMA.S_oeis_a351928.powTwoTernaryLE1 k
def H2 : Prop := ∀ k : ℕ, 12 < k → k % 4374 ∈ ({0, 2, 8, 24, 26, 72, 80, 126, 164, 186, 188, 218, 240, 242, 332, 378, 386, 474, 488, 494, 560, 566, 636, 648, 650, 728, 774, 864, 872, 882, 992, 1028} : Finset ℕ) → k ≠ 13 → ¬ OMA.S_oeis_a351928.powTwoTernaryLE1 k
theorem main : H1 → H2 → OMA.R_oeis_a351928_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 13
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a351928_R1_H1_R1
