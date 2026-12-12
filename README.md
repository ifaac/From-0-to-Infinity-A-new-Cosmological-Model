# From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on source commit d64ecd37ffcaef7439bb08a494e0ec9a25f5da45 (CI run #48911120353; 18,262 build jobs). This includes the one-dimensional proper-length classification, the earlier candidate torus-coordinate metric and spacetime matrix, and the spherical Minkowski branch's local radial induced-metric identity and coordinate-speed positivity. The spherical branch's global primitives and three-dimensional volume classification remain analytic, and its critical volume is finite but positive rather than zero. A global Lorentzian manifold, curvature, Einstein tensor, stress-energy source, and Einstein-field-equation solution remain open.

**Status (12 December 2026):** The target

```math
V(0)=0,
\qquad
V(t)=\infty\quad\text{for every }t>0
```

is a research objective, not yet an established theorem or a completed solution of Einstein's field equations.

## Verification status

The project separates four levels of claim:

1. Exact mathematics of the proposed curve, including its domain, derivative, causal character, endpoint behavior, and improper length.
2. Construction of three-dimensional spatial slices and their proper volume.
3. Construction of a four-dimensional spacetime metric whose slices realize the proposed spatial geometry.
4. Verification that the metric satisfies Einstein's field equations with a well-defined stress-energy tensor, conservation laws, and explicitly assessed energy conditions.

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as FORMALIZED in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

## Current mathematical front: the proposed curve

The starting curve is

```math
y(x)=\sqrt{a x^2-\frac{1}{a x^2}},
\qquad
a>0,
\qquad
x\geq\frac{1}{\sqrt a}.
```

Introduce the dimensionless variable

```math
u=ax^2.
```

Then

```math
y^2=u-\frac{1}{u},
\qquad u\geq1.
```

For the interior of the domain, $`u>1`$, differentiation gives

```math
\frac{dy}{dx}
=
\frac{\sqrt a\,(u^2+1)}
{u\sqrt{u^2-1}},
```

and hence

```math
\left(\frac{dy}{dx}\right)^2
=
\frac{a(u^2+1)^2}{u^2(u^2-1)}.
```

Subtracting one yields the exact identity

```math
\left(\frac{dy}{dx}\right)^2-1
=
\frac{(a-1)u^4+(2a+1)u^2+a}
{u^2(u^2-1)}.
```

For $`a\geq1`$ and $`u>1`$, the numerator and denominator are positive. Thus

```math
\left(\frac{dy}{dx}\right)^2>1.
```

In the $`(+,-)`$ convention for the two-dimensional Minkowski metric

```math
ds^2=dx^2-dy^2,
```

the curve is spacelike on the interior of its domain.

## Proper length and the finite/infinite distinction

The induced proper-length element along this spacelike curve is

```math
d\ell
=
\sqrt{\left(\frac{dy}{dx}\right)^2-1}\,dx.
```

The corresponding improper length is

```math
L(a)=
\int_{1/\sqrt a}^{\infty}
\sqrt{\left(\frac{dy}{dx}\right)^2-1}\,dx.
```

The endpoint and large-$`x`$ behavior give two different regimes.

For $`a=1`$, the lower-endpoint singularity is integrable. At infinity,

```math
\left(\frac{dy}{dx}\right)^2-1
\sim \frac{3}{x^4},
\qquad
\sqrt{\left(\frac{dy}{dx}\right)^2-1}
\sim\frac{\sqrt3}{x^2}.
```

Consequently, the total proper length is finite:

```math
L(1)\lt\infty.
```

For $`a>1`$, the length density has the positive limit

```math
\lim_{x\to\infty}
\sqrt{\left(\frac{dy}{dx}\right)^2-1}
=
\sqrt{a-1},
```

so

```math
L(a)=\infty.
```

This is the predicted finite-to-infinite transition for the one-dimensional proper length of the curve as the parameter passes from a equal to one to values greater than one. The divergence regime for a greater than one is now Lean-verified: `properLength_integral_tendsto_atTop` proves that, from any positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. Its proof establishes continuity and interval integrability on compact interior intervals, then compares the integral with the positive constant sqrt(a minus one). The finite-length case at a = 1 is also Lean-verified: `properLengthDensity_one_integrableOn` proves integrability of the density over the entire open branch. Its proof uses the endpoint bound by the inverse square root of x minus one and the tail bound by 3 over x squared.

## What this does—and does not—establish

The curve calculation is the geometric starting point. It does not by itself establish that a three-dimensional universe has finite volume at the initial time and infinite volume at every later time.

A three-dimensional volume requires a specified spatial metric, including its transverse geometry and its volume form. Multiplying a one-dimensional length by an unspecified or singular cross-sectional factor is not a definition of spatial volume. In particular, an expression informally resembling $`0\times\infty`$ does not establish a zero-volume initial slice.

