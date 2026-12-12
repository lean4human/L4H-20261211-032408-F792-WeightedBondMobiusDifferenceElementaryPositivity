# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Elementary positivity of weighted bond Möbius differences (González D’León–Wachs Conjecture 6.21(2))

## Original statement

    Let $G$ be a finite graph with $n$ vertices and $k$ connected components. For every subgraph $H$ of $G$ with the same $n$ vertices and the same $k$ connected components, prove or disprove that the signed difference of their Möbius symmetric functions
    
    $$(-1)^{n-k}(M_G(\mathbf{x})-M_H(\mathbf{x}))$$
    
    is elementary-positive (e-positive).
    
    Equivalently, putting $d=n-k$, are there nonnegative integers $a_\lambda$ for all integer partitions $\lambda\vdash d$ such that
    
    $$(-1)^d(M_G(\mathbf{x})-M_H(\mathbf{x}))=\sum_{\lambda\vdash d} a_\lambda e_\lambda(\mathbf{x})?$$
    
    Here $e_\lambda=\prod_{j=1}^{\ell(\lambda)}e_{\lambda_j}$, where $e_j$ is the elementary symmetric function of degree $j$. The graphs may be disconnected. No chordality or common perfect labeling is assumed.

## Source or original work

    González D’León and Wachs, Weighted bond posets and a new chromatic symmetric function (2026), arXiv version 2608.08692v1, Conjecture 6.21, part (2), pages 49–50. The weighted bond poset and Möbius symmetric function are defined in Sections 5.1 and 5.2, pages 28–32.

## Definitions and assumptions

    For a finite graph $A=(V,E)$, the bond lattice consists of the set partitions of $V$ whose blocks induce connected subgraphs. For $r\in\mathbb{Z}_{>0}\cup\{\infty\}$, an element of the r-weighted bond poset $\Pi_A^r$ is such a partition with a weight $\nu_B$ on each block $B$. The weight is a weak r-composition of $|B|-1$, with finite support in the infinite-color case.
    
    Order weighted partitions by refinement of the underlying partitions together with the coordinatewise weight condition. An upper block $B$ has weight at least the sum of the weights of the lower blocks contained in $B$,
    
    $$\nu_B\geq \sum_{C\subseteq B}\mu_C,$$
    
    where the sum is over lower partition blocks $C$. The minimum $\hat{0}$ is the singleton partition with all weights zero. The maximal elements have underlying blocks equal to the connected components of $A$. If $w(\pi)=\sum_{B\in\pi}\nu_B$, define
    
    $$M_A(\mathbf{x})=\sum_{\pi\in\operatorname{Max}(\Pi_A^\infty)}\mu_{\Pi_A^\infty}(\hat{0},\pi)\,\mathbf{x}^{w(\pi)},\qquad \mathbf{x}^{w}=\prod_{i\geq 1}x_i^{w(i)}.$$
    
    The incidence Möbius value on the lower interval is determined by
    
    $$\sum_{\hat{0}\leq\sigma\leq\pi}\mu_{\Pi_A^r}(\hat{0},\sigma)=\begin{cases}1&\pi=\hat{0},\\0&\pi\ne\hat{0}.\end{cases}$$
    
    For each positive integer $r$, padding weights with zeros preserves lower intervals. Thus
    
    $$M_A(x_1,\ldots,x_r,0,\ldots)=\sum_{\pi\in\operatorname{Max}(\Pi_A^r)}\mu_{\Pi_A^r}(\hat{0},\pi)\prod_{i=1}^r x_i^{w(\pi)(i)}.$$
    
    The degree of this homogeneous symmetric function is the number of vertices minus the number of connected components. Elementary positivity requires nonnegative coefficients in the elementary basis, with zero permitted. The coefficient family in the displayed elementary expansion is independent of the finite number of colors. For degree zero the empty partition gives the unit basis element.

## Source attribution

Authors: Rafael S. González D’León, Michelle L. Wachs

Location: Conjecture 6.21, part (2), arXiv:2608.08692v1, pages 49–50.

González D’León and Wachs formulated the conjecture and proved the comparison for perfectly labeled chordal graphs in Corollary 6.20. The unrestricted comparison is posed as a conjecture in the fixed source.

Previous manuscript commit: `9e70456d07c2d0693c070dc2051d22a961f374eb`

## 中文题面

设 $G$ 为有 $n$ 个顶点、$k$ 个连通分量的有限图。对 $G$ 的每一个具有相同 $n$ 个顶点和相同 $k$ 个连通分量的子图 $H$，证明或否证其莫比乌斯对称函数的符号修正差

$$(-1)^{n-k}(M_G(\mathbf{x})-M_H(\mathbf{x}))$$

为初等正（e-正）。

等价地，令 $d=n-k$，是否存在以 $d$ 的整数分拆 $\lambda\vdash d$ 为下标的非负整数 $a_\lambda$，满足下列等式？

$$(-1)^d(M_G(\mathbf{x})-M_H(\mathbf{x}))=\sum_{\lambda\vdash d} a_\lambda e_\lambda(\mathbf{x})$$

其中 $e_\lambda=\prod_{j=1}^{\ell(\lambda)}e_{\lambda_j}$，$e_j$ 为 $j$ 次初等对称函数。图允许不连通，且不要求为弦图或具有共同完美标号。
