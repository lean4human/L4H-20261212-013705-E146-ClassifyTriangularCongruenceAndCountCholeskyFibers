# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Upper triangular congruence orbits and Cholesky fiber counts over finite fields

## Original statement

    Let $T_n(F)$ and $\operatorname{Sym}_n(F)$ be the sets of upper triangular and symmetric $n	imes n$ matrices over $F$, respectively. Classify the orbits on $\operatorname{Sym}_n(F)$ under $A\mapsto P^{\mathsf T}AP$, where $P\in T_n(F)$ is invertible. Give one normal form per orbit and prove a criterion that is both necessary and sufficient for two targets to be in the same orbit. For each normal form $C$, including those on the singular boundary, give directly the fiber size
    $$
    \nu_q(C)=\#\{U\in T_n(F)\mid U^{\mathsf T}U=C\}.
    $$
    The classification applies to every symmetric target, including those with empty Cholesky fiber.
    
    The Lean target asks for finite lists of entry patterns for each order, uniform within each characteristic case. In characteristic two the representatives use $0$ and $1$. In odd characteristic they use $0$, $1$ and one nonzero nonsquare $\delta$. The solution must specify the lists and prove completeness and uniqueness. For the direct count, the Lean target uses the following finite character sum. Set $H=\{(j,k)\mid 1\le j\le k\le n\}$, and let $\psi$ be any nontrivial additive character of $F$ with values in $\mathbb{C}^{\times}$. Verify
    $$
    q^{|H|}\nu_q(C)=
    \sum_{b\in F^H}
    \psi\!\left(-\sum_{(j,k)\in H} b_{jk}C_{jk}\right)
    \prod_{i=1}^{n}
    \left(\sum_{x\in F^{n-i+1}}
    \psi\!\left(\sum_{i\le j\le k\le n} b_{jk}x_jx_k\right)\right),
    $$
    where the coordinates of $x$ are indexed by $i,\ldots,n$. This formula uses the entries of $C$ and sums over field coefficients and individual row vectors.

## Source or original work

    Hongfeng Wu and Kai Zhou, Singular Cholesky Fibers over Finite Fields, 2026, Section Eight, item Two, page Forty-Three.

## Definitions and assumptions

    Let $F=\mathbb{F}_q$ be any finite field, of characteristic two or odd characteristic, and let $n\ge 0$. As in the paper, the empty matrix has one upper triangular Cholesky root.