Likewise, a non-uniform limit of total lengths or volumes on a noncompact domain does not by itself prove a change of spatial topology or the physical creation of new spatial points. These are separate mathematical and physical questions and will be treated separately.


## Candidate spatial-coordinate model

The next geometric step is now represented by an explicit candidate in a product coordinate chart. Use the common open radial branch x greater than one and two periodic angular coordinates for a flat two-torus. Set the time-dependent parameter to one plus time. The candidate spatial line element is

```math
h_t
=
\sigma_{1+t}(x)^2\,dx^2
+
t\,(d\theta^2+d\phi^2),
\qquad
t\geq0,
\quad x>1,
```

where the proper-length density is the one already defined and proved in the length module. In the radial and two angular coordinate directions, its metric matrix is diagonal:

```math
\operatorname{diag}
\left(
\sigma_{1+t}(x)^2,\ t,\ t
\right).
```

The determinant-derived coordinate density is

```math
\sqrt{\det h_t}
=
t\,\sigma_{1+t}(x).
```

The two torus angles each have period 2 pi, so the fixed angular-coordinate area factor is 4 pi squared. For a finite radial cutoff R, the coordinate volume is therefore

```math
V_R(t)
=
4\pi^2
\int_1^R
t\,\sigma_{1+t}(x)\,dx.
```

The Lean project proves the following statements for this candidate:

- At time zero, the transverse coefficients vanish, the spatial matrix is positive semidefinite with zero determinant, and every finite-cutoff coordinate volume is exactly zero.
- At every positive time, the spatial matrix is positive definite at every radial point x greater than one.
- At every positive time, the finite-cutoff coordinate volume tends to positive infinity as R tends to infinity. The comparison theorem gives the lower bound by 4 pi squared times time to the power three halves times R minus one.

This is now a **Lean-verified coordinate-volume construction**, not yet a globally formalized Riemannian manifold. In particular, the Lean module has not yet constructed the quotient atlas and global measure of the two-torus or proved that the coordinate cutoff limit is the global Riemannian volume. Those remain explicit formalization targets. The degeneracy at time zero is intentional in this candidate and must be treated as an initial singular slice, not as a regular positive-definite spatial metric.



## Candidate four-dimensional coordinate metric

The candidate spatial coordinate metric admits a simple synchronous-time extension on the positive-time region:

```math
g
=
-dt^2
+
\sigma_{1+t}(x)^2\,dx^2
+
t\,(d\theta^2+d\phi^2),
\qquad t>0,\quad x>1.
```

In the time, radial, and two angular directions its matrix is diagonal. The Lean module `CosmologicalModel.Spacetime` proves that the matrix is symmetric, has one negative and three positive diagonal entries throughout this region, and has nonzero determinant there. It also proves that the determinant vanishes at the zero-time boundary.

This establishes the **local coordinate signature pattern** for the candidate. It does not yet construct a global Lorentzian manifold or prove smooth extension to the degenerate initial boundary. No connection, curvature, Einstein tensor, stress-energy tensor, or Einstein-field-equation solution has yet been derived.


## Spherical Minkowski branch

The current geometric direction is a rotational spacelike hypersurface in flat three-plus-one-dimensional Minkowski space. Its spherical cross-sections are parametrized by a radius, while the meridian retains exactly the proper-length element of the original curve:

```math
d\ell_a^2
=
\sigma_a(x)^2\,dx^2
+
R_a(x)^2\,d\Omega^2.
```

An explicit choice is:

```math
q_a(x)=\frac1x+(a-1)x^2,\qquad
R_a'(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},\qquad
T_a'(x)=q_a(x).
```

The radial Minkowski contribution is therefore exactly the original squared proper-length density. At the critical parameter, the spherical radius grows at least logarithmically in the curve parameter, while the meridian has finite proper length; the spherical volume is finite and strictly positive. For parameter values strictly above one, the radial length and spherical volume diverge. This is a Milne-like spherical hypersurface, not an exact hyperboloid and not an Einstein-equation solution.

The local radial identity and positivity of the prescribed coordinate speeds are checked in [SphericalEmbedding.lean](lean/CosmologicalModel/SphericalEmbedding.lean). The primitive functions, full endpoint analysis, and volume integrals remain to be formalized. See [DOC-0006](docs/0006-spherical-minkowski-hypersurface.pdf) and its [editable TeX source](docs/0006-spherical-minkowski-hypersurface.tex). This branch presently gives a finite positive critical volume; it does **not** yet satisfy the stronger requirement of zero volume at the initial time.

## Einstein cosmological model: research programme

The next stage is to promote this local coordinate metric to a globally defined smooth Lorentzian manifold, then calculate its connection and curvature and test whether a physically acceptable stress-energy tensor can support it.

The model must then be checked in the following order:

- Define the spacetime metric and its constant-time spatial slices.
- Derive the induced three-dimensional metric and its proper-volume element.
- Define the spatial volume $`V(t)`$ and prove, rather than assume, the proposed initial and later-time behavior.
- Compute the connection, curvature, and Einstein tensor.
- Determine the stress-energy tensor required by

