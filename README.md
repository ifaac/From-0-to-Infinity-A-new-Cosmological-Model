# From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; a>1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; R'_a\geq(a-1)x^2`$, so every supercritical radius is also unbounded. The original curve's meridian length is finite at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; a>1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; R'_a\geq(a-1)x^2`$, so every supercritical radius is also unbounded. The original curve's meridian length is finite a=1`$ and infinite for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; a>1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; R'_a\geq(a-1)x^2`$, so every supercritical radius is also unbounded. The original curve's meridian length is finite a>1`$, as proved in DOC-0002 and DOC-0003.

With # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; a>1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; R'_a\geq(a-1)x^2`$, so every supercritical radius is also unbounded. The original curve's meridian length is finite at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; a>1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; R'_a\geq(a-1)x^2`$, so every supercritical radius is also unbounded. The original curve's meridian length is finite a=1`$ and infinite for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; a>1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: at # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: a=1`$, # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter because # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The active geometric construction is restored to DOC-0006: a parameterized family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity is Lean-verified. The DOC-0006 analytic argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume integral claims are not yet fully formalized in Lean. No newer constant-Minkowski-time foliation is being used as the active model.

**Current target:**

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad\text{for every }t>0.
```

This is the intended volume classification. The three-dimensional integral theorems remain marked PARTIAL until their exact statements and proofs are formalized in Lean.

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


## Active construction: DOC-0006 spherical Minkowski hypersurfaces

The active geometric model is the spherical Minkowski construction in DOC-0006. For the original curve, write its proper-length density as

```math
\sigma_a(x)=\sqrt{(y'_a(x))^2-1}.
```

Choose

```math
q_a(x)=\frac1x+(a-1)x^2,
\qquad
R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},
\qquad
T'_a(x)=q_a(x).
```

The induced radial metric is exactly

```math
-dT_a^2+dR_a^2=\sigma_a(x)^2\,dx^2,
```

so the spherical spatial metric is

```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

This selected embedding has ambient Minkowski time varying with the radial parameter T'_a=q_a>0`$; it is not a constant-ambient-time slice. The time/radius prescription is part of DOC-0006 and will not be silently replaced by the constant-time construction.

The analytic radius estimates are direct: R'_1\geq1/x`$, so the critical radius is unbounded; R'_a\geq(a-1)x^2`$, so every supercritical radius is also unbounded. The original curve's meridian length is finite a>1`$, as proved in DOC-0002 and DOC-0003.

a=1+t`$, the intended spatial-volume result is

```math
0\lt V(0)\lt\infty,
\qquad
V(t)=\infty\quad(t>0).
```

DOC-0006 provides an analytic proof of this volume classification. The spherical volume integral, the global radius primitives, and the radius-growth estimates are not yet fully formalized in Lean, so the document remains **PARTIAL**. The family has not yet been proved to be globally non-intersecting or to foliate an entire Minkowski region. We therefore do not claim a completed global spacetime foliation or an Einstein-equation cosmological solution.

The Lean module [SphericalEmbedding.lean](lean/CosmologicalModel/SphericalEmbedding.lean) currently verifies the local radial identity and positivity of the prescribed coordinate speeds. The next formalization targets are the global primitives, unbounded ambient radius for every parameter, and the finite-positive / infinite volume integrals. A revised DOC-0006 PDF will be built only after every mathematical result stated in that revision has been formalized and the full pinned Lean build passes.
 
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
- [DOC-0006 — Spherical Minkowski Hypersurface Generated by the Curve (PDF)](docs/0006-spherical-minkowski-hypersurface.pdf)
- [DOC-0006 editable TeX source](docs/0006-spherical-minkowski-hypersurface.tex)

DOC-0001 covers the curve's local differential geometry. DOC-0002 and DOC-0003 establish the divergent and finite regimes of the one-dimensional proper length. DOC-0006 develops the active spherical Minkowski hypersurface. 

## Formalization and source files

- [Lean project](lean/) — pinned Lean and Mathlib project.
- [Curve foundation](lean/CosmologicalModel/Curve.lean) — curve definitions and derivative/spacelikeness theorems.
- [Proper-length analysis](lean/CosmologicalModel/Length.lean) — induced density, Lean-verified divergence for a greater than one, and Lean-verified finite integrability at a = 1 using endpoint and tail majorants.
- [Spherical Minkowski construction](lean/CosmologicalModel/SphericalEmbedding.lean) — active DOC-0006 model; exact local radial identity and coordinate-speed positivity are Lean-verified.
- [Formalization status and claim inventory](lean/FORMALIZATION_STATUS.md) — theorem-by-theorem verification status.
- [Document inventory](docs/README.md) — source PDFs and editable TeX.

The original curve and its one-dimensional length classification are formalized. DOC-0006 is again the active geometric construction. Its local induced-metric identity is Lean-verified; the global radius and three-dimensional volume-integral claims remain PARTIAL, and a global non-intersecting foliation is still open. No novelty or completed Einstein-equation cosmological solution is claimed at this stage.
