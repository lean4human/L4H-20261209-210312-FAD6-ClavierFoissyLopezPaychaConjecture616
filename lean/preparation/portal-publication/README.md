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

    Let $K$ be any field of characteristic zero and $E$ any $K$-vector space. Let $r$ be a symmetric relation on $E$ with $r(0,0)$ such that $\{x\in E : \forall u\in U,\ r(u,x)\}$ is a linear subspace for every subset $U\subseteq E$. Let $V,W\subseteq E$ be any two linear subspaces, equipped with the restrictions of $r$.
