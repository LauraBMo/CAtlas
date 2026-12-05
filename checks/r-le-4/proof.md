# The Casas–Alvero conjecture for polynomials with a root of multiplicity at least $n-4$

*A self-contained proof of the " $R\le 4$ " theorem, with one reproducible exact verifier.*

---

## 0. Statement

Throughout, $f\in\mathbb C[x]$ is **monic** of degree $n\ge 2$ with roots $\alpha_1,\dots,\alpha_n$ listed with
multiplicity, and $f^{(k)}$ denotes the $k$-th formal derivative. Following Casas–Alvero [CA] we say that $f$
satisfies the **CA hypothesis** if

$$\deg\gcd\bigl(f,f^{(k)}\bigr)>0\qquad\text{for every }1\le k\le n-1. \tag{0.1}$$

**Theorem A (main theorem; " $R\le4$ ").**
*Let $f\in\mathbb C[x]$ be monic of degree $n\ge2$ and satisfy (0.1). If $f$ has a root of multiplicity at least
$n-4$, then $f=(x-a)^n$ for some $a\in\mathbb C$.*

Equivalently: writing $m_{\max}(f)$ for the largest multiplicity of a root of $f$ and $R:=n-m_{\max}(f)$, a
polynomial satisfying (0.1) with $R\le 4$ is a pure $n$-th power. All multiplicity patterns with $R\le 4$ are
settled: the partitions of $R$ are handled in §4–§8.

**Status.** This is a theorem about a special class of polynomials, not a proof of the Casas–Alvero conjecture.
The conjecture itself remains open as far as this document is concerned. No literature-priority claim is made
here; the only external input used is the statement of the problem, which is [CA].

**Reproducibility.** Every step of the argument that is not a hand computation is verified, in exact integer /
rational arithmetic and without floating point, by the single script `verify.py` in this directory
(`python3 verify.py`, 69 checks, all PASS, ≈10 s). §10 explains precisely which steps are computer-assisted
and how a reader can check them by hand; §11 lists the limits.

---

## 1. The backward tower

For $\beta\in\mathbb C$ and $0\le r\le n$ put

$$e_r(\beta):=[t^r]\prod_{i=1}^{n}\bigl(1+t(\beta-\alpha_i)\bigr),\qquad e_0(\beta)=1. \tag{1.1}$$

**Lemma 1.1 (derivative identity).** For all $\beta\in\mathbb C$ and $0\le r\le n$,
$$f^{(n-r)}(\beta)=(n-r)!\,e_r(\beta).$$

*Proof.* Expand $f(\beta+y)=\prod_i (y+\beta-\alpha_i)=\sum_{m=0}^{n}e_{n-m}(\beta)y^{m}$ (Vieta applied to the
monic polynomial $y\mapsto f(\beta+y)$), and also $f(\beta+y)=\sum_m f^{(m)}(\beta)y^m/m!$. Compare the
coefficients of $y^m$ and put $m=n-r$. $\square$

**Lemma 1.2 (closed form).** $\sum_r e_r(\beta)t^r=t^nf(\beta+1/t)$, and for $0\le r\le n$

$$e_r(\beta)=\sum_{j=0}^{r}(-1)^j e_j(\alpha)\binom{n-j}{r-j}\beta^{\,r-j}, \tag{1.2}$$

where $e_j(\alpha)$ are the elementary symmetric functions of the multiset of roots,
$f(x)=\sum_{j=0}^n(-1)^je_j(\alpha)x^{n-j}$.

*Proof.* $\prod_i(1+t(\beta-\alpha_i))=\prod_i t(\beta+1/t-\alpha_i)=t^nf(\beta+1/t)$. For (1.2), write
$1+t(\beta-\alpha_i)=(1+t\beta)-t\alpha_i$ and expand
$\prod_i\bigl((1+t\beta)-t\alpha_i\bigr)=\sum_j(-t)^je_j(\alpha)(1+t\beta)^{n-j}$; take the coefficient of $t^r$.
$\square$

If $\beta$ is a root of $f$, the factor $1+t(\beta-\alpha_i)$ with $\alpha_i=\beta$ equals $1$, so $e_r(\beta)$ is
the $r$-th elementary symmetric function of the distances from $\beta$ to the *other* roots.

**Corollary 1.3 (the tower).** If (0.1) holds, then for every $r\in\{1,\dots,n-1\}$ there is a root $\beta$ of
$f$ with $e_r(\beta)=0$.

*Proof.* Take $k=n-r$ and a common root $\beta$ of $f$ and $f^{(n-r)}$; apply Lemma 1.1. $\square$

**Corollary 1.4 (automatic rungs).** If $\beta$ is a root of multiplicity $\mu$, then $e_r(\beta)=0$ for all
$r>n-\mu$. Hence, with $m:=m_{\max}(f)$, the conditions with $r>n-m$ are automatically satisfied (by a root of
maximal multiplicity) and only $r=1,\dots,n-m$ carry information.

*Proof.* In $\prod_i(1+t(\beta-\alpha_i))$ exactly $\mu$ factors equal $1$, so the product has degree $n-\mu$.
$\square$

So (0.1) is equivalent to: **for every $r=1,\dots,n-m$ there is a root $\beta$ with $e_r(\beta)=0$.** We call
such a $\beta$ an *$r$-witness*.

**Lemma 1.5 (affine covariance).** Let $\lambda\in\mathbb C^*$, $\mu\in\mathbb C$ and
$g(x):=\lambda^nf\bigl((x-\mu)/\lambda\bigr)$ (monic, with roots $\mu+\lambda\alpha_i$). Then
$g^{(k)}(x)=\lambda^{n-k}f^{(k)}((x-\mu)/\lambda)$ and $e_r^{\,g}(\mu+\lambda\beta)=\lambda^r e_r^{\,f}(\beta)$
for all $r$. Hence (0.1) and the whole vanishing pattern $\{\beta:e_r(\beta)=0\}$ are transported by affine maps.

*Proof.* Immediate from (1.1): $1+t(\mu+\lambda\beta-(\mu+\lambda\alpha_i))$ has the same $\beta$-part scaled.
$\square$

**Lemma 1.6 ($r=1$).** $e_1(\beta)=n\beta-s_1$, where $s_j:=\sum_i\alpha_i^j$. Hence the rung $r=1$ of (0.1)
says exactly that the centroid $c:=s_1/n$ is a root of $f$.

---

## 2. The centroid-zero frame

By Lemma 1.5 we may translate the centroid to $0$ (and the rung $r=1$ then holds automatically, since $0$ is a
root). Throughout §§4–8 we assume

$$s_1=0,\qquad f(x)=x^{m}\prod\nolimits_{\text{other roots}}(x-\rho),\quad m=m_{\max}(f)\ge 1,$$

so $0$ is a root of multiplicity $m$ and only $r\le R=n-m$ must be checked.

