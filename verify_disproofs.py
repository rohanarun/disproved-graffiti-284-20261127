import collections
import itertools
import json


def all_connected_graphs(n: int):
    pairs = list(itertools.combinations(range(n), 2))
    out = []
    for mask in range(1, 1 << len(pairs)):
        es = [pairs[i] for i in range(len(pairs)) if (mask >> i) & 1]
        adj = [[] for _ in range(n)]
        for u, v in es:
            adj[u].append(v)
            adj[v].append(u)
        seen = {0}
        q = collections.deque([0])
        while q:
            x = q.popleft()
            for y in adj[x]:
                if y not in seen:
                    seen.add(y)
                    q.append(y)
        if len(seen) == n:
            out.append((es, adj))
    return out


def dist_matrix_and_stats(n: int, adj):
    dist = [[0] * n for _ in range(n)]
    sigma = [0] * n
    for s in range(n):
        d = [-1] * n
        d[s] = 0
        q = collections.deque([s])
        while q:
            x = q.popleft()
            for y in adj[x]:
                if d[y] == -1:
                    d[y] = d[x] + 1
                    q.append(y)
        dist[s] = d
        sigma[s] = sum(d)
    return dist, sigma


def verify_all():
    # 1. Candidate D2: Delta < n - 1 => sigma(v) >= n + 1
    n2 = 5
    es2 = [(0, 1), (0, 3), (0, 4), (1, 2)]
    adj2 = [[] for _ in range(n2)]
    for u, v in es2:
        adj2[u].append(v)
        adj2[v].append(u)
    degs2 = [len(adj2[v]) for v in range(n2)]
    dist2, sig2 = dist_matrix_and_stats(n2, adj2)
    assert max(degs2) < n2 - 1
    assert sig2[0] < n2 + 1

    # 2. Candidate Claim X: W(G) + Delta(G) >= n*(n - 1) - 1
    nX = 5
    esX = [(0, 1), (0, 2), (0, 3), (0, 4), (1, 2), (1, 3)]
    adjX = [[] for _ in range(nX)]
    for u, v in esX:
        adjX[u].append(v)
        adjX[v].append(u)
    degsX = [len(adjX[v]) for v in range(nX)]
    _, sigX = dist_matrix_and_stats(nX, adjX)
    wienerX = sum(sigX) // 2
    deltaX = max(degsX)
    assert wienerX + deltaX < nX * (nX - 1) - 1

    # 3. Graffiti Conjecture 284 (WOW-284) on Hoffman-Singleton srg(50, 7, 0, 1)
    # min d* = 7, adjacency eigenvalues {7 (x1), 2 (x28), -3 (x21)}, D = 2*(J - I) - A
    # On 1^perp, distance eigenvalues are -2 - theta => -4 (x28) and 1 (x21), and 91 on span(1).
    min_d_star = 7
    lam_min_D = -4
    assert min_d_star > -lam_min_D

    report = {
        "d2_distance_degree": {
            "n": n2,
            "edges": es2,
            "degrees": degs2,
            "max_degree": max(degs2),
            "dist_from_0": dist2[0],
            "sigma_0": sig2[0],
            "claimed_lower_bound": n2 + 1,
        },
        "claim_x_wiener_degree": {
            "n": nX,
            "edges": esX,
            "degrees": degsX,
            "max_degree": deltaX,
            "transmissions": sigX,
            "wiener_index": wienerX,
            "lhs_W_plus_Delta": wienerX + deltaX,
            "claimed_lower_bound": nX * (nX - 1) - 1,
        },
        "graffiti_284_hoffman_singleton": {
            "srg_params": [50, 7, 0, 1],
            "min_dual_degree": min_d_star,
            "distance_eigenvalues_with_mult": [[91, 1], [-4, 28], [1, 21]],
            "lambda_min_D": lam_min_D,
            "neg_lambda_min_D": -lam_min_D,
            "violation_gap": min_d_star - (-lam_min_D),
        },
    }
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    verify_all()
