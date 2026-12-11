# From Zero to Infinity: A New Cosmological Model

> **Current status (11 December 2026):** The research begins with the proposed curve below and its finite/infinite proper-length behavior. The algebraic Lean foundation is in place, but the latest pinned CI run passed the forbidden-placeholder scan and failed during **lake build** in **slopeSq_sub_one**. The derivative theorem, improper-integral theorems, three-dimensional spatial geometry, and Einstein-field-equation model are not yet fully formalized.

**Status (11 December 2026):** The target

$$
V(0)=0,
\qquad
V(t)=\infty\quad\text{for every }t>0
$$

is a research objective, not yet an established theorem or a completed solution of Einstein's field equations.

## Verification status

The project separates four levels of claim:

1. Exact mathematics of the proposed curve, including its domain, derivative, causal character, endpoint behavior, and improper length.
2. Construction of three-dimensional spatial slices and their proper volume.
3. Construction of a four-dimensional spacetime metric whose slices realize the proposed spatial geometry.
4. Verification that the metric satisfies Einstein's field equations with a well-defined stress-energy tensor, conservation laws, and explicitly assessed energy conditions.

The current [Lean project](lean/) is pinned to Lean 4.36.0 and Mathlib 4.36.0. The [formalization ledger](lean/FORMALIZATION_STATUS.md) records the current claim-by-claim status. The latest [Lean CI run 48857526182](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/48857526182) passed dependency resolution and the forbidden-placeholder/user-axiom scan, but **lake build** failed in `function raw() { [native code] }`function raw() { [native code] }CosmologicalModel.Curve.slopeSq_sub_onefunction raw() { [native code] }**. Therefore, no complete curve result is currently labelled Lean-verified by this repository.

## Current mathematical front: the proposed curve

The starting curve is

$$
y(x)=sqrt{a x^2-rac{1}{a x^2}},
qquad
a>0,
qquad
xgeqrac{1}{sqrt a}.
$$

Introduce the dimensionless variable

$$
u=ax^2.
$$

Then

$$
y^2=u-rac{1}{u},
qquad ugeq1.
$$

For the interior of the domain, $~u>1~$, differentiation gives

$$
rac{dy}{dx}
=
rac{sqrt a,(u^2+1)}
{usqrt{u^2-1}},
$$

and hence

$$
left(rac{dy}{dx}ight)^2
=
rac{a(u^2+1)^2}{u^2(u^2-1)}.
$$

Subtracting one yields the exact identity

$$
left(rac{dy}{dx}ight)^2-1
=
rac{(a-1)u^4+(2a+1)u^2+a}
{u^2(u^2-1)}.
$$

For $~ageq1~$ and $~u>1~$, the numerator and denominator are positive. Thus

$$
left(rac{dy}{dx}ight)^2>1.
$$

In the $~(+,-)~$ convention for the two-dimensional Minkowski metric

$$
ds^2=dx^2-dy^2,
$$

the curve is spacelike on the interior of its domain.

## Proper length and the finite/infinite distinction

The induced proper-length element along this spacelike curve is

$$
dell
=
sqrt{left(rac{dy}{dx}ight)^2-1},dx.
$$

The corresponding improper length is

$$
L(a)=
int_{1/sqrt a}^{infty}
sqrt{left(rac{dy}{dx}ight)^2-1},dx.
$$

The endpoint and large-$~x~$ behavior give two different regimes.

For $~a=1~$, the lower-endpoint singularity is integrable. At infinity,

$$
left(rac{dy}{dx}ight)^2-1
sim rac{3}{x^4},
qquad
sqrt{left(rac{dy}{dx}ight)^2-1}
simrac{sqrt3}{x^2}.
$$

Consequently, the total proper length is finite:

$$
L(1)<infty.
$$

For $~a>1~$, the length density has the positive limit

$$
lim_{x	oinfty}
sqrt{left(rac{dy}{dx}ight)^2-1}
=
sqrt{a-1},
$$

so

$$
L(a)=infty.
$$

This establishes the finite-to-infinite transition for the **one-dimensional proper length of the curve** as the parameter passes from $~a=1~$ to $~a>1~$. The complete endpoint estimates and improper-integral arguments remain explicit Lean proof obligations in this repository.

## What this does—and does not—establish

The curve calculation is the geometric starting point. It does not by itself establish that a three-dimensional universe has finite volume at the initial time and infinite volume at every later time.

A three-dimensional volume requires a specified spatial metric, including its transverse geometry and its volume form. Multiplying a one-dimensional length by an unspecified or singular cross-sectional factor is not a definition of spatial volume. In particular, an expression informally resembling $~0	imesinfty~$ does not establish a zero-volume initial slice.

Likewise, a non-uniform limit of total lengths or volumes on a noncompact domain does not by itself prove a change of spatial topology or the physical creation of new spatial points. These are separate mathematical and physical questions and will be treated separately.

## Einstein cosmological model: research programme

The next stage is to construct a four-dimensional Lorentzian metric from the spatial geometry motivated by the curve, rather than importing a standard cosmology and identifying it with the proposed theory.

The model must then be checked in the following order:

- Define the spacetime metric and its constant-time spatial slices.
- Derive the induced three-dimensional metric and its proper-volume element.
- Define the spatial volume $~V(t)~$ and prove, rather than assume, the proposed initial and later-time behavior.
- Compute the connection, curvature, and Einstein tensor.
- Determine the stress-energy tensor required by

$$
G_{mu
u}+Lambda g_{mu
u}
=
8pi G,T_{mu
u}.
$$

- Verify the conservation equation

$$

abla^mu T_{mu
u}=0
$$

and assess the relevant energy conditions and regularity properties.

A construction will be called a **general-relativistic cosmological solution** only after its metric and source satisfy these equations and conditions. A foliation of flat spacetime, a kinematic embedding, or a prescribed family of spatial metrics is not by itself a matter-filled cosmological solution.

## Formalization rule

A mathematical claim is called **Lean-verified** only when its exact statement, hypotheses, and complete derivation are formalized in `function raw() { [native code] }`function raw() { [native code] }./lean/function raw() { [native code] }`function raw() { [native code] }** and the full pinned project passes **lake build** from that directory. For the curve, this includes differentiability, domain restrictions, positivity, endpoint estimates, improper-integral convergence or divergence, and every limit argument used.

For the cosmological model, this standard additionally includes the metric definitions, the curvature calculation, the Einstein tensor, the stress-energy tensor, the conservation identities, and any claimed energy-condition result. A related algebraic helper lemma, numerical experiment, symbolic calculation, or successful PDF build does not certify the complete claim.

No **sorry**, **admit**, or user-defined axioms are permitted in accepted Lean proofs. Numerical and symbolic-computation checks are supporting evidence, not substitutes for proof. Conditional assumptions must remain explicit.

## Formalization and source files

- [Lean project](lean/) — pinned Lean and Mathlib project.
- [Curve foundation](lean/CosmologicalModel/Curve.lean) — initial definitions and algebraic theorems.
- [Formalization status and claim inventory](lean/FORMALIZATION_STATUS.md) — theorem-by-theorem verification status.
- [Document intake policy](docs/README.md) — policy for preserving source PDFs and TeX files.

The curve is the first mathematical object to formalize. The Einstein cosmological model will be developed only after the geometric and analytic claims on which it depends have been stated precisely.
