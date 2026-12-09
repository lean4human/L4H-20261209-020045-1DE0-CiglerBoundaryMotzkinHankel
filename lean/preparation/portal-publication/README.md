# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture 2.1 on Hankel determinants of boundary-weighted Motzkin paths

## Original statement

    For every positive integer $m$, there exists a polynomial $R_m\in\mathbb Z[t,s][x]$ satisfying the following identity in $\mathbb Z[t,s][[x]]$ and the displayed degree condition.
    
    $$
    \sum_{n\ge 0}d_m(n,t,s)x^n
    =\frac{R_m(x,t,s)}
    {\displaystyle\prod_{j=0}^{\lfloor m/2\rfloor}
     A_{0,m-2j}(x,t)^{1+j(m-j)}},
    \qquad
    \deg_x R_m=\binom{m+1}{3}+1.
    $$

## Source or original work

    Johann Cigler, Some remarks and conjectures about Hankel determinants of polynomials which are related to Motzkin paths, arXiv:2204.09910v4 (2022), DOI 10.48550/arXiv.2204.09910. Section 2, p. 9, Conjecture 2.1 and equation (2.3). The path and determinant conventions are in Section 1, pp. 1–2.

## Definitions and assumptions

    The weights $t$ and $s$ are independent indeterminates. For nonnegative integers $\ell$ and $k$, let $M_{\ell,k}(t,s)$ be the sum of the weights of paths from $(0,0)$ to $(\ell,k)$ that stay at nonnegative height and use steps $(1,1)$, $(1,-1)$ and $(1,0)$. A path weight is the product of its step weights. The up and down steps have weight $1$, and a horizontal step has weight $s$ at height $0$ and $t$ at positive height. The empty path has weight $1$. For $n\ge 0$, use the height-zero column to define the Hankel determinant.
    
    $$
    d_m(n,t,s)=\det\bigl(M_{m+i+j,0}(t,s)\bigr)_{0\le i,j<n},
    \qquad d_m(0,t,s)=1.
    $$
    
    The factors use the Lucas polynomials of the paper.
    
    $$
    L_0(t)=2,\qquad L_1(t)=t,\qquad L_{r+2}(t)=tL_{r+1}(t)-L_r(t),
    $$
    $$
    A_{0,0}(x,t)=1-x,\qquad A_{0,r}(x,t)=1-L_r(t)x+x^2\quad(r>0).
    $$
    
    The denominator has constant coefficient $1$ in $x$. Division means multiplication by its formal power series inverse. The degree is taken before specializing $t$ or $s$.
