# From Zero to Infinity: A New Cosmological Model

> **Research status (13 December 2026):** DOC-0006 remains the earlier spherical baseline. A new provisional candidate, DOC-0007, constructs curve-generated hyperbolic-tapered spacelike hypersurfaces in flat higher-dimensional Minkowski space. Its central meridian is the original curve; the Gaussian taper gives finite positive critical induced measure for every finite hyperbolic section dimension and infinite measure for every supercritical parameter. DOC-0007 is PARTIAL and is not yet Lean-certified. The earlier DOC-0006 baseline: a family of spherical spacelike hypersurfaces in flat 3+1-dimensional Minkowski space, generated from the original curve. Its local radial proper-length identity and coordinate-speed positivity are Lean-verified. The analytic DOC-0006 argument gives finite positive critical volume and infinite volume above the critical parameter, but the global radius and three-dimensional volume-integral claims are not yet fully formalized in Lean. The newer constant-Minkowski-time foliation experiment has been removed from the active model.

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


## New research candidate: DOC-0007 curve-generated hyperbolic taper

The new exploratory construction is recorded separately in [DOC-0007](docs/0007-curve-generated-hyperbolic-taper.pdf), with editable [TeX source](docs/0007-curve-generated-hyperbolic-taper.tex) and initial Lean definitions in [CurveGeneratedHyperbolic.lean](lean/CosmologicalModel/CurveGeneratedHyperbolic.lean). It does not silently replace DOC-0006.

For section dimension n, embed in flat Minkowski space of dimension n+2 using Milne coordinates and
```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-y_a(u)\right)e^{-(ur)^2}.
```
At r=0, this recovers the original curve exactly. The accepted Lean foundations cover the central-section identity, exact radial Gram determinant, derivative identities, radial-block positive definiteness, and critical profile slope-excess integrability (TAPER-001–004 and TAPER-009–010). PR #25 develops two intermediate critical-volume lemmas, but they remain **WORKING / UNVERIFIED**. Full pinned workflow [#158](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49109864293) and follow-up [#160](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49112932750) both passed the placeholder scan and failed during `lake build`. Workflow [#161](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49113220876) passed the same scan but failed at a misplaced inverse-power rewrite in the final algebraic comparison. The current source correction is commit `fb98b7834fcd0e683719fef9b16761a4fe94fea9`; a fresh full pinned build on this exact revision has not yet been reported. Therefore the finite-positive critical total-volume theorem and infinite supercritical total-volume theorem remain **PARTIAL**, not certified Lean results.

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
- [Active spherical Minkowski construction](lean/CosmologicalModel/SphericalEmbedding.lean)
- [DOC-0007 curve-generated hyperbolic construction](lean/CosmologicalModel/CurveGeneratedHyperbolic.lean)
- [Formalization status and claim inventory](lean/FORMALIZATION_STATUS.md)
- [Document inventory](docs/README.md)

DOC-0001 covers the curve's local differential geometry. DOC-0002 and DOC-0003 establish the divergent and finite regimes of the one-dimensional proper length. DOC-0006 develops the active spherical Minkowski hypersurface construction.

The original curve and its one-dimensional length classification are formalized. DOC-0006 is again the active geometric construction; its local induced-metric identity is Lean-verified, while global radius and three-dimensional volume-integral claims remain PARTIAL. The global non-intersecting family remains open. No novelty or completed Einstein-equation cosmological solution is claimed.
