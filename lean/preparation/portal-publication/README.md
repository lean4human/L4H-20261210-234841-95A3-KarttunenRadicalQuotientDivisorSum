# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karttunen’s radical quotient and divisor-sum conjecture

## Original statement

    For a positive integer $n$, let $\operatorname{rad}(n)$ be the product of the distinct prime divisors of $n$, and let $q(n)$ be the least prime that does not divide $n$. Write $\mathbb P$ for the set of primes. The sums of the positive unitary divisors and positive squarefree divisors are
    
    $$U(n)=\sum_{\substack{d\mid n\\\gcd(d,n/d)=1}}d,\qquad S(n)=\sum_{\substack{d\mid n\\\forall p\in\mathbb P,\ p^2\nmid d}}d.$$
    
    Prove the following implication for every positive integer.
    
    $$\frac{n}{\operatorname{rad}(n)}<q(n)\quad\Longrightarrow\quad 2n\le U(n)+S(n).$$

## Source or original work

    Antti Karttunen, November 6, 2026. The conjecture appears in the second formula entry of OEIS A401714 (archived line 9) and the third formula entry of OEIS A401715 (archived line 10).

## Definitions and assumptions

    The variable $n$ ranges over all positive integers. Both divisor sums include $1$. The empty product gives $\operatorname{rad}(1)=1$.
