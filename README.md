# Formal & Computational Verification of Disproved Graph Conjectures

**Author:** Rohan Arun (Super Powers AI)

This repository contains machine-checked Lean 4 (`decide` proofs) and standalone Python verification for counterexamples to three graph distance/spectral claims:

1. **Candidate Distance–Degree Claim ($\Delta < n - 1 \implies \sigma(v) \ge n + 1$):**
   * Counterexample on `Fin 5` with edges `(0,1), (0,3), (0,4), (1,2)`.
   * $\Delta = 3 < 4$, distances from `0` are `[0, 1, 2, 1, 1]`, giving $\sigma(0) = 5 < 6$.
2. **Candidate Wiener–Degree Claim ($W(G) + \Delta(G) \ge n(n - 1) - 1$):**
   * Counterexample on `Fin 5` with edges `(0,1), (0,2), (0,3), (0,4), (1,2), (1,3)`.
   * $\Delta = 4$, transmissions `[4, 5, 6, 6, 7]`, $W = 14$, giving $14 + 4 = 18 < 19$.
3. **Graffiti Conjecture 284 (WOW-284) Spectral / Dual-Degree Bound ($\min_v d^*(v) \le -\lambda_{\min}(D)$):**
   * Hoffman–Singleton graph $\operatorname{srg}(50, 7, 0, 1)$ is $7$-regular ($\min d^* = 7$), has diameter $2$, and has distance matrix least eigenvalue $\lambda_{\min}(D) = -4$, so $-\lambda_{\min}(D) = 4$ and $7 \le 4$ fails by $3$.

## Verification

```bash
lean DisprovedConjectures.lean
python3 verify_disproofs.py
```
