# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Clavier–Foissy–López–Paycha Conjectural Statement 6.16 on locality compatibility

## Original statement

    Put $V\times_r W=\{(v,w)\in V\times W : r(v,w)\}$ and let $F=K(V\times_r W)$ be the free vector space on this set. In the free vector space $K(V\times W)$, let $I_{\mathrm{bil}}(V,W)$ be the span of the ordinary additivity and scalar-multiplication relations in each of the two coordinates. Set $I=I_{\mathrm{bil}}(V,W)\cap F$.
    
    For $a,b\in F$, write $s(a,b)$ if every $(v,w)$ in the support of $a$ and every $(v^\prime,w^\prime)$ in the support of $b$ satisfy $r(v,v^\prime)$ and $r(w,w^\prime)$. Is $I$ always locality compatible with $s$? That is, for every $x,y,z\in F$ and $t\in I$, does $s(x,y)\land s(x+t,z)$ imply that there exists $t^\prime\in I$ with $s(x+t^\prime,y)\land s(x+t^\prime,z)$?

## Source or original work

    Pierre J. Clavier, Loïc Foissy, Diego A. López and Sylvie Paycha, Tensor products and the Milnor-Moore theorem in the locality setup, arXiv:2205.14616v1 (29 May 2022). §6.3, Conjectural statement 6.16 (“Pair of locality vector spaces”), printed and PDF p. 38.

## Definitions and assumptions

    Let $K$ be $\mathbb{R}$ or $\mathbb{C}$, and let $E$ be any $K$-vector space. Let $r$ be a symmetric relation on $E$ with $r(0,0)$ such that $\{x\in E : \forall u\in U,\ r(u,x)\}$ is a linear subspace for every subset $U\subseteq E$. Let $V,W\subseteq E$ be any two linear subspaces, equipped with the restrictions of $r$.

## Source attribution

Authors: Pierre J. Clavier, Loïc Foissy, Diego A. López, Sylvie Paycha

Location: §6.3, Conjectural statement 6.16 (“Pair of locality vector spaces”), printed and PDF p. 38.

Clavier, Foissy, López and Paycha posed Conjectural Statement 6.16 in 2022. The cited fixed TrureTuring result refutes the universal compatibility assertion for the componentwise relation in equation (9).

Previous manuscript commit: `14fd3f3bcb1fdbcdfbc42e505d59715195de9f16`

## 中文题面

令 $V\times_r W=\{(v,w)\in V\times W : r(v,w)\}$，并记以它为基的自由向量空间为 $F=K(V\times_r W)$。在自由向量空间 $K(V\times W)$ 中，令 $I_{\mathrm{bil}}(V,W)$ 为两个坐标各自的通常加法关系和数乘关系所张成的子空间。置 $I=I_{\mathrm{bil}}(V,W)\cap F$。

对 $a,b\in F$，若 $a$ 的支集中的每个 $(v,w)$ 与 $b$ 的支集中的每个 $(v^\prime,w^\prime)$ 均满足 $r(v,v^\prime)$ 和 $r(w,w^\prime)$，就记为 $s(a,b)$。问 $I$ 是否总与 $s$ 局部相容？也就是说，对任意 $x,y,z\in F$ 和 $t\in I$，若 $s(x,y)\land s(x+t,z)$，是否存在 $t^\prime\in I$ 使得 $s(x+t^\prime,y)\land s(x+t^\prime,z)$？

## 中文假设

设 $K$ 为 $\mathbb{R}$ 或 $\mathbb{C}$，$E$ 为任意 $K$-向量空间。设 $r$ 是 $E$ 上的对称关系，满足 $r(0,0)$，且对任意子集 $U\subseteq E$，极集 $\{x\in E : \forall u\in U,\ r(u,x)\}$ 是线性子空间。取 $E$ 的任意两个线性子空间 $V,W$，其关系由 $r$ 限制得到。
