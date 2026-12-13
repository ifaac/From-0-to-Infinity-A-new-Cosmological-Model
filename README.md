# From Zero to Infinity: A New Cosmological Model

> **Research status (13 December 2026):** DOC-0006 remains the selected active geometric construction: a spherical spacelike family in flat 3+1-dimensional Minkowski space. Its local induced-metric identity is Lean-verified; global radius and three-dimensional volume-integral claims remain PARTIAL, and the global non-intersecting family remains OPEN. DOC-0007 is a separate provisional higher-dimensional Gaussian-taper candidate and is the focus of current proof development in PR #25; it does not replace DOC-0006. Its intended finite-positive critical / infinite-supercritical volume classification is not yet Lean-certified. The constant-Minkowski-time foliation experiment has been removed from the active model.

## Current target

The required volume classification is:
```math
0\lt V(0)\lt\infty, \qquad V(t)=\infty\quad\text{for every }t>0.
```

The initial volume is **finite and strictly positive**, not zero. The full three-dimensional integral statements remain PARTIAL until their exact definitions, hypotheses, and proofs are formalized in Lean.

## Verification status

The project separates four levels of claim:

1. Exact mathematics of the proposed curve, including its domain, derivative, causal character, endpoint behavior, and improper length.
2. Construction of three-dimensional spatial slices and their proper volume.
3. Construction of a four-dimensional spacetime metric whose slices realize the proposed spatial geometry.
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

The existing Lean development proves that the critical curve has finite total proper length and that every supercritical curve has infinite proper length. These results are recorded in DOC-0002 and DOC-0003.

## Active construction: DOC-0006 spherical Minkowski hypersurfaces

Use spherical coordinates in flat 3+1-dimensional Minkowski space:
```math
ds^2=-dT^2+dR^2+R^2d\Omega^2.
```

The DOC-0006 construction prescribes:
```math
q_a(x)=\frac1x+(a-1)x^2,\qquad R'_a(x)=\sqrt{\sigma_a(x)^2+q_a(x)^2},\qquad T'_a(x)=q_a(x).
```

Its induced spatial metric is:
```math
d\ell_a^2=\sigma_a(x)^2\,dx^2+R_a(x)^2d\Omega^2.
```

Thus the meridian proper-length element is exactly the one inherited from the original curve.

The ambient Minkowski time coordinate varies with the radial parameter because the prescribed time speed is positive. This is part of the selected DOC-0006 embedding; it is not a constant-ambient-time slice and is not to be silently replaced by the later constant-time experiment.

The analytic radius estimates are direct. At the critical parameter, the radial speed is at least the reciprocal radial coordinate, so its integral diverges logarithmically. Above the critical parameter, the radial speed is at least a positive multiple of the square of the radial coordinate, so its integral also diverges. Consequently, every DOC-0006 slice extends to arbitrarily large ambient spatial radius. These radius-primitive and limit statements are still to be formalized in Lean.

With the parameter identified with time by setting it equal to one plus time, the DOC-0006 analytic volume argument gives the target finite-positive / infinite classification. The full weighted three-dimensional volume integrals are not yet formalized in Lean, so DOC-0006 remains **PARTIAL**.

The parameterized family has not yet been proved globally non-intersecting or shown to foliate an entire Minkowski region. No completed global spacetime foliation or Einstein-equation cosmological solution is claimed.


## Current proof-development focus: DOC-0007 curve-generated hyperbolic taper

This separate provisional candidate is recorded in [DOC-0007](docs/0007-curve-generated-hyperbolic-taper.pdf), with editable [TeX source](docs/0007-curve-generated-hyperbolic-taper.tex) and Lean definitions in [CurveGeneratedHyperbolic.lean](lean/CosmologicalModel/CurveGeneratedHyperbolic.lean). It does not replace DOC-0006 as the selected active geometric construction; it is the subject of the current proof-development work in PR #25.

