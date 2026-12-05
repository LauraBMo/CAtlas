"""Consolidated verification of Theorem A (pattern (n-5,1,1,1,1,1), (n-5)-fold root at the centroid).
Run: python3 verify_case2.py     (about 10 minutes, exact arithmetic, no floating point).

Case II setup: f = x^(n-5) Q(x), Q(x) = prod_{j=1..5}(x-s_j), s_j distinct nonzero, sum s_j = 0.
e_r(beta) = [t^r] prod_i (1+t(beta-alpha_i)) = f^(n-r)(beta)/(n-r)!   (Lemma 1.1 of smwz3dkrn/m6)
rung r is witnessed iff some root beta has e_r(beta)=0;  the (n-5)-fold root 0 witnesses rungs>=6.
Only rungs 2,3,4,5 matter.  e_5(0) = -e_5(s) != 0, so rung 5 needs a simple root.
Normalisations: e_5=1 (Phase A/B) or "1 is a root" when the rung-2 witness is scaled to 1 (Branch A/B).
"""
import sympy as sp
from ca import n, C, Cshift
PASS=[]
def note(tag, ok, extra=""):
    PASS.append((tag,bool(ok))); print(("PASS " if ok else "FAIL ")+tag+("  "+extra if extra else ""), flush=True)
def introots(e):
    e=sp.expand(e)
    if e==0: return None
    P=sp.Poly(e,n); c0=P.all_coeffs()[-1]
    if c0==0: return "const0"
    ds=sp.divisors(int(abs(c0)))
    return sorted({int(d) for d in ds}|{-int(d) for d in ds} if True else set())
def roots_upto(e):
    """integer roots of e, factor by factor (each factor made integral & primitive, then the rational
    root theorem).  Handles rational coefficients and large constant terms."""
    e=sp.expand(e)
    if e==0: return ["zero"]
    roots=set()
    for g,ex in sp.factor_list(e)[1]:
        g=sp.expand(g); G=sp.Poly(g,n)
        if G.degree()==0: continue
        den=sp.lcm([sp.denom(c) for c in G.all_coeffs()])
        Q=sp.Poly(sp.expand(g*den),n); cs=Q.all_coeffs(); cont=cs[0]
        for c in cs[1:]: cont=sp.gcd(cont,c)
        Q=sp.Poly(sp.expand(Q.as_expr()/cont),n); c0=Q.all_coeffs()[-1]
        if c0==0: roots.add(0); continue
        ds=sp.divisors(int(abs(c0)))
        for d in ds:
            d=int(d)
            if Q.eval(d)==0: roots.add(d)
            if Q.eval(-d)==0: roots.add(-d)
    return sorted(roots)

# ---------- 0. framework ----------
x,e3,e4,w,u = sp.symbols('x e3 e4 w u')
ok=True
from ca import e_r, check_e_r
for (nn,a0,ss) in [(6,0,[1,2,3,4,5]),(7,0,[-1,2,3,-2,5]),(9,0,[1,-1,2,-2,3])]:
    ok = ok and check_e_r(nn, a0, ss, list(ss)+[sp.Rational(1,3)])
note("framework: e_r(beta)=f^(n-r)(beta)/(n-r)! on the pattern family", ok)

# ---------- 1. Phase A: e2=0, e3=0 ----------
c4,c5 = C(4),C(5)
A = sp.expand(-(1-c4)*(c5-1)); B = sp.expand(c4*(c5-n+4))
P = sp.expand(A**5 - c4*A*B**4 + (c4-1)*B**5)
r = roots_upto(P)
note("Phase A (e2=e3=0, e4!=0): Lambda-condition has no integer root >= 6", all(isinstance(k,int) and k<6 for k in r), str(r))
note("Phase A: Lambda=1 (witness=rung-4 root) impossible", all(isinstance(k,int) and k<6 for k in roots_upto(sp.expand(A-B))))
note("Phase A: pentagon sub-case e4=0 fails rung 5: c4-4c5-1 < 0 for n>=6",
     all(sp.expand(c4-4*c5-1).subs(n,k)<0 for k in range(6,40)) and sp.simplify(sp.expand(c4-4*c5-1)-(c4*(21-4*n)/5-1))==0)

