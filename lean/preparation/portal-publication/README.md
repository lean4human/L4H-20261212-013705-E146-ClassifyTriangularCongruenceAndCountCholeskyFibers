# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Upper triangular congruence orbits and Cholesky fiber counts over finite fields

## Original statement

    Let $T_n(F)$ and $\operatorname{Sym}_n(F)$ be the sets of upper triangular and symmetric $n\times n$ matrices over $F$, respectively. Classify the orbits on $\operatorname{Sym}_n(F)$ under $A\mapsto P^{\mathsf T}AP$, where $P\in T_n(F)$ is invertible. Give one normal form per orbit and prove a criterion that is both necessary and sufficient for two targets to be in the same orbit. For each normal form $C$, including those on the singular boundary, give directly the fiber size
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

    Hongfeng Wu and Kai Zhou, Singular Cholesky Fibers over Finite Fields, arXiv:2609.00533v1, 1 September 2026, Section 8, item (ii), p. 43.

## Definitions and assumptions

    Let $F=\mathbb{F}_q$ be any finite field, of characteristic two or odd characteristic, and let $n\ge 0$. As in the paper, the empty matrix has one upper triangular Cholesky root.

## Source attribution

Authors: Hongfeng Wu, Kai Zhou

Location: Section Eight, item Two, page Forty-Three

Hongfeng Wu and Kai Zhou posed the orbit classification and direct counting question. They proved invariance of the fiber size under upper triangular congruence, an exact first-pivot recurrence for arbitrary symmetric targets, and a product formula on the locus of nonvanishing leading principal minors.

Previous manuscript commit: `908049012d534089530f791bc2bebfc7f048e01b`

## 中文题名

有限域上的上三角合同轨道及 Cholesky 纤维计数

## 中文题面

记 $T_n(F)$ 和 $\operatorname{Sym}_n(F)$ 分别为 $F$ 上的 $n\times n$ 上三角矩阵集合和对称矩阵集合。分类 $\operatorname{Sym}_n(F)$ 在 $A\mapsto P^{\mathsf T}AP$ 作用下的轨道，其中 $P\in T_n(F)$ 可逆。为每条轨道给出唯一正规形，并证明两个目标处在同一轨道的充要判据。对每个正规形 $C$ 直接给出纤维基数，包括奇异边界上的正规形。
$$
\nu_q(C)=\#\{U\in T_n(F)\mid U^{\mathsf T}U=C\}.
$$
分类覆盖所有对称目标，包括 Cholesky 纤维为空的目标。

Lean 目标要求为每个阶数给出有限个条目模式，在相同的特征情形中统一使用。在特征二时，代表元的条目取 $0$ 或 $1$。在奇特征时，条目取 $0$、$1$ 或同一个非零非平方元 $\delta$。解答须给出模式列表并证明完备性与唯一性。直接计数部分采用下列有限特征标和。令 $H=\{(j,k)\mid 1\le j\le k\le n\}$，取任意以 $\mathbb{C}^{\times}$ 为值域的非平凡加性特征标 $\psi$，验证
$$
q^{|H|}\nu_q(C)=
\sum_{b\in F^H}
\psi\!\left(-\sum_{(j,k)\in H} b_{jk}C_{jk}\right)
\prod_{i=1}^{n}
\left(\sum_{x\in F^{n-i+1}}
\psi\!\left(\sum_{i\le j\le k\le n} b_{jk}x_jx_k\right)\right),
$$
其中 $x$ 的坐标下标为 $i,\ldots,n$。等式右侧使用 $C$ 的条目，并对域上的系数和单行向量求和。

## 中文假设

设 $F=\mathbb{F}_q$ 为任意有限域，特征为二或奇素数，且 $n\ge 0$。沿用原文约定，空矩阵有一个上三角 Cholesky 根。

## 中文来源说明

Hongfeng Wu 与 Kai Zhou，《有限域上的奇异 Cholesky 纤维》，arXiv:2609.00533v1，2026 年 9 月 1 日，第 8 节第 (ii) 项，第 43 页。
