# DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 13 December 2026  
**Project geometry status:** DOC-0006 remains the selected active spherical construction.  
**Current proof-development focus:** DOC-0007, PR [#25](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/pull/25)  
**Overall DOC-0007 status: PARTIAL**

> This is a verification record, not a proof of the complete global volume classification. DOC-0007 remains a separate provisional candidate; it does not replace the selected DOC-0006 construction.

## 1. Mathematical target

For every finite hyperbolic section dimension n >= 1, DOC-0007 aims to prove:

`0 < Vol(1,n) < infinity`, and `Vol(a,n) = infinity` for every `a > 1`.

The critical parameter is a = 1. The proposed transition concerns integration over the entire unbounded hypersurface. It is not a claim of a local singularity or a pointwise blow-up at a finite location.

The active Gaussian taper is

`F_a(u,r) = sqrt(a) u - (sqrt(a) u - f_a(u)) exp(-(u r)^2)`,

with

`f_a(u) = sqrt(a u^2 - 1/(a u^2))`.

At r = 0 the construction recovers the original meridian.

## 2. Accepted DOC-0007 Lean baseline

The following helper results were covered by successful full pinned Lean builds on main:

- **TAPER-001 through TAPER-004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009 through TAPER-010:** profile-gap and slope-excess bounds, plus integrability of the critical slope excess and its square root.

The documented successful main verification points are commit `00ddcccfa65185e92b06155289f9711ab5d582ee`, [PR workflow #111](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49042952031), and [main workflow #112](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49043152825). These verify the listed helper results only, not the higher-dimensional global volume theorems.

## 3. PR #25: verified intermediate critical-density results

Full pinned Lean [workflow #165](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49114273828) succeeded on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f`. It passed the forbidden-placeholder/user-axiom scan and the complete `lake build`. It verifies:

- **TAPER-011 — `criticalVolumeMajorant_integrableOn`:** the separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n >= 1.
- **TAPER-012 — `criticalTransformedVolumeDensity_le_majorant`:** the exact transformed critical induced-volume density is pointwise bounded by that majorant for u > 1, w >= 0, n >= 1.

Full pinned Lean [workflow #171](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49115810628) succeeded on source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`. It passed the forbidden-placeholder/user-axiom scan and the complete `lake build`. It verifies:

- **TAPER-013 — `criticalTransformedVolumeDensity_integrableOn`:** the exact transformed critical density is integrable over the full meridian/transverse parameter quadrant for every real n >= 1.

These three results are Lean-verified on the PR branch, but have not yet been merged into `main`. They establish the critical-density integrability estimates in the chosen coordinates, not the complete global hypersurface-volume classification.

## 4. What still remains to prove

1. Transfer the exact transformed-density integrability result to the global hypersurface volume, with all coordinate-domain and measure hypotheses explicit.
2. Prove **strict positivity** of the critical total volume using a positive lower bound on a nonempty open parameter region.
3. For each a > 1, prove a uniform positive lower bound for the radial determinant on a compact meridian interval and a sufficiently distant transverse tail. Integrate over that unbounded tail to prove infinite total volume for every finite n >= 1.
4. Formalize global injectivity and smooth extension over the hyperbolic centre. Treat the negative meridian branch as a separate exact-reflection extension; volume doubling is conditional on that mirror construction and cannot replace the volume proof.
5. Only after these geometric results, investigate curvature invariants, geodesic completeness, and any global spacetime foliation.

The global results TAPER-005 and TAPER-006 remain **PARTIAL**. TAPER-007 remains partial, and TAPER-008 remains open.

## 5. Scope distinction

DOC-0006 remains the selected active geometric construction in the project README. Its local induced-metric identity is Lean-verified, while global radius and three-dimensional volume-integral claims remain PARTIAL; the global non-intersecting family remains OPEN.

DOC-0007 is a separate provisional higher-dimensional candidate and the focus of current proof-development work in PR #25. Work on DOC-0007 does not change DOC-0006's status. No claim of novelty or completed Einstein-equation cosmological solution is made.