Newton's identities with $s_1=0$ give $e_1(\alpha)=0$, $e_2(\alpha)=-s_2/2$, $e_3(\alpha)=s_3/3$,
$e_4(\alpha)=(s_2^2/2-s_4)/4$. Substituting in (1.2):

$$e_1(\beta)=n\beta, \tag{2.1}$$
$$e_2(\beta)=\binom n2\beta^2-\frac{s_2}{2}, \tag{2.2}$$
$$e_3(\beta)=\binom n3\beta^{3}-\frac{(n-2)s_2}{2}\,\beta-\frac{s_3}{3}, \tag{2.3}$$
$$e_4(\beta)=\binom n4\beta^{4}-\binom{n-2}{2}\frac{s_2}{2}\beta^{2}-\frac{(n-3)s_3}{3}\,\beta+\frac{s_2^2/2-s_4}{4}. \tag{2.4}$$

**Lemma 2.5 (the $r=2$ dichotomy).** Assume $s_1=0$ and $s_2=A:=n(n-1)$. Then the $r=2$ witness is $\pm1$. More
generally, with $s_1=0$ the rung $r=2$ says: *some root $\beta$ satisfies $n(n-1)\beta^2=s_2$.* Consequently,
after scaling (Lemma 1.5),

* if $s_2=0$, the $r=2$ witness is the centroid $\beta=0$;
* if $s_2\ne0$, we may and will scale so that $\beta=1$ is a root and $s_2=n(n-1)$.

*Proof.* By (2.2), $e_2(\beta)=0\iff n(n-1)\beta^2=s_2$. If $s_2\ne0$ the witness is $\beta\ne0$; scale by
$\lambda=1/\beta$. $\square$

---

## 3. A completeness device

In §7 we shall analyse a *family* $f_\tau$ that contains all polynomials of the pattern under consideration but
also degenerate members (fewer distinct roots, coincident roots). The following triviality is used repeatedly
and is what makes such an analysis legitimate.

**Lemma 3.1.** Let $\mathcal P$ be a multiplicity pattern and let $\mathcal F$ be any family of monic
degree-$n$ polynomials containing every polynomial with pattern $\mathcal P$. If no member of $\mathcal F$
satisfies (0.1), then no polynomial with pattern $\mathcal P$ satisfies (0.1).

*Proof.* Immediate. $\square$

---

## 4. At most three distinct roots

**Theorem 4.1.** Let $f$ be monic of degree $n\ge2$ with at most three distinct roots. If $f$ satisfies (0.1),
then $f=(x-a)^n$.

*Proof.* By Lemmas 1.5 and 1.6 assume $s_1=0$ and $0$ is a root; write the roots as $0$ (multiplicity $m\ge1$),
$b$ (multiplicity $p$) and $c$ (multiplicity $q$), where $q=0$ is allowed when there are only two distinct
roots, and $b,c\ne0$ are distinct.

*If $q=0$:* $0=s_1=pb$ with $p\ge1$ forces $b=0$, contradicting distinctness. So either $f=x^n$, or $p,q\ge1$.
In the latter case $n=m+p+q\ge p+q+1\ge3$, so the rung $r=2$ is part of the hypothesis (0.1). From $pb+qc=0$,

$$s_2=pb^2+qc^2=pb^2+q\frac{p^2b^2}{q^2}=pb^2\frac{p+q}{q}\ \ne 0 .$$

By Lemma 2.5 a root $\beta\in\{0,b,c\}$ satisfies $n(n-1)\beta^2=s_2$. The case $\beta=0$ is excluded by
$s_2\ne0$. For $\beta=b$ (note $b\ne0$) the equation is equivalent to $q\,n(n-1)=p(p+q)$; for $\beta=c$ to
$p\,n(n-1)=q(p+q)$. Since $n\ge p+q+1$,

$$n(n-1)\ \ge\ (p+q+1)(p+q)\ >\ p(p+q)\quad\text{and}\quad >\ q(p+q),$$

because $p+q+1>p$ and $p+q+1>q$. Multiplying by $q\ge1$, resp. $p\ge1$, both equations are impossible. Hence
no root witnesses $r=2$, (0.1) fails, and the only admissible $f$ is a pure power. $\square$

---

## 5. Four distinct roots of type $(n-3,1,1,1)$

**Theorem 5.1.** Let $n\ge4$ and let $f$ be monic of degree $n$ with exactly four distinct roots and
multiplicities $(n-3,1,1,1)$. Then (0.1) forces $f=(x-a)^n$.

*Proof.* Write the roots as $0$ (multiplicity $m=n-3\ge1$) and $u,v,w$, distinct and non-zero; assume $s_1=0$,
so $u+v+w=0$. Here $R=n-m=3$, so only $r=1,2,3$ matter; $r=1$ holds (Lemma 1.6). Put $A=n(n-1)$ and
$s_2=u^2+v^2+w^2$.

**Case 1: $s_2=0$.** Then $e_2(\alpha)=uv+vw+wu=\tfrac12\bigl((u+v+w)^2-s_2\bigr)=0$, so the cubic with roots
$u,v,w$ is $z^3-uvw$; as $uvw\ne0$ the roots are $\{t,t\omega,t\omega^2\}$ for some $t\ne0$ and
$\omega=e^{2\pi i/3}$. Scale $t=1$ (Lemma 1.5): $f=x^{n-3}(x^3-1)$, $s_2=0$, $s_3=3t^3=3$. By (2.3),

$$e_3(\beta)=\binom n3\beta^3-1 .$$

At $\beta=0$ this is $-1\ne0$; at $\beta^3=1$ it is $\binom n3-1\ge \binom43-1=3>0$. So $r=3$ has no witness.

**Case 2: $s_2=A\ne0$.** By Lemma 2.5 the $r=2$ witness $\beta$ satisfies $\beta^2=1$; since $\beta$ is a root
and $s_2\ne0$, $\beta\ne0$, so $\beta$ is one of $u,v,w$. Scale it to $1$, say $u=1$. Then
$v+w=-1$, $v^2+w^2=A-1$, $vw=\tfrac12\bigl((v+w)^2-(v^2+w^2)\bigr)=\tfrac{2-A}{2}$, so $v,w$ are the roots of

$$P(z)=z^2+z+\frac{2-A}{2}.$$

$P$ has discriminant $2A-3\ne0$, $P(0)=\tfrac{2-A}{2}\ne0$, $P(1)=3-\tfrac A2\ne0$ for $n\ge4$; so $v,w$ are
distinct and different from $0,1$. Moreover $v^3+w^3=(v+w)^3-3vw(v+w)=-1+\tfrac{3(2-A)}{2}$ and hence
$s_3=1+v^3+w^3=3-\tfrac{3A}{2}$, so by (2.3)

$$e_3(\beta)=\binom n3\beta^3-\frac{(n-2)A}{2}\beta-1+\frac A2 .$$

The four candidates:

