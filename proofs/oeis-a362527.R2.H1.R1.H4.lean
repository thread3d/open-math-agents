import OMAReductions.R_oeis_a362527_R2_H1_R1
import Mathlib

-- Step oeis-a362527.R2.H1.R1.H4: hypothesis H4 of reduction oeis-a362527.R2.H1.R1
-- Credit: @thread3d; compact proof adapted from @jeonbik's H1 proof and @Stewasev's H4 certificate (Apache-2.0)

open Nat OMA.S_oeis_a362527 OMA.R_oeis_a362527_R2

private def vals : List ℕ := [
  1166041, 1167571, 1169081, 1170607, 1172147, 1173631, 1175173, 1176713, 1178239, 1179779, 1181321, 1182847, 1184377, 1185907, 1187453, 1189003,
  1190533, 1192073, 1193617, 1195171, 1196719, 1198261, 1199819, 1201337, 1202881, 1204421, 1205977, 1207537, 1209083, 1210639, 1212199, 1213763,
  1215329, 1216879, 1218449, 1219991, 1221559, 1223119, 1224677, 1226237, 1227797, 1229369, 1230941, 1232477, 1234049, 1235593, 1237163, 1238719,
  1240273, 1241827, 1243393, 1244953, 1246537, 1248119, 1249693, 1251259, 1252843, 1254433, 1256023, 1257611, 1259191, 1260769, 1262363, 1263961,
  1265557, 1267157, 1268759, 1270361, 1271953, 1273549, 1275133, 1276739, 1278341, 1279937, 1281547, 1283137, 1284739, 1286323, 1287917, 1289531,
  1291139, 1292737, 1294351, 1295953, 1297573, 1299187, 1300781, 1302397, 1304003, 1305607, 1307221, 1308841, 1310467, 1312093, 1313723, 1315309,
  1316923, 1318553, 1320181, 1321813, 1323437, 1325063, 1326701, 1328323, 1329953, 1331591, 1333231, 1334833, 1336469, 1338109, 1339729, 1341371,
  1343009, 1344647, 1346273, 1347919, 1349533, 1351183, 1352807, 1354393, 1356037, 1357679, 1359329, 1360981, 1362637, 1364287, 1365919, 1367581,
  1369243, 1370899, 1372559, 1374211, 1375879, 1377533, 1379201, 1380853, 1382519, 1384189, 1385863, 1387531, 1389191, 1390859, 1392527, 1394177,
  1395839, 1397509, 1399187, 1400863, 1402547, 1404229, 1405879, 1407559, 1409237, 1410923, 1412603, 1414291, 1415977, 1417649, 1419337, 1421027,
  1422721, 1424417, 1426111, 1427809, 1429507, 1431203, 1432903, 1434599, 1436297, 1438001, 1439701, 1441381, 1443083, 1444789, 1446469, 1448177,
  1449869, 1451573, 1453267, 1454977, 1456691, 1458403, 1460117, 1461821, 1463537, 1465253, 1466957, 1468673, 1470377, 1472083, 1473803, 1475527,
  1477219, 1478947, 1480673, 1482359, 1484081, 1485793, 1487527, 1489261, 1490969, 1492703, 1494421, 1496149, 1497877, 1499611, 1501351, 1503091,
  1504831, 1506563, 1508303, 1510049, 1511791, 1513537, 1515281, 1517027, 1518779, 1520527, 1522253, 1524007, 1525763, 1527497, 1529249, 1530967,
  1532723, 1534483, 1536221, 1537969, 1539731, 1541471, 1543229, 1544987, 1546729, 1548497, 1550257, 1552007, 1553771, 1555529, 1557301, 1559059,
  1560817, 1562593, 1564369, 1566143, 1567903, 1569677, 1571419, 1573193, 1574957, 1576723, 1578509, 1580279, 1582043, 1583809, 1585589, 1587361,
  1589129, 1590917, 1592699, 1594477, 1596251, 1598039, 1599827, 1601623, 1603421, 1605217, 1607003, 1608773, 1610569, 1612363, 1614157, 1615963,
  1617769, 1619561, 1621369, 1623173, 1624969, 1626773, 1628587, 1630399, 1632209, 1634011, 1635827, 1637641, 1639459, 1641253, 1643069, 1644883,
  1646681, 1648499, 1650317, 1652141, 1653959, 1655707, 1657519, 1659349, 1661173, 1662979, 1664807, 1666627, 1668449, 1670281, 1672117, 1673953,
  1675789, 1677593, 1679417, 1681259, 1683103, 1684937, 1686779, 1688623, 1690441, 1692283, 1694129, 1695961, 1697803, 1699651, 1701503, 1703323,
  1705157, 1706989, 1708829, 1710677, 1712531, 1714387, 1716241, 1718083, 1719947, 1721809, 1723669, 1725527, 1727393, 1729261, 1731113, 1732979,
  1734841, 1736711, 1738571, 1740439, 1742309, 1744151, 1746029, 1747903, 1749779, 1751653, 1753519, 1755401, 1757267, 1759133, 1760981, 1762853,
  1764733, 1766617, 1768499, 1770337, 1772227, 1774117, 1776011, 1777891, 1779779, 1781669, 1783553, 1785439, 1787339, 1789223, 1791121, 1793023,
  1794913, 1796803, 1798703, 1800599, 1802503, 1804403, 1806313, 1808207, 1810097, 1811993, 1813901, 1815809, 1817707, 1819603, 1821509, 1823413,
  1825333, 1827253, 1829171, 1831079, 1833001, 1834919, 1836839, 1838761, 1840679, 1842587, 1844503, 1846399, 1848331, 1850257, 1852189, 1854119,
  1856039, 1857971, 1859899, 1861831, 1863769, 1865693, 1867631, 1869563, 1871503, 1873441, 1875373, 1877303, 1879243, 1881181, 1883129, 1885069,
  1887019, 1888963, 1890913, 1892867, 1894817, 1896767, 1898711, 1900667, 1902619, 1904549, 1906511, 1908451, 1910413, 1912373, 1914323, 1916287,
  1918247, 1920211, 1922153, 1924093, 1926053, 1928023, 1929973, 1931933, 1933891, 1935859, 1937833, 1939801, 1941763, 1943743, 1945721, 1947703,
  1949657, 1951633, 1953617, 1955593, 1957573, 1959523, 1961513, 1963471, 1965463, 1967453, 1969447, 1971433, 1973417, 1975409, 1977407, 1979399,
  1981393, 1983389, 1985377, 1987373, 1989353, 1991357, 1993363, 1995359, 1997351, 1999343, 2001353, 2003363, 2005373, 2007359, 2009339, 2011333,
  2013343, 2015359, 2017369, 2019361, 2021381, 2023393, 2025409, 2027423, 2029441, 2031457, 2033461, 2035447, 2037457, 2039467, 2041489, 2043511,
  2045543, 2047571, 2049589, 2051617, 2053643, 2055679, 2057711, 2059747, 2061757, 2063797, 2065829, 2067853, 2069887, 2071921, 2073941, 2075987
]

