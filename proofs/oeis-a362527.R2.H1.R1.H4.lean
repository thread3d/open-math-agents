import OMAReductions.R_oeis_a362527_R2_H1_R1

-- Step oeis-a362527.R2.H1.R1.H4: hypothesis H4 of reduction oeis-a362527.R2.H1.R1
-- Credit: @thread3d; proof style adapted from the compact H3 proof on main; H4 certificate based on @Stewasev's batch proof (Apache-2.0)

open Nat OMA.S_oeis_a362527

namespace OMA.R_oeis_a362527_R2_H1_R1

/-- The largest prime not exceeding `m`, as a computable function. -/
private def nextPrime (m : ℕ) : ℕ :=
  Nat.findGreatest (fun p => p.Prime) m

private lemma sSup_prime_eq_findGreatest (m : ℕ) (hm : 2 ≤ m) :
    sSup {p : ℕ | p.Prime ∧ p ≤ m} = nextPrime m := by
  let g := nextPrime m
  have hg_mem : g.Prime ∧ g ≤ m :=
    ⟨Nat.findGreatest_spec (P := fun p => p.Prime) (n := m) (m := 2) hm Nat.prime_two,
      Nat.findGreatest_le (P := fun p => p.Prime) m⟩
  apply le_antisymm
  · refine csSup_le ?_ ?_
    · exact ⟨2, Nat.prime_two, hm⟩
    · intro p hp
      unfold nextPrime
      exact Nat.le_findGreatest hp.2 hp.1
  · apply le_csSup
    · exact ⟨m, fun p hp => hp.2⟩
    · exact hg_mem

private theorem cutoff (n : ℕ) (hn : 1 ≤ n) :
    a (n + 1) = sSup {p : ℕ | p.Prime ∧ p ≤ a n + n} := by
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [Nat.add_comm 1 t]
  rfl

private theorem a_succ (n : ℕ) (hn : 1 ≤ n) :
    a (n + 1) = nextPrime (a n + n) := by
  rw [cutoff n hn]
  apply sSup_prime_eq_findGreatest
  exact le_trans (OMA.R_oeis_a362527_R2.prime_at hn).two_le (Nat.le_add_right _ _)

/-- The computed values `a 1537, ..., a 2048`. -/
private def gaps : List ℕ := [
  1530, 1510, 1526, 1540, 1484, 1542, 1540, 1526, 1540, 1542, 1526, 1530, 1530, 1546, 1550, 1530,
  1540, 1544, 1554, 1548, 1542, 1558, 1518, 1544, 1540, 1556, 1560, 1546, 1556, 1560, 1564, 1566,
  1550, 1570, 1542, 1568, 1560, 1558, 1560, 1560, 1572, 1572, 1536, 1572, 1544, 1570, 1556, 1554,
  1554, 1566, 1560, 1584, 1582, 1574, 1566, 1584, 1590, 1590, 1588, 1580, 1578, 1594, 1598, 1596,
  1600, 1602, 1602, 1592, 1596, 1584, 1606, 1602, 1596, 1610, 1590, 1602, 1584, 1594, 1614, 1608,
  1598, 1614, 1602, 1620, 1614, 1594, 1616, 1606, 1604, 1614, 1620, 1626, 1626, 1630, 1586, 1614,
  1630, 1628, 1632, 1624, 1626, 1638, 1622, 1630, 1638, 1640, 1602, 1636, 1640, 1620, 1642, 1638,
  1638, 1626, 1646, 1614, 1650, 1624, 1586, 1644, 1642, 1650, 1652, 1656, 1650, 1632, 1662, 1662,
  1656, 1660, 1652, 1668, 1654, 1668, 1652, 1666, 1670, 1674, 1668, 1660, 1668, 1668, 1650, 1662,
  1670, 1678, 1676, 1684, 1682, 1650, 1680, 1678, 1686, 1680, 1688, 1686, 1672, 1688, 1690, 1694,
  1696, 1694, 1698, 1698, 1696, 1700, 1696, 1698, 1704, 1700, 1680, 1702, 1706, 1680, 1708, 1692,
  1704, 1694, 1710, 1714, 1712, 1714, 1704, 1716, 1716, 1704, 1716, 1704, 1706, 1720, 1724, 1692,
  1728, 1726, 1686, 1722, 1712, 1734, 1734, 1708, 1734, 1718, 1728, 1728, 1734, 1740, 1740, 1740,
  1732, 1740, 1746, 1742, 1746, 1744, 1746, 1752, 1748, 1726, 1754, 1756, 1734, 1752, 1718, 1756,
  1760, 1738, 1748, 1762, 1740, 1758, 1758, 1742, 1768, 1760, 1750, 1764, 1758, 1772, 1758, 1758,
  1776, 1776, 1774, 1760, 1774, 1742, 1774, 1764, 1766, 1786, 1770, 1764, 1766, 1780, 1772, 1768,
  1788, 1782, 1778, 1774, 1788, 1788, 1796, 1798, 1796, 1786, 1770, 1796, 1794, 1794, 1806, 1806,
  1792, 1808, 1804, 1796, 1804, 1814, 1812, 1810, 1802, 1816, 1814, 1818, 1794, 1816, 1814, 1798,
  1818, 1818, 1824, 1818, 1748, 1812, 1830, 1824, 1806, 1828, 1820, 1822, 1832, 1836, 1836, 1836,
  1804, 1824, 1842, 1844, 1834, 1842, 1844, 1818, 1842, 1846, 1832, 1842, 1848, 1852, 1820, 1834,
  1832, 1840, 1848, 1854, 1856, 1854, 1842, 1864, 1862, 1860, 1858, 1866, 1868, 1852, 1866, 1862,
  1870, 1860, 1868, 1870, 1842, 1878, 1874, 1876, 1874, 1866, 1882, 1866, 1866, 1848, 1872, 1880,
  1884, 1882, 1838, 1890, 1890, 1894, 1880, 1888, 1890, 1884, 1886, 1900, 1884, 1898, 1902, 1890,
  1890, 1900, 1896, 1904, 1900, 1910, 1894, 1890, 1896, 1908, 1908, 1898, 1896, 1906, 1904, 1920,
  1920, 1918, 1908, 1922, 1918, 1920, 1922, 1918, 1908, 1916, 1896, 1932, 1926, 1932, 1930, 1920,
  1932, 1928, 1932, 1938, 1924, 1938, 1932, 1940, 1938, 1932, 1930, 1940, 1938, 1948, 1940, 1950,
  1944, 1950, 1954, 1950, 1950, 1944, 1956, 1952, 1930, 1962, 1940, 1962, 1960, 1950, 1964, 1960,
  1964, 1942, 1940, 1960, 1970, 1950, 1960, 1958, 1968, 1974, 1968, 1962, 1980, 1978, 1982, 1954,
  1976, 1984, 1976, 1980, 1950, 1990, 1958, 1992, 1990, 1994, 1986, 1984, 1992, 1998, 1992, 1994,
  1996, 1988, 1996, 1980, 2004, 2006, 1996, 1992, 1992, 2010, 2010, 2010, 1986, 1980, 1994, 2010,
  2016, 2010, 1992, 2020, 2012, 2016, 2014, 2018, 2016, 2004, 1986, 2010, 2010, 2022, 2022, 2032,
  2028, 2018, 2028, 2026, 2036, 2032, 2036, 2010, 2040, 2032, 2024, 2034, 2034, 2020, 2046
]