* $\beta=0$: $e_3(0)=\tfrac A2-1\ne0$ since $A=n(n-1)\ge12$;
* $\beta=1$: $e_3(1)=\binom n3-\tfrac{(n-3)A}{2}-1=-\tfrac{(n-3)(n-2)(2n+1)}{6}\ne0$;
* $\beta\in\{v,w\}$: a witness means $P$ and $e_3$ have a common root, i.e. $\operatorname{Res}_z(P,e_3)=0$.
  An exact expansion gives

$$\operatorname{Res}_z(P,e_3)=-\frac{(n-3)^2(n-2)^2(n+1)}{288}\,\psi(n),\qquad
\psi(n)=n^7-11n^5-2n^4+4n^3-20n^2-8 .$$

  Now $\psi=n^4(n^3-11n-2)+4n^3-20n^2-8$; $n^3-11n-2$ is increasing for $n\ge4$ and equals $18$ at $n=4$,
  so $\psi\ge 18n^4-20n^2-8>0$ for all $n\ge4$ (the last polynomial is increasing in $n^2\ge16$ and positive
  at $16$). Hence the resultant is non-zero and $v,w$ do not witness $r=3$.

So $r=3$ has no witness in either case, and (0.1) fails. $\square$

---

## 6. Four distinct roots of type $(n-4,2,1,1)$

**Theorem 6.1.** Let $n\ge5$ and let $f$ be monic of degree $n$ with exactly four distinct roots and
multiplicities $(n-4,2,1,1)$. Then (0.1) forces $f=(x-a)^n$.

*Proof.* Roots $0$ (multiplicity $m=n-4\ge1$), $u$ (double), and simple $v,y$, all non-zero and distinct;
assume $s_1=0$, so $2u+v+y=0$. Here $R=n-m=4$, so $r=1,2,3,4$ matter and $r=1$ holds. Put $A=n(n-1)$ and
$s_2=2u^2+v^2+y^2$. We show that $r=3$ never has a witness.

**Case A: $s_2=0$.** The $r=2$ witness is $0$ (Lemma 2.5). With $\tau:=v/u\ne0$ we get $y/u=-2-\tau$ and
$0=2+\tau^2+(2+\tau)^2=2\tau^2+4\tau+6$, i.e. $\tau^2+2\tau+3=0$, $\tau=-1\pm i\sqrt2$. After $u=1$,
$f=x^{n-4}(x-1)^2(x^2+2x+3)$, and $\tau^3=5+i\sqrt2$, $\bar\tau^3=5-i\sqrt2$, so
$s_3=2+\tau^3+\bar\tau^3=12$. By (2.3), $e_3(\beta)=\binom n3\beta^3-4$. At $\beta=0$ this is $-4$; at
$\beta=1$ it is $\binom n3-4\ge10-4>0$ for $n\ge5$; at $\beta=\tau,\bar\tau$ the equation
$\binom n3\beta^3=4$ would force $\tau^3\in\mathbb R$, but $\operatorname{Im}\tau^3=\sqrt2\ne0$. So $r=3$ has
no witness.

**Case B: $s_2=A\ne0$.** By Lemma 2.5 the $r=2$ witness is a root with $\beta^2=1$ (and $\beta\ne0$); after the
scaling of Lemma 2.5, $\beta=\pm1$, and multiplying all roots by $-1$ (Lemma 1.5) brings it to $+1$. Either the
double root is the witness (Case B1) or a simple root is (Case B2).

*Case B1 ($u$ is the witness):* scale $u=1$. Then $v+y=-2$, $v^2+y^2=A-2$, $vy=\tfrac{6-A}{2}$, so $v,y$ are
the roots of $P_v(z)=z^2+2z+\tfrac{6-A}{2}$ (discriminant $2A-8\ne0$, $P_v(0)=\tfrac{6-A}{2}\ne0$,
$P_v(1)=6-\tfrac A2\ne0$ for $n\ge5$), and $s_3=2+v^3+y^3=2-8+3(6-A)=12-3A$. By (2.3),

$$e_3(\beta)=\binom n3\beta^3-\frac{(n-2)A}{2}\beta-4+A .$$

$\beta=0$: $A-4\ne0$ ($A\ge20$). $\beta=1$: $e_3(1)=-\tfrac{(n-4)(n-3)(n+1)}{3}\ne0$. $\beta\in\{v,y\}$:

$$\operatorname{Res}_z(P_v,e_3)=-\frac{(n-4)(n-3)}{288}\,\Delta_{10}(n),\qquad
\Delta_{10}=n^{10}-2n^{9}-22n^{8}+40n^{7}+89n^{6}-134n^{5}+52n^{4}-24n^{3}-480n^{2}+96n-384,$$

and $\Delta_{10}(5+t)$ has all coefficients $\ge0$ with constant term $1380096>0$, so $\Delta_{10}(n)>0$ for
all real $n\ge5$ (certificate C-$\Delta_{10}$ in §10). So $r=3$ has no witness.

*Case B2 (a simple root is the witness):* scale it to $1$. Then the roots are $0$ (multiplicity $n-4$), $u,u,1,y$
with $y=-1-2u$ and, from $s_2=A$,

$$6u^{2}+4u+2-A=0. \tag{6.1}$$

For $n\ge5$ this quadratic has two distinct roots $u_\pm$ (its discriminant is $24A-32\ne0$) and the two
conjugate configurations exhaust Case B2. Note $u\ne1$ and $y\ne1$ for integer $n\ge5$ ($u=1$ would give
$A=12$, $n=4$; $y=1$ would give $A=4$, $n^2-n-4=0$). Put $\mathbb K=\mathbb Q(n)(u)=\mathbb Q(n)[u]/(6u^2+4u+2-A)$;
the non-trivial automorphism sends $u\mapsto\bar u$, with $u+\bar u=-\tfrac23$ and $u\bar u=\tfrac{2-A}{6}$, so
for an element $p+qu\in\mathbb K$ the **norm** is
$$N(p+qu)=p^2-\tfrac23pq+q^2\tfrac{2-A}{6}=\tfrac16\operatorname{Res}_u\bigl(6u^2+4u+2-A,\;p+qu\bigr).$$

A root $\beta$ of a *configuration* is given by a polynomial expression in $u$: $\beta\in\{0,1,u,y\}$. The norm
of the corresponding value $e_3(\beta)\in\mathbb K$ is the product of the two conjugate values, so if the norm is
non-zero then neither conjugate value vanishes; since both conjugate configurations must be excluded, this is
exactly what is needed. An exact computation gives (this is where the earlier version of this argument had
incorrect numbers, see §12):

$$N\bigl(e_3(0)\bigr)=-\frac{(n-2)(n+1)\,(n^2-n-4)^2}{54}, \tag{6.2}$$
$$N\bigl(e_3(1)\bigr)=\frac{(n-4)(n-2)\,(15n^4-45n^3+9n^2+41n+12)}{162}, \tag{6.3}$$
$$N\bigl(e_3(u)\bigr)=-\frac{(n-4)^2(n-2)(n+1)}{7776}\;\Delta_8(n), \tag{6.4}$$
$$N\bigl(e_3(y)\bigr)=-\frac{n-2}{486}\;\Delta_{11}(n), \tag{6.5}$$

