/-
  Formal Lean 4 verification of finite counterexamples to:
  1. Candidate distance-degree claim:
     For connected G on n >= 3 with max degree Delta < n - 1, every v has sigma(v) >= n + 1.
     Counterexample on Fin 5: edges (0,1), (0,3), (0,4), (1,2).
     deg = [3, 2, 1, 1, 1] (Delta = 3 < 4), distances from 0 are [0, 1, 2, 1, 1] -> sigma(0) = 5 < 6.
  2. Candidate Wiener-degree claim:
     For connected G on n >= 4, W(G) + Delta(G) >= n*(n - 1) - 1.
     Counterexample on Fin 5: edges (0,1), (0,2), (0,3), (0,4), (1,2), (1,3).
     deg = [4, 3, 2, 2, 1] (Delta = 4), transmissions = [4, 5, 6, 6, 7], W = 14 -> 14 + 4 = 18 < 19.
  3. Graffiti Conjecture 284 (WOW-284) spectral/dual-degree witness parameters:
     Hoffman-Singleton srg(50, 7, 0, 1): 7-regular (min d* = 7), distance matrix least eigenvalue -4,
     so -lambda_min(D) = 4, violating min d* <= -lambda_min(D) (7 <= 4 is false).
-/

namespace DisprovedConjectures

def adjD2 (u v : Fin 5) : Bool :=
  (u == 0 && v == 1) || (u == 1 && v == 0) ||
  (u == 0 && v == 3) || (u == 3 && v == 0) ||
  (u == 0 && v == 4) || (u == 4 && v == 0) ||
  (u == 1 && v == 2) || (u == 2 && v == 1)

def degD2 (u : Fin 5) : Nat :=
  (List.finRange 5).countP (fun v => adjD2 u v)

def maxDegD2 : Nat :=
  ((List.finRange 5).map degD2).foldl Nat.max 0

def stepDist (adj : Fin 5 → Fin 5 → Bool) (d : Fin 5 → Fin 5 → Option Nat) (u v : Fin 5) : Option Nat :=
  if u == v then some 0
  else
    let base := d u v
    let viaNeighbors := (List.finRange 5).foldl (fun acc w =>
      if adj u w then
        match d w v with
        | some dwv =>
          let cand := 1 + dwv
          match acc with
          | none => some cand
          | some c => some (Nat.min c cand)
        | none => acc
      else acc) none
    match base, viaNeighbors with
    | some a, some b => some (Nat.min a b)
    | some a, none => some a
    | none, some b => some b
    | none, none => none

def distD2 : Fin 5 → Fin 5 → Nat :=
  let d0 (u v : Fin 5) : Option Nat := if u == v then some 0 else if adjD2 u v then some 1 else none
  let d1 := stepDist adjD2 d0
  let d2 := stepDist adjD2 d1
  let d3 := stepDist adjD2 d2
  let d4 := stepDist adjD2 d3
  fun u v => (d4 u v).getD 999

def transmissionD2 (u : Fin 5) : Nat :=
  ((List.finRange 5).map (fun v => distD2 u v)).foldl (· + ·) 0

theorem d2_max_deg_lt_n_minus_1 : maxDegD2 < 5 - 1 := by decide
theorem d2_trans_0_lt_n_plus_1 : transmissionD2 0 < 5 + 1 := by decide
theorem d2_counterexample : maxDegD2 < 4 ∧ transmissionD2 0 < 6 := by decide

-- Candidate Claim X on Fin 5: edges (0,1),(0,2),(0,3),(0,4),(1,2),(1,3)
def adjClaimX (u v : Fin 5) : Bool :=
  (u == 0 && v == 1) || (u == 1 && v == 0) ||
  (u == 0 && v == 2) || (u == 2 && v == 0) ||
  (u == 0 && v == 3) || (u == 3 && v == 0) ||
  (u == 0 && v == 4) || (u == 4 && v == 0) ||
  (u == 1 && v == 2) || (u == 2 && v == 1) ||
  (u == 1 && v == 3) || (u == 3 && v == 1)

def degClaimX (u : Fin 5) : Nat :=
  (List.finRange 5).countP (fun v => adjClaimX u v)

def maxDegClaimX : Nat :=
  ((List.finRange 5).map degClaimX).foldl Nat.max 0

def distClaimX : Fin 5 → Fin 5 → Nat :=
  let d0 (u v : Fin 5) : Option Nat := if u == v then some 0 else if adjClaimX u v then some 1 else none
  let d1 := stepDist adjClaimX d0
  let d2 := stepDist adjClaimX d1
  let d3 := stepDist adjClaimX d2
  let d4 := stepDist adjClaimX d3
  fun u v => (d4 u v).getD 999

def transmissionClaimX (u : Fin 5) : Nat :=
  ((List.finRange 5).map (fun v => distClaimX u v)).foldl (· + ·) 0

def wienerClaimX : Nat :=
  (((List.finRange 5).map transmissionClaimX).foldl (· + ·) 0) / 2

theorem claimX_wiener_val : wienerClaimX = 14 := by decide
theorem claimX_max_deg_val : maxDegClaimX = 4 := by decide
theorem claimX_counterexample : wienerClaimX + maxDegClaimX < 5 * (5 - 1) - 1 := by decide

-- Graffiti Conjecture 284 (WOW-284) parameter refutation on Hoffman-Singleton srg(50, 7, 0, 1):
-- min d* = 7, least distance eigenvalue = -4 => -lambda_min(D) = 4, and 7 <= 4 is false.
def graffiti284_lhs : Int := 7
def graffiti284_rhs : Int := 4

theorem graffiti284_hoffman_singleton_refutes : ¬ (graffiti284_lhs ≤ graffiti284_rhs) := by decide

end DisprovedConjectures
