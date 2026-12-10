# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Constant Depth of Graph Homomorphism Counts (Bogart–Jiménez-Salazar, Question 3.19)

## Original statement

    Do there exist strongly polynomial sequences $(G_q)_{q\ge 0}$ and $(H_n)_{n\ge 0}$ of finite simple graphs, polynomials $f_q\in\mathbb{Q}[x]$ for $q\in\mathbb{N}$, and a numerical degree polynomial $g\in\mathbb{Q}[x]$ of positive degree such that
    $$
    \operatorname{hom}(G_q,H_n)=f_q(n)\qquad(q,n\in\mathbb{N})
    $$
    and the sequence $(f_q)$ has a maximal uniform integer depth?
    
    In this formulation, maximal uniform integer depth means that some integer $d\ge -1$ satisfies the two-level conditions below with depth $d$ on $S=\{q\in\mathbb{N}:g(q)\ge 0\}$ and depth $-1$ outside $S$. For the same $(f_q)$ and $g$, no larger integer $d'>d$ satisfies those conditions with depth $d'$ on $S$.

## Source or original work

    Tristram Bogart and Santiago Jiménez-Salazar, Strongly regular graphs, strongly polynomial sequences, and two-level polynomials, arXiv:2609.32077v1, 25 September 2026, doi:10.48550/arXiv.2609.32077. §3, Question 3.19, printed and PDF p. 14. Definitions 1.1–1.2 and Remark 1.5 are on p. 2. Homomorphism counts are defined at the start of §3 on p. 8, and strong polynomiality in Definition 3.2 on p. 9.

## Definitions and assumptions

    For finite simple graphs $F$ and $A$, $\operatorname{hom}(F,A)$ counts all adjacency-preserving maps from $F$ to $A$. A sequence $(A_t)_{t\ge 0}$ is strongly polynomial if for every fixed finite simple graph $F$ there is a polynomial $p_F\in\mathbb{Q}[x]$ with $\operatorname{hom}(F,A_t)=p_F(t)$ for every $t\in\mathbb{N}$, including zero.
    
    The degree polynomial $g$ takes integer values on all of $\mathbb{Z}$ and is eventually nonnegative. For $q\in S$ the polynomial $f_q$ is nonzero with $\deg f_q=g(q)$. For $q\notin S$ set $f_q=0$. For $q\in S$ and $r\in\mathbb{N}$, let $c_r(q)$ be the coefficient of $x^{g(q)-r}$ in $f_q$ when $r\le g(q)$, and $0$ when $r>g(q)$. The coefficient condition at depth $d$ is that there is a sequence of polynomials $(\phi_r)_{r\ge 0}$ over $\mathbb{Q}$ such that $c_r(q)=\phi_r(q)$ for every $q\in S$ and every $r\in\mathbb{N}$ with $r\le d$.