For section dimension n, embed in flat Minkowski space of dimension n+2 using Milne coordinates and
```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-y_a(u)\right)e^{-(ur)^2}.
```
At r=0, this recovers the original curve exactly. The accepted Lean foundations cover the central-section identity, exact radial Gram determinant, derivative identities, radial-block positive definiteness, and critical profile slope-excess integrability (TAPER-001–004 and TAPER-009–010). The four-term Gaussian majorant integrability (TAPER-011) and pointwise domination of the exact critical density by that majorant (TAPER-012) now pass a complete pinned Lean build on PR #25 source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f` ([workflow #165](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49114273828)). The exact transformed critical density is now also proved integrable over the full parameter quadrant (TAPER-013, `criticalTransformedVolumeDensity_integrableOn`). Full pinned [workflow #171](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49115810628) passed the forbidden-placeholder scan and complete `lake build` on PR source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`. TAPER-011, TAPER-012, and TAPER-013 are therefore Lean-verified on PR #25. The finite-positive critical total-volume theorem and infinite supercritical total-volume theorem remain **PARTIAL** until the exact global hypersurface-volume statements, strict positivity, and supercritical tail divergence are proved.

See the [DOC-0007 verification log (PDF)](docs/0007-verification-log.pdf) and its [editable Markdown record](docs/0007-verification-log.md) for the exact build history and remaining proof programme.

## General-relativistic research programme

The next stage is to promote the geometric construction to a globally defined smooth Lorentzian manifold, then calculate its connection and curvature and test whether a physically acceptable stress-energy tensor can support it.

The model must be checked in the following order:

- Define the global spacetime manifold and metric.
- Derive the induced three-dimensional metric and its proper-volume element.
- Define the spatial volume and prove the proposed initial and later-time behavior.
- Compute the connection, curvature, and Einstein tensor.
- Determine the stress-energy tensor required by the Einstein equations.
- Verify covariant conservation and assess the relevant energy conditions.

A kinematic embedding in flat Minkowski space is not, by itself, a matter-filled cosmological solution.

## Formalization and PDF policy

A mathematical claim is called **Lean-verified** only when its exact statement, definitions, hypotheses, and complete derivation are formalized in the Lean project and the full pinned project passes the build. No proof placeholders or user-defined axioms are permitted in accepted proofs.

Certified mathematical-note releases are compiled only when their overall ledger status is **FORMALIZED**. Explicitly labelled provisional drafts may also be published while their status is PARTIAL; such PDFs must state that they are not Lean-verified and must never be treated as certified results. A successful LaTeX build is not a proof. DOC-0007 is the first such provisional draft.

## Papers and source files

- [DOC-0001 — The Proposed Spacelike Curve (PDF)](docs/0001-proposed-spacelike-curve.pdf)
- [DOC-0002 — Divergence of the Proper-Length Tail (PDF)](docs/0002-divergence-of-proper-length-tail.pdf)
- [DOC-0003 — Finite Proper Length at the Critical Parameter (PDF)](docs/0003-finite-proper-length-at-a-one.pdf)
- [DOC-0006 — Spherical Minkowski Hypersurface Generated by the Curve (PDF)](docs/0006-spherical-minkowski-hypersurface.pdf)
- [DOC-0006 editable TeX source](docs/0006-spherical-minkowski-hypersurface.tex)
- [DOC-0007 — Curve-Generated Hyperbolic-Tapered Spacelike Hypersurface (PROVISIONAL PDF)](docs/0007-curve-generated-hyperbolic-taper.pdf)
- [DOC-0007 editable TeX source](docs/0007-curve-generated-hyperbolic-taper.tex)
- [Lean project](lean/)
- [Curve foundation](lean/CosmologicalModel/Curve.lean)
- [Proper-length analysis](lean/CosmologicalModel/Length.lean)
- [DOC-0006 spherical Minkowski construction](lean/CosmologicalModel/SphericalEmbedding.lean)
- [DOC-0007 curve-generated hyperbolic construction](lean/CosmologicalModel/CurveGeneratedHyperbolic.lean)
- [Formalization status and claim inventory](lean/FORMALIZATION_STATUS.md)
- [Document inventory](docs/README.md)

DOC-0001 covers the curve's local differential geometry. DOC-0002 and DOC-0003 establish the divergent and finite regimes of the one-dimensional proper length. DOC-0006 is the selected active spherical Minkowski hypersurface construction. DOC-0007 is a separate provisional candidate and the focus of the current proof-development work in PR #25.

The original curve and its one-dimensional length classification are formalized. DOC-0006's local induced-metric identity is Lean-verified, while its global radius and three-dimensional volume-integral claims remain PARTIAL and its global non-intersecting family remains OPEN. For DOC-0007, TAPER-011, TAPER-012, and TAPER-013 are Lean-verified on the PR #25 branch; the higher-dimensional finite-positive critical-volume and infinite supercritical-volume theorems remain PARTIAL. No claim of novelty or completed Einstein-equation cosmological solution is made.
