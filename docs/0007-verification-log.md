# DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 13 December 2026  
**Active work:** PR [#25 — critical density majorant](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/pull/25)  
**Overall DOC-0007 status: PARTIAL**

> This is a status record, not a proof. No higher-dimensional finite/infinite volume classification is claimed as Lean-verified here.

## 1. Mathematical target

For every finite hyperbolic section dimension n >= 1, DOC-0007 aims to prove:

`0 < Vol(1,n) < infinity`, and `Vol(a,n) = infinity` for every `a > 1`.

The critical parameter is a = 1. The intended transition concerns the integral over the full unbounded hypersurface. It is not a claim of a local singularity or a pointwise blow-up at a finite location.

The active Gaussian taper is

`F_a(u,r) = sqrt(a) u - (sqrt(a) u - f_a(u)) exp(-(u r)^2)`,

with

`f_a(u) = sqrt(a u^2 - 1/(a u^2))`.

At r = 0 the construction recovers the original meridian.

## 2. Accepted Lean baseline

The following helper results were covered by successful full pinned Lean builds on main:

- **TAPER-001 through TAPER-004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009 through TAPER-010:** profile-gap and slope-excess bounds, plus integrability of the critical slope excess and its square root.

The documented successful verification points are main commit `00ddcccfa65185e92b06155289f9711ab5d582ee`, [PR workflow #111](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49042952031), and [main workflow #112](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49043152825). Those builds verify the listed helper results only. They do not prove either higher-dimensional volume theorem.

## 3. Current critical-volume proof attempt

PR #25 develops two additional declarations in `lean/CosmologicalModel/CurveGeneratedHyperbolic.lean`:

- `criticalVolumeMajorant_integrableOn`: intended to prove integrability of a separated four-term Gaussian majorant over `(1,infinity) x (0,infinity)` for every real n >= 1.
- `criticalTransformedVolumeDensity_le_majorant`: intended to bound the exact transformed critical density pointwise by that majorant for u > 1, w >= 0, and n >= 1.

The proof strategy factors the majorant into four products. Its meridian factors are the square root of the critical slope excess, inverse-square, critical slope excess, and inverse-fourth-power terms. Its transverse factors are polynomial weights multiplied by shifted Gaussian tails. Product integrability then follows from the one-dimensional integrability results.

These are intermediate targets only. Once they build, they are intended to imply finite critical total volume. Strict positivity of that volume still needs its own lower-bound argument on a nonempty open parameter region.

## 4. Build record

The first full pinned attempt was [workflow #158](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49109864293), on source commit `8181032f1a5beaef640e31cea8fed2f3d0bdb766`. The forbidden-placeholder/user-axiom scan passed. The complete `lake build` failed due to a non-definitional equality in the product-integrability comparison, a repeated exponential rewrite, and a heartbeat timeout in the last density comparison.

The first repair, source commit `5291dc5d17efbc602d4fdf61d9fe2dd8e8581a9e`, normalized the product-integrability equality, applied each exponential rewrite once, and simplified the final equality. Full pinned [workflow #160](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49112932750) on source commit `9f1fc97039b892a3b56138fa0b0efe43c4e23384` passed the forbidden-placeholder/user-axiom scan but failed during `lake build` at the final density-to-majorant equality. The preceding radial and Gaussian comparisons had progressed to that last identification.

A second proof-script revision was committed as `52b5c8b277983e268a92355cf3c2824a74b9ee6c`. Full pinned Lean [workflow #161](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49113220876) passed the forbidden-placeholder/user-axiom scan but failed during `lake build`: the inverse-power rewrite was applied to the radial-root expression, which already used division notation. The current correction is source commit `fb98b7834fcd0e683719fef9b16761a4fe94fea9`. It removes that misplaced rewrite from the radial-root stage and retains inverse-power conversions only in the final comparison after the volume majorant is unfolded. A fresh full pinned build on this exact revision had not yet been reported when this record was updated. The two intermediate lemmas remain **WORKING / UNVERIFIED**.

## 5. Remaining proof programme

1. Obtain a passing full pinned Lean build for the majorant-integrability and pointwise-density-bound declarations. Fix any remaining compiler errors without weakening the theorem statements or adding proof placeholders.
2. Combine the exact pointwise density bound with product integrability to prove finite critical total volume.
3. Prove strict positivity of the critical total volume using a positive lower bound on an open parameter region.
4. For every a > 1, prove a positive lower bound for the radial determinant on a compact meridian interval and a sufficiently distant transverse tail. Integrate this bound to prove infinite total volume for every finite n >= 1.
5. Formalize global injectivity and smooth extension over the hyperbolic centre. Treat the negative meridian branch as a separate exact-reflection extension; volume doubling is conditional on that mirror construction and must not be used to replace the volume proof.
6. Only after these geometric results, investigate curvature invariants, geodesic completeness, and any global spacetime foliation.

## 6. Status rule

DOC-0007 remains **PARTIAL** until the exact finite-positive critical-volume and infinite supercritical-volume theorems, with all definitions and hypotheses, are included in Lean and the complete pinned project passes the placeholder scan and `lake build` on the same source commit. A successful LaTeX/PDF build, an analytic argument in the manuscript, or a successful build of helper lemmas alone does not qualify as Lean verification.
