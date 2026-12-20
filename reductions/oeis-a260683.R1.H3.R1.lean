import OMAReductions.R_oeis_a260683_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a260683_R1_H3_R1

def H1 : Prop := ∀ k : ℕ, 12 < k → k % 4374 ∈ ({2018, 2070, 2094, 2130, 2184, 2186, 2202, 2288, 2322, 2330, 2342, 2346, 2450, 2454, 2456, 2486, 2492, 2502, 2504, 2580, 2592, 2718, 2762, 2774, 2904, 2936, 2942, 2972, 2988, 2996, 3080, 3132} : Finset ℕ) → k = 13 → 0 < OMA.S_oeis_a260683.a260683 k
def H2 : Prop := ∀ k : ℕ, 12 < k → k % 4374 ∈ ({2018, 2070, 2094, 2130, 2184, 2186, 2202, 2288, 2322, 2330, 2342, 2346, 2450, 2454, 2456, 2486, 2492, 2502, 2504, 2580, 2592, 2718, 2762, 2774, 2904, 2936, 2942, 2972, 2988, 2996, 3080, 3132} : Finset ℕ) → k ≠ 13 → 0 < OMA.S_oeis_a260683.a260683 k
theorem main : H1 → H2 → OMA.R_oeis_a260683_R1.H3 := by
  intro hA hB k
  intro h1
  intro h2
  by_cases h : k = 13
  · exact hA k h1 h2 h
  · exact hB k h1 h2 h
end OMA.R_oeis_a260683_R1_H3_R1
