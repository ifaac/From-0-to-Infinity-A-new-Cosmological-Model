# From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

This is the predicted finite-to-infinite transition for the **one-dimensional proper length of the curve** as the parameter passes from # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

a=1`$ to # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

a>1`$. It is not yet a Lean-verified integral theorem. The current [length module](lean/CosmologicalModel/Length.lean) formalizes the induced density and proves that, for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

a>1`$, it is everywhere greater than the positive constant # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

\sqrt{a-1}`$ on the interior domain. The remaining analytic work is to formalize the improper-integral comparison arguments, including integrability at the # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

a=1`$ lower endpoint and tail.

## What this does—and does not—establish

The curve calculation is the geometric starting point. It does not by itself establish that a three-dimensional universe has finite volume at the initial time and infinite volume at every later time.

A three-dimensional volume requires a specified spatial metric, including its transverse geometry and its volume form. Multiplying a one-dimensional length by an unspecified or singular cross-sectional factor is not a definition of spatial volume. In particular, an expression informally resembling $`0\times\infty`$ does not establish a zero-volume initial slice.

Likewise, a non-uniform limit of total lengths or volumes on a noncompact domain does not by itself prove a change of spatial topology or the physical creation of new spatial points. These are separate mathematical and physical questions and will be treated separately.

## Einstein cosmological model: research programme

The next stage is to construct a four-dimensional Lorentzian metric from the spatial geometry motivated by the curve, rather than importing a standard cosmology and identifying it with the proposed theory.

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

The paper formalizes the local differential geometry of the proposed curve. The finite/infinite improper-length classification is a separate proof target and is not described as Lean-verified here.

## Formalization and source files

- [Lean project](lean/) — pinned Lean and Mathlib project.
- [Curve foundation](lean/CosmologicalModel/Curve.lean) — curve definitions and derivative/spacelikeness theorems.
- [Proper-length density](lean/CosmologicalModel/Length.lean) — induced density and the pointwise positive lower bound for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

This is the predicted finite-to-infinite transition for the **one-dimensional proper length of the curve** as the parameter passes from # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

a=1`$ to # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

a>1`$. It is not yet a Lean-verified integral theorem. The current [length module](lean/CosmologicalModel/Length.lean) formalizes the induced density and proves that, for # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

a>1`$, it is everywhere greater than the positive constant # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

\sqrt{a-1}`$ on the interior domain. The remaining analytic work is to formalize the improper-integral comparison arguments, including integrability at the # From Zero to Infinity: A New Cosmological Model

> **Current status (12 December 2026):** The pinned Lean project passes its complete build and forbidden-placeholder scan on commit `ac4b68075139a967ee2410c3613083fadeb995cd` ([CI run #48886617051](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48886617051)). DOC-0001's curve domain, derivative, equivalent square-root form, squared-slope identity, and spacelike character are formalized. The separate `Length.lean` module now proves a positive pointwise lower bound for proper-length density when `a>1`; convergence/divergence of the improper integrals remains open. Three-dimensional spatial geometry and the Einstein-field-equation model remain unformalized.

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

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The first paper, [DOC-0001 — The Proposed Spacelike Curve](docs/0001-proposed-spacelike-curve.pdf), has a committed [TeX source](docs/0001-proposed-spacelike-curve.tex). Its entire stated mathematical scope has passed the pinned build: the positive interior domain and boundary, radicand derivative, curve derivative, equivalent square-root and compact derivative formulas, squared-slope identity, and spacelike inequality. DOC-0001 is recorded as **FORMALIZED** in the ledger. The separate improper-length classification and all three-dimensional/spacetime claims remain outside that paper's formalized scope.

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

a=1`$ lower endpoint and tail.

## What this does—and does not—establish

The curve calculation is the geometric starting point. It does not by itself establish that a three-dimensional universe has finite volume at the initial time and infinite volume at every later time.

A three-dimensional volume requires a specified spatial metric, including its transverse geometry and its volume form. Multiplying a one-dimensional length by an unspecified or singular cross-sectional factor is not a definition of spatial volume. In particular, an expression informally resembling $`0\times\infty`$ does not establish a zero-volume initial slice.

Likewise, a non-uniform limit of total lengths or volumes on a noncompact domain does not by itself prove a change of spatial topology or the physical creation of new spatial points. These are separate mathematical and physical questions and will be treated separately.

## Einstein cosmological model: research programme

The next stage is to construct a four-dimensional Lorentzian metric from the spatial geometry motivated by the curve, rather than importing a standard cosmology and identifying it with the proposed theory.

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

The paper formalizes the local differential geometry of the proposed curve. The finite/infinite improper-length classification is a separate proof target and is not described as Lean-verified here.

## Formalization and source files

- [Lean project](lean/) — pinned Lean and Mathlib project.
a>1`$.
- [Formalization status and claim inventory](lean/FORMALIZATION_STATUS.md) — theorem-by-theorem verification status.
- [Document inventory](docs/README.md) — source PDFs and editable TeX.

The curve is the first mathematical object to formalize. The Einstein cosmological model will be developed only after the geometric and analytic claims on which it depends have been stated precisely.