```math
G_{\mu\nu}+\Lambda g_{\mu\nu}
=
8\pi G\,T_{\mu\nu}.
```

- Verify the conservation equation

```math
\nabla^\mu T_{\mu\nu}=0
```

and assess the relevant energy conditions and regularity properties.

A construction will be called a **general-relativistic cosmological solution** only after its metric and source satisfy these equations and conditions. A foliation of flat spacetime, a kinematic embedding, or a prescribed family of spatial metrics is not by itself a matter-filled cosmological solution.

## Formalization rule

A mathematical claim is called **Lean-verified** only when its exact statement, hypotheses, and complete derivation are formalized in $`./lean/`$ and the full pinned project passes **lake build** from that directory. For the curve, this includes differentiability, domain restrictions, positivity, endpoint estimates, improper-integral convergence or divergence, and every limit argument used.

For the cosmological model, this standard additionally includes the metric definitions, the curvature calculation, the Einstein tensor, the stress-energy tensor, the conservation identities, and any claimed energy-condition result. A related algebraic helper lemma, numerical experiment, symbolic calculation, or successful PDF build does not certify the complete claim.

No **sorry**, **admit**, or user-defined axioms are permitted in accepted Lean proofs. Numerical and symbolic-computation checks are supporting evidence, not substitutes for proof. Conditional assumptions must remain explicit.

## First mathematical paper

- [DOC-0001 — The Proposed Spacelike Curve (PDF)](docs/0001-proposed-spacelike-curve.pdf)
- [Editable TeX source](docs/0001-proposed-spacelike-curve.tex)
- [DOC-0002 — Divergence of the Proper-Length Tail (PDF)](docs/0002-divergence-of-proper-length-tail.pdf)
- [DOC-0002 editable TeX source](docs/0002-divergence-of-proper-length-tail.tex)
- [DOC-0003 — Finite Proper Length at the Critical Parameter a = 1 (PDF)](docs/0003-finite-proper-length-at-a-one.pdf)
- [DOC-0003 editable TeX source](docs/0003-finite-proper-length-at-a-one.tex)
- [DOC-0004 — Candidate Spatial Coordinate Metric and Zero-to-Infinite Cutoff Volume (PDF)](docs/0004-candidate-spatial-coordinate-volume.pdf)
- [DOC-0004 editable TeX source](docs/0004-candidate-spatial-coordinate-volume.tex)
- [DOC-0005 — Candidate Spacetime Coordinate Metric: Signature and Degenerate Boundary (PDF)](docs/0005-candidate-spacetime-coordinate-metric.pdf)
- [DOC-0005 editable TeX source](docs/0005-candidate-spacetime-coordinate-metric.tex)
- [DOC-0006 — Spherical Minkowski Hypersurface Generated by the Curve (PDF)](docs/0006-spherical-minkowski-hypersurface.pdf)
- [DOC-0006 editable TeX source](docs/0006-spherical-minkowski-hypersurface.tex)

DOC-0001 covers the curve's local differential geometry. DOC-0002 and DOC-0003 establish the divergent and finite regimes of the one-dimensional proper length. DOC-0004 proves the candidate spatial coordinate-volume transition, while retaining the distinction between coordinate volume and a global Riemannian measure. DOC-0005 proves the local four-dimensional coordinate-metric signature and determinant properties, without claiming a global spacetime or Einstein-field-equation solution.

## Formalization and source files

- [Lean project](lean/) — pinned Lean and Mathlib project.
- [Curve foundation](lean/CosmologicalModel/Curve.lean) — curve definitions and derivative/spacelikeness theorems.
- [Proper-length analysis](lean/CosmologicalModel/Length.lean) — induced density, Lean-verified divergence for a greater than one, and Lean-verified finite integrability at a = 1 using endpoint and tail majorants.
- [Candidate spatial-volume geometry](lean/CosmologicalModel/SpatialVolume.lean) — earlier torus-coordinate alternative, with local determinant and truncated coordinate-volume statements.
- [Spherical Minkowski embedding](lean/CosmologicalModel/SphericalEmbedding.lean) — local radial speed identity and coordinate-speed positivity; global primitives and spherical volume estimates remain open.
- [Formalization status and claim inventory](lean/FORMALIZATION_STATUS.md) — theorem-by-theorem verification status.
- [Document inventory](docs/README.md) — source PDFs and editable TeX.

The curve and the earlier torus-based coordinate-volume geometry are formalized at their stated scopes. A new spherical Minkowski branch is now the leading geometric candidate: its local radial embedding identity is Lean-checked, while its global volume classification remains analytic and pending Lean formalization. The critical spherical volume is finite and positive, not zero, so the original zero-volume initial condition remains open. The remaining work includes global differential geometry and the physical field-equation analysis.
