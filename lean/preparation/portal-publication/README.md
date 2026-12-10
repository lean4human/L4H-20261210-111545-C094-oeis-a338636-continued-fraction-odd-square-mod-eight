# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s divisibility-by-eight conjecture for the coefficients of OEIS A338636

## Original statement

    Let $A(x)=\sum_{n\ge 0}a(n)x^n$ be the unique formal power series in $\mathbb{Z}[[x]]$ with $A(0)=1$ satisfying the continued fraction
    
    $$
    1=A(x)-\frac{x}{A(x)-\dfrac{3^2x}{A(x)-\dfrac{5^2x}{A(x)-\dfrac{7^2x}{A(x)-\cdots}}}}.
    $$
    
    Hanna conjectured that $8\mid a(n)$ for every integer $n>1$.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A338636 (2020), FORMULA, first line. The defining continued fraction is in NAME.

## Definitions and assumptions

    The coefficients are ordinary coefficients $a(n)=[x^n]A(x)$, starting at $n=0$. For a finite truncation, define
    
    $$
    T_{j,0}=A,\qquad T_{j,d+1}=A-\frac{(2j+1)^2x}{T_{j+1,d}}\qquad(j\ge 1,\ d\ge 0).
    $$
    
    Each $T_{j,d}$ has constant term $1$, so division uses its formal series inverse. At every depth $d$, the defining equation means that $1$ and $A-x/T_{1,d}$ agree in degrees $0$ through $d+1$.