private def buildVals (start : ℕ) : List ℕ → List ℕ
  | [] => [start]
  | g :: gs => start :: buildVals (start + g) gs

private def vals : List ℕ := buildVals 1166041 gaps

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
private theorem vals_ok : ∀ j : ℕ, j < 511 →
    nextPrime (vals.getD j 0 + (1537 + j)) = vals.getD (j + 1) 0 ∧
      vals.getD j 0 < vals.getD (j + 1) 0 := by
  intro j hj
  interval_cases j <;>
    simp only [vals, buildVals, gaps, List.getD_cons_zero, List.getD_cons_succ]
  all_goals constructor
  all_goals first
    | (unfold nextPrime
       rw [Nat.findGreatest_eq_iff]
       refine ⟨by norm_num, fun _ => by norm_num, ?_⟩
       intro n h1 h2
       first | omega | (interval_cases n <;> norm_num))
    | norm_num

set_option maxRecDepth 1000000 in
private theorem vals_zero : vals.getD 0 0 = 1166041 := by
  simp only [vals, buildVals, gaps, List.getD_cons_zero]

end OMA.R_oeis_a362527_R2_H1_R1


theorem OMA.solution : OMA.R_oeis_a362527_R2_H1_R1.H4 := by
  unfold OMA.R_oeis_a362527_R2_H1_R1.H4
  intro hstart
  open OMA.R_oeis_a362527_R2_H1_R1 in
  have hvals : ∀ j ≤ 511, OMA.S_oeis_a362527.a (1537 + j) =
      OMA.R_oeis_a362527_R2_H1_R1.vals.getD j 0 := by
    intro j hj
    induction j with
    | zero =>
        rw [show 1537 + 0 = 1537 by omega, hstart, vals_zero]
    | succ j ih =>
        have hprev := ih (by omega)
        have hstep := (OMA.R_oeis_a362527_R2_H1_R1.vals_ok j (by omega)).1
        rw [show 1537 + (j + 1) = (1537 + j) + 1 by omega]
        rw [OMA.R_oeis_a362527_R2_H1_R1.a_succ (1537 + j) (by omega)]
        rw [hprev, hstep]
  intro i hi1 hi2
  let j := i - 1537
  have hj : j < 511 := by omega
  have hi : i = 1537 + j := by omega
  have hi' : i + 1 = 1537 + (j + 1) := by omega
  rw [hi, hvals j (by omega)]
  have hnext : OMA.S_oeis_a362527.a (1537 + j + 1) =
      OMA.R_oeis_a362527_R2_H1_R1.vals.getD (j + 1) 0 := by
    rw [show 1537 + j + 1 = 1537 + (j + 1) by omega, hvals (j + 1) (by omega)]
  rw [hnext]
  exact (OMA.R_oeis_a362527_R2_H1_R1.vals_ok j hj).2
