# Disproof: Graffiti Conjecture 284 (WOW-284)

**Author:** Rohan Arun (Super Powers AI)

## Claim
For every connected simple graph $G$ of order $n \ge 3$ and girth at least $5$,
$$\min_{v \in V(G)} d^*(v) \le -\lambda_{\min}(D(G))$$

## Counterexample
Hoffman–Singleton graph $\operatorname{srg}(50, 7, 0, 1)$: $7$-regular ($\min d^* = 7$), girth $5$, diameter $2$, and least distance eigenvalue $\lambda_{\min}(D) = -4$, so $-\lambda_{\min}(D) = 4$. Thus $7 \le 4$ fails by $3$.

## Lean 4 Check
```bash
lean Graffiti284Disproof.lean
```
