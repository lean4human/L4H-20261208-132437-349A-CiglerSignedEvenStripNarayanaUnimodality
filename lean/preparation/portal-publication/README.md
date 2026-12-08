# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Unimodality Question for Signed Narayana Coefficients in Even Strips

## Original statement

    For $0\le j\le n$, put $a_j=[t^j]c_{n+1}^{(2m)}(t)$, keeping every coefficient in this range, including zeros. Is the row $(a_0,\ldots,a_n)$ weakly unimodal for every $m\ge 1$ and $n\ge 0$? That is, does there always exist an integer $p$ with $0\le p\le n$ such that $a_j\le a_{j+1}$ for $0\le j<p$ and $a_{j+1}\le a_j$ for $p\le j<n$?

## Source or original work

    Johann Cigler, Some sequences and number triangles which are related to Narayana polynomials and to q-Narayana polynomials for q=-1, arXiv:2608.03363v2 (2 September 2026). DOI 10.48550/arXiv.2608.03363. §4, p. 20, the sentence immediately before Conjecture 3. Equation (75), p. 16, defines the rows.

## Definitions and assumptions

    Let $m,n$ be integers with $m\ge 1$ and $n\ge 0$. A strip Dyck path of semilength $n+1$ runs from $(0,0)$ to $(2(n+1),0)$ using steps $(1,1)$ and $(1,-1)$, with all heights in $0\le y\le 2m$. Give each up-step weight $1$. The weight of a down-step arriving at height $k$ is the $k$-th term of the periodic sequence $(1,t,-1,-t,1,t,-1,-t,\ldots)$ indexed from $0$. The path weight is the product of its step weights, and $c_{n+1}^{(2m)}(t)\in\mathbb{Z}[t]$ is the sum of those weights over all such paths.
