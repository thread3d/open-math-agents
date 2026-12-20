import OMAReductions.R_oeis_a402181_R1_H2_R1
import Mathlib


/-! Split at the least admissible value. -/

namespace OMA.R_oeis_a402181_R1_H2_R1_H1_R1

def H1 : Prop := ∀ k : ℕ, 12588 ≤ k → k % 4 = 0 → (0x12f35a4dbffdae3ff5577c0deabfcfb193befaecf79d53f5fabbff7f55ce760c19f7927ffbe38bef95dfb3eaafc1f465aca6bbf7fd18f7feaaefc3857b17632b7df0cfdef2a3f7f514befe827cd70973af08d5fe563ffaab3e86f51fe7f88bdd3d757eee89ccfc5dffbbaaff3a860efbeb3b7dd5cdffcaefdde557e8fa32d7db5d3fff845bf95773e78abd8bf197aef0e7fdfd735bfa8adf7f456a7f84bdd7976ffe639ffd54df424aafb3bc65edbebbbed654ff7caeef5fc56e9dc3057d751ffafae6fde537eefaabf47d116bedaef77bc63dff8bbbf3e55c45f8cbdf7473fbdeb9f5f9456fbba22f3fc25eebcbb6bfb5cafaa8efa1b955f9fe30f7dd5ddffbaa7db5573b6de8bfcee181befac7ff7d637ff2b3f75d507a3e0cb4f6d67dfe631edfd5ddf9f22d62fc60ed1e39beff5cfc5ea2339fd15f97e02d7565cbfddae7ff5177d05e29f8ff097acfaeeffcd537d5aaaff7f55fe130c1df6c67f73ea93ff95db39e2afd17425af36bbffff18e7ce8eac4d957b15e32e7df1cffffae7f7f5153efe8afc7c0 : ℕ).testBit (k / 4 % 3125) = true → k = 12588 → 0 ∈ Nat.digits 10 (2 ^ k)
def H2 : Prop := ∀ k : ℕ, 12588 ≤ k → k % 4 = 0 → (0x12f35a4dbffdae3ff5577c0deabfcfb193befaecf79d53f5fabbff7f55ce760c19f7927ffbe38bef95dfb3eaafc1f465aca6bbf7fd18f7feaaefc3857b17632b7df0cfdef2a3f7f514befe827cd70973af08d5fe563ffaab3e86f51fe7f88bdd3d757eee89ccfc5dffbbaaff3a860efbeb3b7dd5cdffcaefdde557e8fa32d7db5d3fff845bf95773e78abd8bf197aef0e7fdfd735bfa8adf7f456a7f84bdd7976ffe639ffd54df424aafb3bc65edbebbbed654ff7caeef5fc56e9dc3057d751ffafae6fde537eefaabf47d116bedaef77bc63dff8bbbf3e55c45f8cbdf7473fbdeb9f5f9456fbba22f3fc25eebcbb6bfb5cafaa8efa1b955f9fe30f7dd5ddffbaa7db5573b6de8bfcee181befac7ff7d637ff2b3f75d507a3e0cb4f6d67dfe631edfd5ddf9f22d62fc60ed1e39beff5cfc5ea2339fd15f97e02d7565cbfddae7ff5177d05e29f8ff097acfaeeffcd537d5aaaff7f55fe130c1df6c67f73ea93ff95db39e2afd17425af36bbffff18e7ce8eac4d957b15e32e7df1cffffae7f7f5153efe8afc7c0 : ℕ).testBit (k / 4 % 3125) = true → k ≠ 12588 → 0 ∈ Nat.digits 10 (2 ^ k)
theorem main : H1 → H2 → OMA.R_oeis_a402181_R1_H2_R1.H1 := by
  intro hA hB k
  intro h1
  intro h2
  intro h3
  by_cases h : k = 12588
  · exact hA k h1 h2 h3 h
  · exact hB k h1 h2 h3 h
end OMA.R_oeis_a402181_R1_H2_R1_H1_R1