private def primeCheck (p : ℕ) : Bool :=
  p < 2100000 && 1 < p &&
    (List.range 1500).all fun d => d < 2 || p < d * d || p % d != 0

private def compositeCheck (m : ℕ) : Bool :=
  (List.range 1500).any fun d => 2 <= d && d < m && m % d == 0

private def stepCheck (v w i : ℕ) : Bool :=
  primeCheck w && w <= v + i && v < w &&
    (List.range (v + i - w)).all fun t => compositeCheck (w + 1 + t)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
private theorem prime_of_check {p : ℕ} (h : primeCheck p = true) : p.Prime := by
  simp only [primeCheck, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨hbound, hp1⟩, hall⟩ := h
  by_contra hnot
  have hmf : p.minFac.Prime := Nat.minFac_prime (by omega)
  have hdvd : p.minFac ∣ p := Nat.minFac_dvd p
  have hsq : p.minFac ^ 2 ≤ p := by
    have := Nat.minFac_sq_le_self (by omega) hnot
    simpa [sq] using this
  have hlt : p.minFac < 1500 := by nlinarith
  have hmem : p.minFac ∈ List.range 1500 := List.mem_range.mpr hlt
  have := List.all_eq_true.mp hall _ hmem
  simp only [Bool.or_eq_true, decide_eq_true_eq, bne_iff_ne] at this
  exact Or.elim this
    (fun h => Or.elim h
      (fun h2 => by have := hmf.two_le; omega)
      (fun h3 => by
        have heq : p.minFac ^ 2 = p.minFac * p.minFac := by ring
        omega))
    (fun h4 => h4 (Nat.mod_eq_zero_of_dvd hdvd))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
private theorem not_prime_of_compositeCheck {m : ℕ} (h : compositeCheck m = true) :
    ¬ m.Prime := by
  simp only [compositeCheck, List.any_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    beq_iff_eq] at h
  obtain ⟨d, _, ⟨⟨hd2, hdm⟩, hmod⟩⟩ := h
  intro hp
  have hdvd : d ∣ m := Nat.dvd_of_mod_eq_zero hmod
  rcases hp.eq_one_or_self_of_dvd d hdvd with h1 | h2
  · omega
  · omega

private theorem step_exact {i v w : ℕ} (hi : 1 ≤ i) (ha : a i = v)
    (h : stepCheck v w i = true) : a (i + 1) = w := by
  simp only [stepCheck, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨hprime, hwle⟩, hvw⟩, hall⟩ := h
  have hwprime : w.Prime := prime_of_check hprime
  have hge : w ≤ a (i + 1) := candidate_le (by omega) hwprime (by rw [ha]; omega)
  have hle : a (i + 1) ≤ v + i := by
    have := step_bound (n := i) (by omega)
    rw [ha] at this; exact this
  by_contra hne
  have hgt : w < a (i + 1) := lt_of_le_of_ne hge (Ne.symm hne)
  obtain ⟨t, ht⟩ : ∃ t, a (i + 1) = w + 1 + t := ⟨a (i + 1) - w - 1, by omega⟩
  have htlt : t < v + i - w := by omega
  have hcomp := List.all_eq_true.mp hall t (List.mem_range.mpr htlt)
  rw [← ht] at hcomp
  exact not_prime_of_compositeCheck hcomp (prime_at (by omega))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 12000000 in
private theorem table_check :
    (List.range 511).all (fun k =>
      stepCheck (vals.getD k 0) (vals.getD (k + 1) 0) (k + 1537)) = true := by
  decide +kernel

private theorem a_eq_vals (hstart : a 1537 = 1166041) :
    ∀ i : ℕ, 1537 ≤ i → i ≤ 2048 → a i = vals.getD (i - 1537) 0 := by
  intro i hi
  induction i, hi using Nat.le_induction with
  | base =>
    intro _
    rw [hstart]
    decide
  | succ i hi ih =>
    intro hle
    have hstep := List.all_eq_true.mp table_check (i - 1537)
      (List.mem_range.mpr (by omega))
    have hprev := ih (by omega)
    have h := step_exact (i := i) (v := vals.getD (i - 1537) 0)
      (w := vals.getD ((i - 1537) + 1) 0) (by omega) hprev (by
        have e1 : i - 1537 + 1537 = i := by omega
        rw [e1] at hstep
        exact hstep)
    have e2 : i + 1 - 1537 = (i - 1537) + 1 := by omega
    rw [e2]
    exact h

theorem OMA.solution : OMA.R_oeis_a362527_R2_H1_R1.H4 := by
  intro hstart
  intro i hi1 hi2
  have h1 := a_eq_vals hstart i (by omega) (by omega)
  have h2 := a_eq_vals hstart (i + 1) (by omega) (by omega)
  rw [h1, h2]
  have hstep := List.all_eq_true.mp table_check (i - 1537)
    (List.mem_range.mpr (by omega))
  simp only [stepCheck, Bool.and_eq_true, decide_eq_true_eq] at hstep
  have e2 : i + 1 - 1537 = (i - 1537) + 1 := by omega
  rw [e2]
  obtain ⟨⟨⟨_, _⟩, hvw⟩, _⟩ := hstep
  exact hvw