# ---------- 2. Phase B: e2=0, e3!=0 ----------
e3s = C(3)
e4s = sp.expand(-C(4)*w**4 + (n-3)*e3s*w)
e5s = sp.expand(1-e3s+e4s)
Q  = sp.expand(x**5 - e3s*x**2 + e4s*x - e5s)
d  = sp.expand(sp.binomial(n-3,2).expand(func=True))
L5 = sp.expand(e3s*x**2*(C(5)-d) + e4s*x*(n-4-C(5)) + e5s*(C(5)-1))
R  = sp.expand(sp.resultant(sp.Poly(Q,x), sp.Poly(L5,x)))
G  = sp.expand(sp.resultant(sp.Poly(sp.expand(Q.subs(x,w)),w), sp.Poly(R,w)))
r = roots_upto(G)
note("Phase B (e2=0, e3!=0): eliminant has no integer root >= 6", all(isinstance(k,int) and k<6 for k in r), str(r))

# ---------- 3. Branch A of e2!=0: e3=0 ----------
e5 = sp.expand(1 - C(2))
Q0 = sp.expand(x**5 - C(2)*x**3 - e5)
E50 = sp.expand(C(5)*x**5 - sp.binomial(n-2,3).expand(func=True)*C(2)*x**3 - e5)
R0 = sp.expand(sp.resultant(sp.Poly(Q0,x), sp.Poly(sp.expand(E50 - C(5)*Q0),x)))
r = roots_upto(R0)
note("Branch A, sub-case e4=0: no integer root >= 6", all(isinstance(k,int) and k<6 for k in r), str(r))
def build(e3v,e4v):
    e5 = sp.expand(1 - C(2) - e3v + e4v)
    Q  = sp.expand(x**5 - C(2)*x**3 - e3v*x**2 + e4v*x - e5)
    E4 = sp.expand(C(4)*x**4 - sp.binomial(n-2,2).expand(func=True)*C(2)*x**2 - (n-3)*e3v*x + e4v)
    E5 = sp.expand(C(5)*x**5 - sp.binomial(n-2,3).expand(func=True)*C(2)*x**3
                   - sp.binomial(n-3,2).expand(func=True)*e3v*x**2 + (n-4)*e4v*x - e5)
    return Q,E4,sp.expand(E5 - C(5)*Q)
Qa,E4a,L5a = build(e3,e4)
Q0,E40,L50 = build(0,e4)
R4=sp.expand(sp.resultant(sp.Poly(Q0,x),sp.Poly(E40,x)))
R5=sp.expand(sp.resultant(sp.Poly(Q0,x),sp.Poly(L50,x)))
GA=sp.expand(sp.resultant(sp.Poly(R4,e4), sp.Poly(R5,e4)))
r=roots_upto(GA)
note("Branch A (e2!=0, e3=0, e4!=0): no integer root >= 6", all(isinstance(k,int) and k<6 for k in r), str(r))

# ---------- 4. Branch B of e2!=0: e3!=0 ----------
e3u = sp.expand(C(3)*(u**3-3*u))
e4u = sp.expand(e3u*(u+1) - (u**4+u**3+u**2+u+1) + C(2)*(u**2+u+1))
e5u = sp.expand(1 - C(2) - e3u + e4u)
Qu  = sp.expand(x**5 - C(2)*x**3 - e3u*x**2 + e4u*x - e5u)
quo, rem = sp.div(sp.Poly(Qu,x), sp.Poly(sp.expand((x-1)*(x-u)),x), x)
ok = sp.expand(rem.as_expr())==0
Ru = sp.expand(quo.as_expr())
E4u = sp.expand(C(4)*x**4 - sp.binomial(n-2,2).expand(func=True)*C(2)*x**2 - (n-3)*e3u*x + e4u)
E5u = sp.expand(C(5)*x**5 - sp.binomial(n-2,3).expand(func=True)*C(2)*x**3
                - sp.binomial(n-3,2).expand(func=True)*e3u*x**2 + (n-4)*e4u*x - e5u)
L5u = sp.expand(E5u - C(5)*Qu)
A4 = [sp.expand(E4u.subs(x,1)), sp.expand(E4u.subs(x,u)), sp.expand(sp.resultant(sp.Poly(Ru,x),sp.Poly(E4u,x)))]
A5 = [sp.expand(L5u.subs(x,1)), sp.expand(L5u.subs(x,u)), sp.expand(sp.resultant(sp.Poly(Ru,x),sp.Poly(L5u,x)))]
ok2=True; allroots=[]
for f4 in A4:
    for f5 in A5:
        Gg=sp.expand(sp.resultant(sp.Poly(f4,u), sp.Poly(f5,u)))
        rr=roots_upto(Gg); allroots += rr
        if any(isinstance(k,int) and k>=6 for k in rr): ok2=False
note("Branch B (e2!=0, e3!=0): all 9 witness combinations have no integer root >= 6",
     ok and ok2, str(sorted(set(allroots))))
print("\n==== %d/%d checks passed ====" % (sum(1 for _,o in PASS if o), len(PASS)))
