import OMAReductions.R_oeis_a376971_R1
import Mathlib

open OMA.S_oeis_a376971

/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a376971_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 11 ≤ k → k = 11 → (Set.ncard {S : Finset (Fin 3 → ℤ) | IsFull (6 * k - 1) S ∧ ∃ t : Fin 3 → ℤ, (∀ i, Even (t i)) ∧ S.image (act 1 (fun _ => -1)) = S.image (fun v => v + t)} < Set.ncard {S : Finset (Fin 3 → ℤ) | IsFull (6 * k) S ∧ ∃ t : Fin 3 → ℤ, (∀ i, Even (t i)) ∧ S.image (act 1 (fun _ => -1)) = S.image (fun v => v + t)} + Set.ncard {S : Finset (Fin 3 → ℤ) | IsFull (6 * k) S ∧ ∃ t : Fin 3 → ℤ, (∀ i, Odd (t i)) ∧ S.image (act 1 (fun _ => -1)) = S.image (fun v => v + t)})
def H2 : Prop := ∀ k : ℕ, 11 ≤ k → k ≠ 11 → (Set.ncard {S : Finset (Fin 3 → ℤ) | IsFull (6 * k - 1) S ∧ ∃ t : Fin 3 → ℤ, (∀ i, Even (t i)) ∧ S.image (act 1 (fun _ => -1)) = S.image (fun v => v + t)} < Set.ncard {S : Finset (Fin 3 → ℤ) | IsFull (6 * k) S ∧ ∃ t : Fin 3 → ℤ, (∀ i, Even (t i)) ∧ S.image (act 1 (fun _ => -1)) = S.image (fun v => v + t)} + Set.ncard {S : Finset (Fin 3 → ℤ) | IsFull (6 * k) S ∧ ∃ t : Fin 3 → ℤ, (∀ i, Odd (t i)) ∧ S.image (act 1 (fun _ => -1)) = S.image (fun v => v + t)})
theorem main : H1 → H2 → OMA.R_oeis_a376971_R1.H1 := by
  intro hA hB k
  intro h1
  by_cases h : k = 11
  · exact hA k h1 h
  · exact hB k h1 h
end OMA.R_oeis_a376971_R1_H1_R1
