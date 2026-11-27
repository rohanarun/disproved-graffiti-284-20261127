namespace Graffiti284Disproof

-- Hoffman-Singleton graph srg(50, 7, 0, 1):
-- 7-regular => min dual degree d* = 7
-- diameter 2, girth 5 => D = 2*(J - I) - A, least distance eigenvalue = -4 => -lambda_min(D) = 4
def minDualDegree : Int := 7
def negLeastDistEigenvalue : Int := 4

theorem graffiti_284_refuted : ¬ (minDualDegree ≤ negLeastDistEigenvalue) := by decide

end Graffiti284Disproof
