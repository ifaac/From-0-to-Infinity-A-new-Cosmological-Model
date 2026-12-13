# From Zero to Infinity: A New Cosmological Model

> **Research status (13 December 2026):** DOC-0007 is the active geometric construction: a Gaussian-tapered hyperbolic spacelike hypersurface family embedded in flat Minkowski space of dimension n+2. Its local geometric identities, radial-block positive definiteness, critical majorant integrability, pointwise density domination, and exact transformed critical-density integrability are included in `main`; the pointwise original-to-transformed density identity is additionally verified by full pinned Lean workflow [#183](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49123194673). The global finite-positive critical-volume and infinite-supercritical-volume theorems remain PARTIAL. After removal of the obsolete geometric module and import, the cleaned aggregate also passed the full pinned Lean build in [workflow #178](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49118644044) on commit `65493f2945cf902d4a88292474b78bcd8279fc0c`. No completed Einstein-equation cosmological solution is claimed.

## Current target

For every finite integer hyperbolic section dimension n ≥ 1, the target total-volume classification is:

```math
0\lt V(1,n)\lt\infty,\qquad V(a,n)=\infty\quad\text{for every }a>1.
```

Here V(a,n) is the induced volume over the full unbounded DOC-0007 hypersurface. The exact transformed critical density is Lean-integrable, and the original/transformed densities satisfy a Lean-verified pointwise Jacobian identity. The measure-theoretic integral substitution, strict positivity, and supercritical infinite tail remain outstanding.

## Verification status

The project separates four levels of claim:

1. Exact mathematics of the proposed curve, including its domain, derivative, causal character, endpoint behavior, and improper length.
2. Construction of higher-dimensional spatial sections and their proper volume.
3. Construction of a global spacetime metric whose slices realize the proposed spatial geometry.
4. Verification that a metric satisfies Einstein's field equations with a well-defined stress-energy tensor, conservation laws, and explicitly assessed energy conditions.

The Lean project is pinned to Lean 4.36.0 and Mathlib 4.36.0. The claim-by-claim formalization ledger distinguishes proved results from partial, conditional, numerical, and open claims.

## The original curve

The starting curve is:

```math
y_a(x)=\sqrt{a x^2-\frac{1}{a x^2}},\qquad a\geq1,\qquad x>\frac{1}{\sqrt a}.
```

Introduce the dimensionless variable:

```math
u=ax^2.
```

Then:

```math
y_a(x)^2=u-\frac1u,\qquad \left(\frac{dy_a}{dx}\right)^2=\frac{a(u^2+1)^2}{u^2(u^2-1)}.
```

The induced spacelike proper-length density is:

```math
\sigma_a(x)=\sqrt{\left(\frac{dy_a}{dx}\right)^2-1}.
```

The Lean development proves that the critical curve has finite total proper length and that every supercritical curve has infinite proper length. These results are recorded in DOC-0002 and DOC-0003.

## Active construction: DOC-0007 Gaussian-tapered hyperbolic hypersurfaces

For every section dimension n, the candidate hypersurface is embedded in flat Minkowski space of dimension n+2 using Milne-hyperbolic transverse coordinates. The Gaussian-tapered profile is:

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2},
```

with:

```math
f_a(u)=\sqrt{a u^2-\frac{1}{a u^2}}.
```

At the centre, where the radial coordinate is zero, the profile recovers the original meridian exactly: `F_a(u,0)=f_a(u)`.

The Lean development verifies the central-section identity, exact radial Gram determinant factorization, derivative identities, radial-block positive definiteness, profile-gap and slope-excess estimates, and critical slope-excess integrability (TAPER-001–004 and TAPER-009–010). Full pinned workflows [#165](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49114273828) and [#171](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49115810628) additionally verify TAPER-011 through TAPER-013: integrability of the separated Gaussian majorant, pointwise domination of the transformed critical density, and integrability of that exact transformed density over the parameter quadrant. TAPER-014, the exact relation between original and transformed critical densities under `w = u r`, passed the full main-branch Lean build #183.

These are rigorous intermediate results, not yet the complete volume classification. The measure-theoretic integral substitution and full geometric measure transfer, strict positivity of V(1,n), and divergence of V(a,n) for every a greater than 1 remain to be proved. Global injectivity, smooth extension through the hyperbolic centre, curvature, and global spacetime foliation also remain separate questions.

See the [DOC-0007 verification log (PDF)](docs/0007-verification-log.pdf) and its [editable Markdown record](docs/0007-verification-log.md) for the claim-by-claim verification history.

## General-relativistic research programme

The next stage is to promote the geometric construction to a globally defined smooth Lorentzian manifold, then calculate its connection and curvature and test whether a physically acceptable stress-energy tensor can support it.

The model must be checked in the following order:

- Define the global spacetime manifold and metric.
- Derive the induced spatial metric and its proper-volume element.
- Define the spatial volume and prove the proposed critical and later-parameter behavior.
- Compute the connection, curvature, and Einstein tensor.
- Determine the stress-energy tensor required by the Einstein equations.
- Verify covariant conservation and assess the relevant energy conditions.

A kinematic embedding in flat Minkowski space is not, by itself, a matter-filled cosmological solution.

## Formalization and PDF policy

A mathematical claim is called **Lean-verified** only when its exact statement, definitions, hypotheses, and complete derivation are formalized in the Lean project and the full pinned project passes the build. No proof placeholders or user-defined axioms are permitted in accepted proofs.

Certified mathematical-note releases are compiled only when their overall ledger status is **FORMALIZED**. Explicitly labelled provisional drafts may also be published while their status is PARTIAL; such PDFs must state that they are not Lean-verified and must never be treated as certified results. A successful LaTeX build is not a proof. DOC-0007 is the current provisional draft.

## Papers and source files

- [DOC-0001 — The Proposed Spacelike Curve (PDF)](docs/0001-proposed-spacelike-curve.pdf)
- [DOC-0002 — Divergence of the Proper-Length Tail (PDF)](docs/0002-divergence-of-proper-length-tail.pdf)
- [DOC-0003 — Finite Proper Length at the Critical Parameter (PDF)](docs/0003-finite-proper-length-at-a-one.pdf)
- [DOC-0007 — Curve-Generated Hyperbolic-Tapered Spacelike Hypersurface (PROVISIONAL PDF)](docs/0007-curve-generated-hyperbolic-taper.pdf)
- [DOC-0007 editable TeX source](docs/0007-curve-generated-hyperbolic-taper.tex)
- [DOC-0007 Lean construction](lean/CosmologicalModel/CurveGeneratedHyperbolic.lean)
- [Lean project](lean/)
- [Curve foundation](lean/CosmologicalModel/Curve.lean)
- [Proper-length analysis](lean/CosmologicalModel/Length.lean)
- [Formalization status and claim inventory](lean/FORMALIZATION_STATUS.md)
- [Document inventory](docs/README.md)

DOC-0001 covers the curve's local differential geometry. DOC-0002 and DOC-0003 establish the divergent and finite regimes of the one-dimensional proper length. DOC-0007 is the active higher-dimensional Gaussian-tapered geometric construction and the subject of current formal proof development in PR #25.

The original curve and its one-dimensional length classification are formalized. For DOC-0007, TAPER-011 through TAPER-014 are Lean-verified on `main`. The higher-dimensional finite-positive critical-volume and infinite supercritical-volume theorems remain PARTIAL. No claim of novelty or completed Einstein-equation cosmological solution is made.