with
$$\Delta_8=n^8-30n^6+20n^5+153n^4-300n^3+220n^2+48n+144,$$
$$\Delta_{11}=4n^{11}-28n^{10}+26n^{9}+192n^{8}-404n^{7}-140n^{6}+821n^{5}-525n^{4}-51n^{3}+369n^{2}-120n+144 .$$

For $n\ge5$: $(n-2)(n+1)>0$ and $n^2-n-4\ge16>0$, so (6.2) is non-zero;
$15n^4-45n^3+9n^2+41n+12=15n^3(n-3)+9n^2+41n+12>0$ and $(n-4)(n-2)>0$, so (6.3) is non-zero; and
$\Delta_8,\Delta_{11}$ are positive on $[5,\infty)$ by certificates C-$\Delta_8$, C-$\Delta_{11}$. Hence all
four norms are non-zero, so no root witnesses $r=3$ in either conjugate configuration. $\square$

---

## 7. Five distinct roots of type $(n-4,1,1,1,1)$

This is the case not excluded by any purely numerical bound on the number of distinct roots.

**Theorem 7.1.** Let $n\ge5$ and let $f$ be monic of degree $n$ with exactly five distinct roots and
multiplicities $(n-4,1,1,1,1)$. Then (0.1) forces $f=(x-a)^n$.

*Proof.* Roots $0$ (multiplicity $m=n-4\ge1$) and four distinct non-zero simple roots; assume $s_1=0$. Here
$R=4$, so only $r=1,2,3,4$ matter and $r=1$ holds. Put $A=n(n-1)$ and $s_2=\sum_{\rho\ne0}\rho^2$.

**Case A: $s_2=0$.** The $r=2$ witness is $0$. Since $e_1(\alpha)=e_2(\alpha)=0$, the four non-zero roots are the
roots of a quartic $z^4+pz+q$, where $p=-e_3(\alpha)=-s_3/3$ and $q=e_4(\alpha)=-s_4/4\ne0$. By (2.3)–(2.4)
with $s_1=s_2=0$,

$$e_3(\beta)=\binom n3\beta^3+p,\qquad e_4(\beta)=\binom n4\beta^4+(n-3)p\beta+q. \tag{7.1}$$

*Sub-case A1: $p=0$.* Then $e_3(\beta)=\binom n3\beta^3$ vanishes at $\beta=0$, which is a legitimate $r=3$
witness ($0$ is a root of multiplicity $n-4\ge1$). At $r=4$: $e_4(0)=q\ne0$, while every other root satisfies
$\beta^4=-q$ and hence $e_4(\beta)=-\binom n4q+q=(1-\binom n4)q\ne0$ because $\binom n4\ge5>1$. So $r=4$ has no
witness.

*Sub-case A2: $p\ne0$.* Then $e_3(0)=p\ne0$ and $e_4(0)=q\ne0$, so both witnesses must be among the four
non-zero roots. Substitute $z=\lambda w$ with $\lambda^4=q$: the quartic becomes $w^4+p'w+1$ with
$p'=p/\lambda^3$, and (by Lemma 1.5, $e_r$ scales by $\lambda^r\ne0$) the two rungs become

$$(\alpha)\ \exists\text{ root }w:\ w^3=-\kappa_1p',\qquad
(\beta)\ \exists\text{ root }w':\ \binom n4w'^4+(n-3)p'w'+1=0, \tag{7.2}$$

where $\kappa_1=1/\binom n3$; note $\kappa_1\ne1$ for $n\ge4$. From $(\alpha)$ and $w^4+p'w+1=0$:
$w^4=w\cdot w^3=-\kappa_1p'w$, hence $p'w(1-\kappa_1)=-1$ and

$$w=-\frac{1}{p'(1-\kappa_1)},\qquad\text{so}\qquad p'^4=\frac{1}{\kappa_1(1-\kappa_1)^3}. \tag{7.3}$$

From $(\beta)$: $w'^4=-p'w'-1$, hence $\binom n4(-p'w'-1)+(n-3)p'w'+1=0$, i.e.
$p'w'(\binom n4-n+3)=-(\binom n4-1)$ and therefore

$$w'=-\frac{\kappa_2}{p'},\qquad \kappa_2:=\frac{\binom n4-1}{\binom n4-n+3}\quad(\text{and }\tbinom n4-n+3\ge3>0
\text{ for }n\ge5).$$

Subtracting $w'^4+p'w'+1=0$ from the equation in $(\beta)$ gives
$(\binom n4-1)w'^3+(n-4)p'=0$, so $w'^3=-\tfrac{(n-4)p'}{\binom n4-1}$; comparing with
$w'^3=-\kappa_2^3/p'^3$ yields

$$p'^4=\frac{\kappa_2^3\left(\binom n4-1\right)}{n-4}. \tag{7.4}$$

Comparing (7.3) and (7.4), a counterexample in Case A2 forces

$$\frac{1}{\kappa_1(1-\kappa_1)^3}=\frac{\kappa_2^3\left(\binom n4-1\right)}{n-4}. \tag{7.5}$$

