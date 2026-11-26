# (H1) does not imply (H2): a counterexample to Manna–Mandal, Problem 7.10(ii)

**Source.** Problem 7.10 of Pallabi Manna and Santanu Mandal, *On the prime index elements graph of finite groups*, [arXiv:2611.27642](https://arxiv.org/abs/2611.27642), Section 7 (Hamiltonicity).

**The graph.** $\Gamma(G)$ has vertex set $G$. Distinct $x, y$ are adjacent when one of $\langle x\rangle, \langle y\rangle$ is a subgroup of prime index in the other.

**Definitions (quoted from the paper's LaTeX).**

> For a $p$-group $P$ and a cyclic subgroup $C\le P$, let $c_P(C)$ be the number of cyclic subgroups of $P$ that contain $C$ as a maximal subgroup; [...] and $N_p(P):=c_P(1)$ is the number of subgroups of order $p$. Let $G=K\times\langle z\rangle$ with $o(z)=2$ and $|K|$ odd. For a prime $p$ dividing $|K|$, let $P$ be the Sylow $p$-subgroup of $K$ and $m_p=|K|/|P|$, and consider the conditions
> (H1) $N_p(P)\le 2m_p$;
> (H2) $c_P(C)\le 2\varphi(|C|)\,m_p-1$ for every cyclic subgroup $1\ne C\le P$.

Theorem 7.6 shows that (H1) and (H2) are necessary for $\Gamma(K\times\mathbb Z_2)$ to be Hamiltonian. Theorem 7.7 shows they are also sufficient when $K = P\times R$ with $R$ cyclic.

**Problem 7.10.**

> Let $K$ be a nilpotent group of odd order. Are conditions (H1) and (H2), for all primes $p$ dividing $|K|$, sufficient for $\Gamma(K\times\mathbb Z_2)$ to be Hamiltonian? Does (H1) imply (H2), as it does for abelian Sylow subgroups (proof of Corollary 7.8(iii))? Does $\Gamma(K\times\mathbb Z_2)$ always have a Hamiltonian cycle when it has a Hamiltonian path?

## Result

> **Answer to the second question: no.** Let $P = \mathrm{SmallGroup}(243,27)$ and $K = P \times C_5$, so $|K| = 1215$. Then (H1) holds for both primes $3$ and $5$, but (H2) fails for $p = 3$.

- $\mathrm{SmallGroup}(243,29) \times C_5$ is a second example of the same order.
- **Order 1215 is the smallest possible** (see below).
- **Consequence.** $R = C_5$ is cyclic, so Theorem 7.7 (or Theorem 7.6 alone) applies. Hence $\Gamma(K\times\mathbb Z_2)$, of order 2430, is **not Hamiltonian**, even though (H1) holds for every prime.

## The counterexample, with numbers you can check

$P = \mathrm{SmallGroup}(243,27)$ is a 3-group of order $3^5$, rank 2 and nilpotency class 4, with $|Z(P)| = 3$.

| Quantity | Value |
|---|---|
| Elements of order 1 / 3 / 9 | 1 / 8 / 234 (exponent 9) |
| $\Omega_1(P)$ | $C_3\times C_3$, so $N_3(P) = 8/2 = 4$ |
| Cyclic subgroups | 44 in total: 1 trivial, 4 of order 3, 39 of order 9 |
| $c_P(Z(P))$ | **30** of the 39 cyclic subgroups of order 9 contain $Z(P)$ as their maximal subgroup |
| The other 3 subgroups of order 3 | share the remaining 9 |

Take $K = P\times C_5$, so $m_3 = 5$:

- **(H1) for $p=3$:** $N_3(P) = 4 \le 2\cdot 5 = 10$. ✓
- **(H2) for $p=3$, $C = Z(P)$:** we need $c_P(C) \le 2\varphi(3)\cdot 5 - 1 = 19$, but $c_P(C) = 30$. ✗
- **$p = 5$:** the Sylow subgroup is $C_5$, with $N_5 = 1 \le 2\cdot 243$ and $c_{C_5}(C_5) = 0$. Both conditions hold.

The failure is robust in $m$: (H2) at $C = Z(P)$ needs $30 \le 4m - 1$, i.e. $m \ge 8$. So $K = P \times C_7$ ($m = 7$, bound 27) fails too. The next admissible value (odd, prime to 3) is $m = 11$, and from there on (H2) holds.

**Why the abelian argument breaks.** For abelian $P$ of rank $r$, the solutions of $y^p = g$ form a coset of $\Omega_1(P)$, so $c_P(C) \le p^{r-1}$; here that bound would be $3$. In $\mathrm{SmallGroup}(243,27)$ the $p$-th power map is far from a homomorphism, and $180$ elements $y$ satisfy $\langle y^3\rangle = Z(P)$. That gives $c_P(Z(P)) = 180/\varphi(9) = 30$.

## Why 1215 is the smallest order

- $K = P$ alone (with $m = 1$) forces $N_p \le 2$, so $P$ is cyclic.
- **$|P| = 3^4$, $m \ge 5$:** (H2) can only fail at some $|C| = 3$ with $c \ge 4m \ge 20$. But $P$ has at most $(81-1-2N)/6 \le 12$ cyclic subgroups of order 9.
- **$|P| = 5^3$, $m = 3$:** failure needs $c \ge 24$, but there are at most 5 cyclic subgroups of order 25.
- **$|P| = 7^3$, $m = 3$:** (H1) forces $N_7 \le 6$, so $N_7 = 1$ and $P$ is cyclic.
- **Other combinations:** these have order at least $1215$, for example $5^4\cdot 3 = 1875$ and $3^5\cdot 7 = 1701$.

The exhaustive scan below confirms that no group of order $3^3$, $3^4$, $5^3$, $5^4$, $5^5$, $7^3$, $7^4$, $11^3$ or $13^3$ gives a violation.

## How it was verified

Everything is in [`gap/`](gap/), written for GAP 4 with its standard SmallGroups library (tested with GAP 4.16.1). Each script ends with `QUIT;`.

| File | What it does |
|---|---|
| `hh.g` | Library. Implements $N_p$ and $c_P(C)$ literally. A cyclic $p$-group $D$ has the unique maximal subgroup $\langle d^p\rangle$, so $c_P(C) = \operatorname{card}\lbrace y\in P : \langle y^p\rangle = C \rbrace /\varphi(p\lvert C\rvert)$. The code checks that this quotient is an integer. |
| `hh_example.g` | The counterexample, checked by two independent methods: `hh.g`, and an explicit list of all cyclic subgroups with `IsSubgroup` containment counts. It also builds $K = P\times C_5$, re-extracts the Sylow 3-subgroup, and repeats the count for $\mathrm{SmallGroup}(243,29)$. Output: `hh_example.out`. |
| `hh_scan.g` | Scans all groups of order $3^3$–$3^6$, $5^3$–$5^5$, $7^3$, $7^4$, $11^3$ and $13^3$ for an admissible $m$ (odd, coprime to $p$) with (H1) true and (H2) false. As a sanity check, it confirms that no abelian group violates, matching Corollary 7.8(iii). Output: `hh_scan.out`. |

**To rerun:**

```sh
cd gap
gap -q hh_example.g     # about 30 s
gap -q hh_scan.g        # about 2 min
```

**What the scan finds:**
- Orders $3^3$, $3^4$ and the other orders above: no violations.
- Order $3^5$: exactly 4 violating groups, #27 and #29 (with $m = 5$) and #54 and #59 (with $m = 7$).
- Order $3^6$: 40 violating groups.
- In every violation, the bad $C$ is a central subgroup of order 3.

## Scope and caveats

- **This answers only the second question of Problem 7.10.** The first question (are (H1) and (H2) together sufficient?) is not addressed: in our example (H2) fails. The third question (does a Hamiltonian path imply a Hamiltonian cycle?) is also open. Theorem 7.9(ii) says a Hamiltonian path forces (H1), which holds here. So the paper's results do not decide whether $\Gamma(K\times\mathbb Z_2)$ has a Hamiltonian path, and we did not search for one.
- The non-Hamiltonicity claim rests on the paper's Theorem 7.6 or 7.7 (necessity), which we did not re-prove. The counterexample to "(H1) ⇒ (H2)" itself is a finite computation and does not depend on any theorem.

---

curated by myself and claude opus 5.5
