"""Exact library for the Casas-Alvero backward tower, pattern (n-5,1,1,1,1,1).

Conventions (from smwz3dkrn/m6/report.md, Lemma 1.1):
    f monic, deg n, roots alpha_i with multiplicity,
    e_r(beta) := [t^r] prod_i (1 + t (beta - alpha_i)),
    then  f^{(n-r)}(beta) = (n-r)! e_r(beta).
So "rung r" = derivative order n-r.  rung r is served by root beta  <=>  e_r(beta)=0.

Pattern: f = (x-a)^(n-5) * prod_{j=1..5} (x-s_j),  a and s_j distinct, n>=6.
The (n-5)-fold root a serves every rung r >= 6 automatically (n-m+1 = 6), so only
r = 1..5 must be checked.  For r<=5:

    e_r(beta) = sum_{k=0..r} C(n-5,k) (beta-a)^k * e_{r-k}(beta-s_1,...,beta-s_5).

All arithmetic exact over Q(n)[...].
"""
import itertools
import sympy as sp

n = sp.symbols('n')


def elem(c, vals):
    """Elementary symmetric function e_c of the list vals (c-th)."""
    if c < 0 or c > len(vals):
        return sp.Integer(0)
    return sp.expand(sum(sp.prod(cmb) for cmb in itertools.combinations(vals, c)))


def e_r(r, beta, a, simples):
    """e_r(beta) for the pattern family, polynomial in n and the roots."""
    tot = sp.Integer(0)
    for k in range(0, min(r, 5) + 1):
        tot += sp.binomial(n - 5, k) * (beta - a) ** k * elem(r - k, [beta - s for s in simples])
    return sp.expand(tot)


def f_of(a, simples):
    """The family polynomial, symbolic in n."""
    return sp.expand((sp.Symbol('x') - a) ** (n - 5) * sp.prod([sp.Symbol('x') - s for s in simples]))


def centroid_a(simples):
    """a as a function of the simple roots so that the centroid is 0."""
    return sp.expand(-sum(simples) / (n - 5))


def check_e_r(nn, a0, simples0, betas):
    """Compare e_r against direct differentiation for numeric n."""
    x = sp.Symbol('x')
    f = sp.expand((x - a0) ** (nn - 5) * sp.prod([x - s for s in simples0]))
    out = True
    for beta in betas:
        for r in range(1, min(6, nn)):
            lhs = sp.simplify(sp.diff(f, x, nn - r).subs(x, beta) / sp.factorial(nn - r))
            rhs = sp.simplify(e_r(r, beta, a0, simples0).subs(n, nn))
            if sp.simplify(lhs - rhs) != 0:
                print("MISMATCH", nn, beta, r, lhs, rhs)
                out = False
    return out


def C(k):
    """binomial(n,k) as an expanded polynomial in n."""
    num = sp.Integer(1)
    for j in range(int(k)):
        num *= (n - j)
    return sp.expand(num / sp.factorial(int(k)))


def Cshift(c, k):
    """binomial(n-c,k) as an expanded polynomial in n."""
    num = sp.Integer(1)
    for j in range(int(k)):
        num *= (n - c - j)
    return sp.expand(num / sp.factorial(int(k)))
