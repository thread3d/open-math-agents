import OMAReductions.R_erdos_475_R1_H1_R1
import Mathlib

open MvPolynomial
open OMA.S_erdos_475
open scoped BigOperators

/-! Split at the least admissible value. -/

namespace OMA.R_erdos_475_R1_H1_R1_H2_R1

def H1 : Prop := ∀ m : ℕ, 2 ≤ m → m ≤ 11 → m = 2 → (((∏ ij ∈ ((Finset.univ : Finset (Fin (m+1) × Fin (m+1))).filter (fun ij => ij.1 < ij.2)), (X ij.2 - X ij.1 : MvPolynomial (Fin (m+1)) (ℤ))) * (∏ ij ∈ ((Finset.univ : Finset (Fin (m) × Fin (m))).filter (fun ij => ij.1 < ij.2)), ((((List.ofFn (fun j : Fin (m+1) => (X j : MvPolynomial (Fin (m+1)) (ℤ)))).take ((ij.2.succ).val+1)).sum) - (((List.ofFn (fun j : Fin (m+1) => (X j : MvPolynomial (Fin (m+1)) (ℤ)))).take ((ij.1.castSucc).val+1)).sum))))).coeff (Finsupp.onFinset Finset.univ (fun i : Fin (m+1) => if i.val = 2 then 0 else (m+1)-1) (by simp)) = (([-1,0,1,2,-40,1662,92412,130597656,1404671795722,-46383022877233608] : List ℤ)[(m+1)-3]!)
def H2 : Prop := ∀ m : ℕ, 2 ≤ m → m ≤ 11 → m ≠ 2 → (((∏ ij ∈ ((Finset.univ : Finset (Fin (m+1) × Fin (m+1))).filter (fun ij => ij.1 < ij.2)), (X ij.2 - X ij.1 : MvPolynomial (Fin (m+1)) (ℤ))) * (∏ ij ∈ ((Finset.univ : Finset (Fin (m) × Fin (m))).filter (fun ij => ij.1 < ij.2)), ((((List.ofFn (fun j : Fin (m+1) => (X j : MvPolynomial (Fin (m+1)) (ℤ)))).take ((ij.2.succ).val+1)).sum) - (((List.ofFn (fun j : Fin (m+1) => (X j : MvPolynomial (Fin (m+1)) (ℤ)))).take ((ij.1.castSucc).val+1)).sum))))).coeff (Finsupp.onFinset Finset.univ (fun i : Fin (m+1) => if i.val = 2 then 0 else (m+1)-1) (by simp)) = (([-1,0,1,2,-40,1662,92412,130597656,1404671795722,-46383022877233608] : List ℤ)[(m+1)-3]!)
theorem main : H1 → H2 → OMA.R_erdos_475_R1_H1_R1.H2 := by
  intro hA hB m
  intro h1
  intro h2
  by_cases h : m = 2
  · exact hA m h1 h2 h
  · exact hB m h1 h2 h
end OMA.R_erdos_475_R1_H1_R1_H2_R1
