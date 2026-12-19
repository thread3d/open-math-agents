import OMAReductions.R_OeisA34693_exists_k_R2
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_OeisA34693_exists_k_R2_H2_R1

def H1 : Prop := ∀ n : ℕ, 840 < n → ¬ n.Prime → n = 841 → ((Finset.Ico 2 n).filter (fun p => p.Prime ∧ (p^4 < n^2 ∨ p^2 ≡ 1 [MOD n] ∨ (p^3 < n^2 ∧ p^3 ≡ 1 [MOD n])))).card ≤ n.sqrt
def H2 : Prop := ∀ n : ℕ, 840 < n → ¬ n.Prime → n ≠ 841 → ((Finset.Ico 2 n).filter (fun p => p.Prime ∧ (p^4 < n^2 ∨ p^2 ≡ 1 [MOD n] ∨ (p^3 < n^2 ∧ p^3 ≡ 1 [MOD n])))).card ≤ n.sqrt
theorem main : H1 → H2 → OMA.R_OeisA34693_exists_k_R2.H2 := by
  intro hA hB n
  intro h1
  intro h2
  by_cases h : n = 841
  · exact hA n h1 h2 h
  · exact hB n h1 h2 h
end OMA.R_OeisA34693_exists_k_R2_H2_R1
