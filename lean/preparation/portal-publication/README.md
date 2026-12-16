# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős–Szekeres products and a stretched-exponential lower bound

## Original statement

    For the allowed exponent tuples, define the unit-circle maximum modulus and its uniform lower threshold by
    
    $$
    M(a_1,\ldots,a_n)=\max_{|z|=1}\left|\prod_{i=1}^{n}(1-z^{a_i})\right|,
    \qquad
    f(n)=\inf_{1\le a_1\le\cdots\le a_n} M(a_1,\ldots,a_n).
    $$
    Thus $f(n)$ is the greatest lower bound that holds for the maximum modulus of every allowed tuple.
    
    Do there exist a real number $\delta>0$ and an integer $N\ge 0$ such that for every integer $n>N$ we have $f(n)>\exp(n^\delta)$?

## Source or original work

    Paul Erdős, Some unsolved problems, Magyar Tud. Akad. Mat. Kutató Int. Közl. 6 (1961), 221–254. Part I, Problem 22, printed page 234, in the paragraph after equation I.22.2.

## Definitions and assumptions

    Let $n\ge 1$ be an integer. The exponents are positive integers with $1\le a_1\le\cdots\le a_n$, so repetitions are allowed. The variable $z$ is complex.

## Source attribution

Authors: Paul Erdős

Location: Part I, Problem 22, printed page 234, first clause of the sentence beginning “It is quite possible”, after equation I.22.2.

Belov and Konyagin refuted this lower bound through their polylogarithmic upper bound for the logarithm of the same threshold, Corollary 0.3 (1996).

Previous manuscript commit: `19054c75c0dc75b7f6345f713b5cf4778f1ce9bd`

## 中文题名

埃尔德什–塞凯赖什乘积的拉伸指数下界

## 中文题面

对允许的指数序列，定义单位圆上的最大模及其统一下界

$$
M(a_1,\ldots,a_n)=\max_{|z|=1}\left|\prod_{i=1}^{n}(1-z^{a_i})\right|,
\qquad
f(n)=\inf_{1\le a_1\le\cdots\le a_n} M(a_1,\ldots,a_n).
$$
因此 $f(n)$ 是所有允许序列的最大模的下确界。

是否存在实数 $\delta>0$ 和整数 $N\ge 0$，使得对每个整数 $n>N$ 均有 $f(n)>\exp(n^\delta)$？

## 中文假设

设 $n\ge 1$ 为整数。指数为满足 $1\le a_1\le\cdots\le a_n$ 的正整数，允许重复。变量 $z$ 取复数。