The two implications (7.3), (7.4) are re-derived independently of this hand computation by resultants: with
$R_1=\beta^3+\kappa_1p'$, $R_2=\beta^4+p'\beta+1$, $R_3=\binom n4\beta^4+(n-3)p'\beta+1$ one has
$\operatorname{Res}_\beta(R_1,R_2)=-1\cdot\bigl(p'^4\kappa_1(1-\kappa_1)^3-1\bigr)$ and
$\operatorname{Res}_\beta(R_3,R_2)=q_B(n)\cdot\bigl(p'^4-\kappa_2^3\frac{\binom n4-1}{n-4}\bigr)$ with
$q_B\ne0$ (verifier F4, F5). The numerator of the difference of the two sides of (7.5) factors as

$$(3n^2-n+2)\,\Delta_{16}(n),$$

where $3n^2-n+2$ has discriminant $-23$ (so is positive for all real $n$) and $\Delta_{16}$ is positive on
$[5,\infty)$ by certificate C-$\Delta_{16}$. Hence (7.5) fails for every real $n\ge5$, and Case A is closed.

**Case B: $s_2=A\ne0$.** By Lemma 2.5 the $r=2$ witness satisfies $\beta^2=1$; by Lemma 1.5 (multiply all roots
by $-1$ if necessary) we may assume that $1$ is a root. It remains to describe the other three non-zero roots
$v,w,y$: the centroid gives $v+w+y=-1$ and $s_2=A$ gives $v^2+w^2+y^2=A-1$, so
$\sigma_1:=\sum v=-1$, $\sigma_2:=\sum vw=\tfrac12\bigl(\sigma_1^2-(A-1)\bigr)=1-\tfrac A2$, and $\sigma_3$ is free.
Hence — this is the key point — **every** Case B configuration is, for a unique $\tau\in\mathbb C$,

$$f_\tau(x)=x^{\,n-4}(x-1)\,Q_\tau(x),\qquad Q_\tau(x)=x^3+x^2+\Bigl(1-\frac A2\Bigr)x+\tau, \tag{7.6}$$

and conversely each $\tau$ gives a member of the *superfamily* with the required centroid and $s_2$ (extra,
degenerate members are harmless by Lemma 3.1). For this family the power sums of the full multiset of $n$ roots
are

$$s_1=0,\qquad s_2=A,\qquad s_3=3-\tfrac{3A}{2}-3\tau,\qquad s_4=\frac{A^2}{2}+4\tau,$$

so by (2.3)–(2.4)

$$E_3(\beta;\tau):=e_3(\beta)=\binom n3\beta^3-\frac{(n-2)A}{2}\beta-1+\frac A2+\tau, \tag{7.7}$$
$$E_4(\beta;\tau):=e_4(\beta)=\binom n4\beta^4-\binom{n-2}{2}\frac A2\beta^2-(n-3)\Bigl(1-\frac A2-\tau\Bigr)\beta-\tau . \tag{7.8}$$

The rungs $r\ge5$ are automatic (Corollary 1.4) and $r=1,2$ hold, so for the family member $f_\tau$ property
(0.1) holds **iff** $r=3$ and $r=4$ both have a witness. The roots of $f_\tau$ are $0$ and $1$ and the three
roots of $Q_\tau$; hence

$$r=3\text{ witnessed}\iff \tau\in T_3:=\{\tau_0,\tau_1\}\cup\{\tau:\operatorname{Res}_x(Q_\tau,E_3)=0\},$$
$$r=4\text{ witnessed}\iff \tau\in T_4:=\{0,\tau_1'\}\cup\{\tau:\operatorname{Res}_x(Q_\tau,E_4)=0\},$$

where the two-element contributions come from the witnesses $\beta=0$ and $\beta=1$:

$$\tau_0=1-\frac A2=-\frac{(n-2)(n+1)}{2},\qquad
\tau_1=\frac{(n-3)(n-2)(2n+1)}{6},\qquad
\tau_1'=\frac{(n-3)(n-2)(5n+3)}{24}, \tag{7.9}$$

and indeed $E_3(0;\tau)=\tau-\tau_0$, $E_3(1;\tau)=\tau-\tau_1$, $E_4(0;\tau)=-\tau$, $E_4(1;\tau)=(n-4)(\tau-\tau_1')$.

*Reduction to two univariate eliminants.* For a root $\beta$ of $Q_\tau$ one has $\tau=\Psi(\beta)$ with

$$\Psi(\beta):=-\beta^3-\beta^2-\Bigl(1-\frac A2\Bigr)\beta .$$

Substituting $\tau=\Psi(\beta)$ into (7.7)–(7.8) gives (exact division by the constants shown):

$$E_3(\beta;\Psi(\beta))=\frac{\Phi_3(\beta)}{6},\qquad
E_4(\beta;\Psi(\beta))=\frac{(n-4)\,\beta\,\Phi_4(\beta)}{24},$$

with the integer polynomials

$$\Phi_3(\beta)=(n^3-3n^2+2n-6)\beta^3-6\beta^2-(3n^3-12n^2+9n+6)\beta+3n^2-3n-6,$$
$$\Phi_4(\beta)=(n^3-2n^2+3n-18)\beta^3-24\beta^2-(6n^3-24n^2+18n+24)\beta+12n^2-12n-24 .$$

(The extra factor $\beta$ in $E_4$ is exactly the witness $\beta=0$ corresponding to $\tau=0$.) Put

$$P_3(\tau):=\operatorname{Res}_\beta\bigl(\Phi_3(\beta),\ \tau-\Psi(\beta)\bigr),\qquad
P_{4b}(\tau):=\operatorname{Res}_\beta\bigl(\Phi_4(\beta),\ \tau-\Psi(\beta)\bigr). \tag{7.10}$$

Both are polynomials in $\tau$ with coefficients in $\mathbb Z[n]$; both have degree $3$ in $\tau$ with leading
coefficients

$$\operatorname{lc}_\tau P_3=(n^3-3n^2+2n-6)^3=(n-3)^3(n^2+2)^3\ne0,\qquad
\operatorname{lc}_\tau P_{4b}=(n^3-2n^2+3n-18)^3=(n-3)^3(n^2+n+6)^3\ne0 \tag{7.11}$$

for $n\ge5$ — indeed $\operatorname{Res}_\beta(A,B)=\operatorname{lc}(A)^3\prod_{A(\beta_i)=0}B(\beta_i)$ with
$B=\tau-\Psi$ monic of degree $3$ in $\beta$. Moreover $P_3$ and $P_{4b}$ agree, up to non-zero constants, with
$\operatorname{Res}_x(Q_\tau,E_3)$ and $\operatorname{Res}_x(Q_\tau,E_4)/\tau$ (verifier G6, G7). Explicitly,

$$P_3=\sum_{i=0}^{3}a_i\tau^i,\qquad
\begin{aligned}
a_3&=(n-3)^3(n^2+2)^3,\\
a_2&=6(n-2)\bigl(n^8-10n^7+34n^6-49n^5+52n^4-49n^3-45n^2+12n-54\bigr),\\
a_1&=-\tfrac34(n-3)(n-2)^2\bigl(n^{10}-5n^9-6n^8+62n^7-47n^6-113n^5+72n^4-168n^3-92n^2-64n-72\bigr),\\
a_0&=\tfrac38(n-3)^2(n-2)^3(n+1)^2\,\psi(n),
\end{aligned}$$

$$P_{4b}=\sum_{i=0}^{3}b_i\tau^i,\qquad
\begin{aligned}
b_3&=(n-3)^3(n^2+n+6)^3,\\
b_2&=12(n-2)\bigl(n^8-10n^7+29n^6-50n^5+171n^4-126n^3-177n^2-198n-792\bigr),\\
b_1&=-\tfrac32(n-3)(n-2)\bigl(n^{11}-5n^{10}-13n^9+115n^8-111n^7-339n^6+393n^5-799n^4+490n^3+900n^2+2184n+2304\bigr),\\
b_0&=\tfrac32(n-3)^2(n-2)^3(n+1)^2\bigl(n^7+2n^6-14n^5-20n^4-7n^3-86n^2-60n-72\bigr).
\end{aligned}$$

Then $T_4=\{0,\tau_1'\}\cup\Psi(\{\Phi_4=0\})$ and $T_3=\{\tau_0,\tau_1\}\cup\Psi(\{\Phi_3=0\})$, so
$T_3\cap T_4=\emptyset$ follows from the following five exact identities together with the certificates of §10.

$$\text{(i)}\quad P_3(0)=\tfrac38(n-3)^2(n-2)^3(n+1)^2\psi(n)\ne0,\quad \tau_0\ne0,\ \tau_1\ne0 .$$
$$\text{(ii)}\quad \tau_0-\tau_1'=-\frac{(n-2)(5n^2+3)}{24}\ne0,\quad
P_{4b}(\tau_0)=\tfrac18(n-2)^2(n+1)(5n^2+3)\,Q_5(n)^2\ne0,$$
$$\qquad Q_5=n^5-3n^4-9n^3+31n^2-24n-12>0\ \text{on }[5,\infty)\ \text{(C-}Q_5).$$
$$\text{(iii)}\quad \tau_1-\tau_1'=\frac{(n-3)(n-2)(3n+1)}{24}\ne0,\quad
P_{4b}(\tau_1)=\tfrac1{216}(n-3)^2(n-2)^2\Delta_{14}(n)\ne0,$$
$$\text{(iv)}\quad \tau_1'-\tau_0=\tfrac{(n-2)(5n^2+3)}{24}\ne0,\ \tau_1'-\tau_1=-\tfrac{(n-3)(n-2)(3n+1)}{24}\ne0,\quad
P_3(\tau_1')=\tfrac1{13824}(n-3)^2(n-2)^3\Delta_{13}(n)\ne0,$$
$$\text{(v)}\quad \operatorname{Res}_\tau(P_3,P_{4b})=-\tfrac{27}{512}(n-3)^7(n-2)^6(n+1)^2\,\Delta_{11}(n)\,\Delta_{45}(n)\ne0 .$$

$\Delta_{11}$ is the degree-11 factor of §6, $\Delta_{13},\Delta_{14},\Delta_{45}$ are the explicit integer
polynomials of Appendix B, and all four are non-zero on the relevant integers by the certificates of §10.

*Why (i)–(v) are exactly what is needed.* $0\in T_4$ always, so $0\notin T_3$ is required — that is (i). The two
special points of $T_3$ must miss $T_4$, i.e. $\tau_0,\tau_1\notin\{0,\tau_1'\}\cup\Psi(\{\Phi_4=0\})$ — that is (ii)
and (iii) (the values $0,\tau_1'$ are excluded by the displayed differences, and $\Psi(\{\Phi_4=0\})$ by
$P_{4b}(\tau_i)\ne0$). The special point $\tau_1'$ of $T_4$ must miss $T_3$ — that is (iv). Finally
$\Psi(\{\Phi_3=0\})\cap\Psi(\{\Phi_4=0\})=\emptyset$ is equivalent to: there is no pair $(\beta,\beta')$ with
$\Phi_3(\beta)=\Phi_4(\beta')=0$ and $\Psi(\beta)=\Psi(\beta')$. For fixed $n$ the two polynomials $P_3,P_{4b}$ have a
common root iff $\tau\in\Psi(\{\Phi_3=0\})\cap\Psi(\{\Phi_4=0\})$, because the leading coefficients (7.11) do not vanish;
so (v) settles the last case (its verification at concrete $n$ is check I5).

Hence $T_3\cap T_4=\emptyset$ for every integer $n\ge5$: no member of the superfamily (7.6) satisfies (0.1), so
by Lemma 3.1 no polynomial of type $(n-4,1,1,1,1)$ does. $\square$

**Remark 7.2.** The case $\Psi(\beta)=\Psi(\beta')$ with $\beta=\beta'$ is the sub-case
$\operatorname{Res}_\beta(\Phi_3,\Phi_4)=-27(n-3)^3(n-2)^2(n+1)\Delta_{11}(n)$ (verifier G14); it is contained in (v).

---

## 8. Assembly

**Theorem 8.1 (= Theorem A).** Let $f\in\mathbb C[x]$ be monic of degree $n\ge2$ satisfying (0.1). If
$n-m_{\max}(f)\le4$ then $f=(x-a)^n$.

*Proof.* Let $m=m_{\max}(f)$ and let the multiplicities of the other distinct roots be a partition of
$n-m\le4$; the number of distinct roots is $1+\ell$ where $\ell$ is the number of parts.

* $n-m=0$: $f=(x-a)^n$.
* $n-m\in\{1,2\}$: at most three distinct roots — Theorem 4.1.
* $n-m=3$: partitions $(3),(2,1),(1,1,1)$. The first two give at most three distinct roots (Theorem 4.1), the
  last is the type $(n-3,1,1,1)$ (Theorem 5.1).
* $n-m=4$: partitions $(4),(3,1),(2,2),(2,1,1),(1,1,1,1)$. The first three give at most three distinct roots
  (Theorem 4.1), the fourth is the type $(n-4,2,1,1)$ (Theorem 6.1), the last is the type $(n-4,1,1,1,1)$
  (Theorem 7.1, which requires $n\ge5$ — indeed $m=n-4\ge1$).

These exhaust the partitions of $0,1,2,3,4$. Degeneracies (two of the "distinct" roots coinciding) fall under a
smaller partition and are covered by the corresponding item. $\square$

In particular Theorem A covers every degree $n\le5$: for $n\le5$ one always has $n-m_{\max}\le4$.

---

## 9. Sharpness: no rung is redundant

**Proposition 9.1.** For every $n\ge4$, $f=x^{n-3}(x^3-1)$ satisfies (0.1) at every $k$ except $k=n-3$
(i.e. at every rung $r\ne3$).

*Proof.* The roots are $0$ (multiplicity $n-3$) and $1,\omega,\omega^2$; the centroid is $0$ ($r=1$ holds).
$s_2=0$, so $e_2(\beta)=\binom n2\beta^2$ vanishes at $\beta=0$ ($r=2$ holds). By Corollary 1.4 all rungs
$r\ge4$ are witnessed by $0$. Finally $e_3(\beta)=\binom n3\beta^3-1\ne0$ at all four roots (Case 1 of
Theorem 5.1), so $r=3$ fails. $\square$

**Proposition 9.2.** For $n\ge5$ put $c=\tfrac{n(n-1)}{2}-1$ and $f=x^{n-4}(x^2-1)(x^2-c)$. Then $f$ satisfies
the rungs $r=1,2,3$ and fails $r=4$.

*Proof.* The five distinct roots are $0$ (multiplicity $n-4$) and $\pm1,\pm\sqrt c$ (with $c\ge9$, $c\ne1$).
$s_1=0$, $s_2=1+1+2c=A$, $s_3=1-1+c^{3/2}-c^{3/2}=0$. Rung $r=1$: the centroid $0$ is a root. Rung $r=2$:
$e_2(\beta)=\binom n2\beta^2-\tfrac A2$ vanishes at $\beta=\pm1$. Rung $r=3$:
$e_3(\beta)=\binom n3\beta^3-\tfrac{(n-2)A}{2}\beta=\beta\bigl(\binom n3\beta^2-\tfrac{(n-2)A}{2}\bigr)$
vanishes at $\beta=0$. Rung $r=4$: $s_4=2+2c^2$, so
$e_4(\beta)=\binom n4\beta^4-\binom{n-2}{2}\tfrac A2\beta^2+\tfrac{A^2/2-2-2c^2}{4}$, and
$e_4(0)=c\ne0$;
$e_4(\pm1)=-\tfrac{(n-4)(n-2)(5n^2+3)}{24}\ne0$; and at $\beta=\pm\sqrt c$ one gets
$e_4=c\cdot\bigl[\binom n4c-\binom{n-2}{2}\tfrac A2+1\bigr]=c\bigl[\tfrac{A(n-2)(n-3)(A-14)}{48}+1\bigr]>0$
for $n\ge5$ ($A\ge20$). So $r=4$ has no witness. $\square$

Thus neither $r=3$ nor $r=4$ is implied by the previous rungs, which is why the eliminations of §5–§7 are
unavoidable.

---

## 10. Certificates, and what is computer-assisted

Everything in §§1–9 is a hand proof except the following three kinds of finite, exact computations.

**(C0) Resultant and norm identities.** The displayed identities for
$\operatorname{Res}_z(P,e_3)$ (Theorems 5.1, 6.1), for the four norms (6.2)–(6.5), for
$\operatorname{Res}_\beta(R_1,R_2)$, $\operatorname{Res}_\beta(R_3,R_2)$ (Case A2), for $P_3,P_{4b}$ and the
five identities (i)–(v) of Theorem 7.1 are polynomial identities with integer (or rational) coefficients. They
are recomputed from the definitions by `verify.py` (checks D1, E4, E9–E13, F4–F6, G6–G14) — the script does not
quote the displayed formulas, it derives the resultants from the defining polynomials and compares. The same
script also re-verifies the tower identities (A1, A2), the centred closed forms (B1–B3) and the elementary steps
of Theorems 4.1, 5.1 and 7.1 (C1–C6, G1–G5, G15), so that no displayed formula of §§1–9 is taken on trust.

**(C1) Positivity certificates.** Each auxiliary polynomial below is shown non-zero at every relevant integer
$n$ by the following *proof*, not by sampling. For $P\in\mathbb Z[n]$ write
$P(\sigma+t)=\sum_{i}c_i t^i$. If $c_i\ge0$ for all $i$ and $c_0>0$, then $P(n)>0$ for every **real**
$n\ge\sigma$. The script expands each $P$ at the stated shift point, verifies the coefficient signs, and writes
the full coefficient vectors to `certificates.txt`.

| polynomial | shift $\sigma$ | $P(\sigma)$ | $\min_i c_i$ | used in |
|---|---|---|---|---|
| $\psi=n^7-11n^5-2n^4+4n^3-20n^2-8$ | 4 | 4536 | 1 | Thm 5.1, 7.1(i) |
| $\Delta_{10}$ | 5 | 1380096 | 1 | Thm 6.1 B1 |
| $15n^4-45n^3+9n^2+41n+12$ | 5 | 4192 | 15 | Thm 6.1 B2 (6.3) |
| $\Delta_8$ | 5 | 48384 | 1 | Thm 6.1 B2 (6.4) |
| $\Delta_{11}$ | 5 | 16146144 | 4 | Thm 6.1 B2 (6.5), Thm 7.1(v) |
| $\Delta_{16}$ | 5 | 10373308416 | 1 | Thm 7.1 A2 |
| $Q_5$ | 5 | 768 | 1 | Thm 7.1(ii) |
| $\Delta_{14}$ | 5 | 695402496 | 8 | Thm 7.1(iii) |
| $\Delta_{13}$ | 6 | 26154964152 | 125 | Thm 7.1(iv) |
| $\Delta_{45}$ | 5 | 45786223569194313421160448 | 1 | Thm 7.1(v) |

The degree-13 polynomial is the only one that is negative at $n=5$; it is handled by
$\Delta_{13}(5)=-1059913728\ne0$ together with the certificate at $\sigma=6$. Two further factors are proved
non-negative by hand: $n^2-n-4\ge16>0$ for $n\ge5$, and $3n^2-n+2>0$ because its discriminant is $-23$.

**(C2) Specialisation.** $P_3,P_{4b}$ have coefficients in $\mathbb Z[n]$ and leading coefficients (7.11)
non-zero at every integer $n\ge5$; hence for each such $n$ the identity
$\operatorname{Res}_\tau(P_3,P_{4b})=-\tfrac{27}{512}(n-3)^7(n-2)^6(n+1)^2\Delta_{11}\Delta_{45}$ holds after
specialisation, and it implies that the specialised $P_3,P_{4b}$ have no common complex root. Independently of
this factorisation, `verify.py` (check I5) recomputes $\gcd(P_3(n),P_{4b}(n))$ and the four exceptional
evaluations for each $n=5,\dots,40$ directly.

**(C3) Instantiation checks.** Checks I1–I6 recompute, for each concrete $n$ in a range, the relevant
resultant / norm / gcd — without using any symbolic factorisation — and check that the conclusions hold at that
$n$. Check I6 verifies the closed forms (7.7)–(7.8) against direct differentiation of $f_\tau$, reduced modulo
$Q_\tau$ (exact arithmetic, $n=5,\dots,14$, three values of $\tau$). These checks are not part of the proof;
they guard against algebraic slips in the hand computations.

**How to run.**
```
python3 verify.py            # 69 checks, all PASS, ≈10 s
python3 verify.py --quick    # skips C3
```
The script uses only `sympy`, exact integers/rationals, and no floating point; it exits non-zero if any check
fails. The coefficient vectors produced in (C1) are written to `certificates.txt`.

---

## 11. What is not done here

* This is **not** a proof of the Casas–Alvero conjecture. It proves the conjecture for polynomials with
  $R=n-m_{\max}\le4$, i.e. with a root of multiplicity $\ge n-4$; the general case is open to the best of our
  knowledge and is not touched.
* The elimination in Theorem 7.1 Case B is computer-assisted in the sense of (C0)/(C1): the *reasoning* is
  complete, but the final arithmetic consists of factoring $\operatorname{Res}_\tau(P_3,P_{4b})$ (two
  irreducible factors of degrees 11 and 45) and checking the coefficient signs of eleven explicit polynomials. A
  purely human proof would require replacing $\Delta_{45}$ by an argument; we do not have one.
* No claim is made about positive characteristic (where the conjecture is false), nor about priority in the
  literature. The only external input is the statement of the problem.

---

## 12. Corrections relative to the earlier version

This document supersedes `report.md` of the earlier run (`.ultramath/smwz3dkrn/m6/report.md`); Theorem 6.1 below
is its Theorem C, Theorem 7.1 its Theorem 6.1, Theorem 8.1 its Theorem 6.7. In rebuilding the proof from the
definitions the following defects of that version were found and repaired; **the statements of all theorems are
unchanged**, but three displayed formulas were wrong.

1. **Wrong norms (substantive, repaired).** In the sub-case $(n-4,2,1,1)$, Case B2, the three norms
   $N(e_3(0))$, $N(e_3(1))$, $N(e_3(y))$ were quoted incorrectly (the computed values came from evaluating
   $e_3$ at $\beta=u$ and then substituting $u=0,1,\dots$, which conflates the root $\beta$ with the generator
   $u$ of the quadratic field). The correct values are (6.2)–(6.5) here. The conclusion survives: all four
   corrected norms are non-zero for every integer $n\ge5$, and now for a structural reason
   ($n^2-n-4\ge16$, $15n^4-45n^3+\dots>0$, and two positivity certificates). Check I3 verifies the corrected
   norms directly for $n=5,\dots,40$.
2. **Denominator in the resultant of Theorem 6.1 Case B1.** The earlier version printed
   $-\tfrac{(n-4)(n-3)\Delta_{10}}{36}$; the exact value is $-\tfrac{(n-4)(n-3)\Delta_{10}}{288}$. The vanishing
   set is the same.
3. **Leading coefficients in the $(n-4,1,1,1,1)$ elimination.** The earlier version claimed
   $\operatorname{lc}_\tau P_3=-16(\binom n3-1)^3$ and $\operatorname{lc}_\tau P_{4b}=16(\binom n4+3)^3$ for its
   own normalisation. The true values there are $-\tfrac1{216}(n-3)^3(n^2+2)^3$ and (a non-zero constant times)
   $(n-3)^3(n^2+n+6)^3$; the first claim is off by the constant factor $108$, and the second is not even a
   constant multiple of the truth ($8192$ versus $27$ at $n=5$). In the normalisation used here the exact values
   are $(n-3)^3(n^2+2)^3$ and $(n-3)^3(n^2+n+6)^3$ (proof in (7.11)). Nothing depends on these constants except
   non-vanishing, which holds.
4. **Elimination reorganised.** The two rungs of Case B are now reduced to the univariate conditions
   $\Phi_3(\beta)=0$, $\Phi_4(\beta)=0$ and the $\tau$-map $\Psi$, which makes the five checks (i)–(v) transparent and
   explains the factor $\tau$ of $\operatorname{Res}_x(Q_\tau,E_4)$ (it is the witness $\beta=0$). This also
   removes the need for the earlier version's separate derivations of the two eliminants.
5. **"No integer root" replaced by positivity.** The earlier version proved non-vanishing of the auxiliary
   polynomials by enumerating the divisors of their constant terms (rational root theorem). That is complete,
   but the present version replaces it by the stronger statement "$P>0$ on $[\sigma,\infty)$", proved by the
   coefficientwise certificate (C1) — a one-line human check per polynomial, and the reason
   $\Delta_{13}$'s special treatment at $n=5$ is transparent.
6. **Isolated verifier.** All 69 checks now live in one script, `verify.py`, with the certificate output in
   `certificates.txt`; the earlier version's 17 checks are a subset up to re-derivation, and the degree-45
   exclusion is included.

Independent evidence for the corrected formulas: for $n=5,\dots,12$ the four values $e_3(0),e_3(1),e_3(u),e_3(y)$
of the Case B2 configuration, computed by high-precision direct differentiation of
$x^{n-4}(x-u)^2(x-1)(x+1+2u)$ at both roots $u=u_\pm$ of (6.1), multiply to the values of (6.2)–(6.5) (see the
session log; check I3 verifies the exact norms for $n=5,\dots,40$).

---

## Appendix A. The sharpness examples (numerical checks)

`verify.py` (checks J1, J2) confirms Propositions 9.1 and 9.2 by exact gcd computation for $n=4,\dots,20$ and
$n=5,\dots,20$; the proofs above are independent of those computations.

---

## Appendix B. The large integer factors

$\psi(n)=n^{7}-11n^{5}-2n^{4}+4n^{3}-20n^{2}-8$.

$\Delta_{10}(n)=n^{10}-2n^{9}-22n^{8}+40n^{7}+89n^{6}-134n^{5}+52n^{4}-24n^{3}-480n^{2}+96n-384$.

$\Delta_{8}(n)=n^{8}-30n^{6}+20n^{5}+153n^{4}-300n^{3}+220n^{2}+48n+144$.

$\Delta_{11}(n)=4n^{11}-28n^{10}+26n^{9}+192n^{8}-404n^{7}-140n^{6}+821n^{5}-525n^{4}-51n^{3}+369n^{2}-120n+144$.

$\Delta_{16}(n)=n^{16}-9n^{15}+45n^{14}-215n^{13}+819n^{12}-2505n^{11}+6479n^{10}-14505n^{9}+25872n^{8}
-39250n^{7}+47568n^{6}-42228n^{5}+11232n^{4}+4536n^{3}-7344n^{2}-12960n-5184$.

$Q_5(n)=n^{5}-3n^{4}-9n^{3}+31n^{2}-24n-12$.

$\Delta_{14}(n)=8n^{14}-76n^{13}+222n^{12}-519n^{11}+3453n^{10}-11595n^{9}+6949n^{8}+31099n^{7}-14601n^{6}
-87597n^{5}+112185n^{4}-27648n^{3}+7992n^{2}+6480n+1296$.

$\Delta_{13}(n)=125n^{13}-1275n^{12}+2775n^{11}+2511n^{10}+12345n^{9}-63135n^{8}-57167n^{7}+187449n^{6}
-86274n^{5}-58482n^{4}+53676n^{3}-21492n^{2}+1944n-648$.

$\Delta_{45}(n)=n^{45}-20n^{44}+87n^{43}+882n^{42}-9789n^{41}+15252n^{40}+212485n^{39}-1156958n^{38}
+441018n^{37}+14623268n^{36}-53040586n^{35}+33620316n^{34}+332536294n^{33}-1408637768n^{32}+2525833338n^{31}
+1094275700n^{30}-20615303563n^{29}+61856736804n^{28}-85169523197n^{27}-46463457926n^{26}+550969707639n^{25}
-1486037402476n^{24}+2172096403793n^{23}-630984128982n^{22}-5852220321632n^{21}+18054615136492n^{20}
-30986788905504n^{19}+32343279269304n^{18}-7300237160880n^{17}-50885055732480n^{16}+133653308890816n^{15}
-216831976417856n^{14}+261775054022592n^{13}-239470191555840n^{12}+176375869735680n^{11}
-129191946879744n^{10}+98488580272128n^{9}-51377273713152n^{8}+6723658285056n^{7}+4535892836352n^{6}
+387473227776n^{5}-778398253056n^{4}-283931246592n^{3}-78973304832n^{2}-13759414272n-859963392$.

All are irreducible over $\mathbb Q$ except as indicated by the factorisations displayed in §§5–7.

---

## References

[CA] E. Casas-Alvero, *Higher order polar germs*, J. Algebra **240** (2001), no. 1, 326–337.
