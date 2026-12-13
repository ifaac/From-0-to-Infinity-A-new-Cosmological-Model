# DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 13 December 2026  
**Active geometry:** DOC-0007 Gaussian-tapered hyperbolic spacelike hypersurfaces.  
**Authoritative branch:** `main`  
**Overall DOC-0007 status: PARTIAL**

> This is a verification record, not a proof of the complete global volume classification. DOC-0007 is the active geometric construction; the total-volume dichotomy remains PARTIAL.

## 1. Mathematical target

For every finite hyperbolic section dimension n >= 1, DOC-0007 aims to prove:

`0 < Vol(1,n) < infinity`, and `Vol(a,n) = infinity` for every `a > 1`.

The critical parameter is a = 1. The proposed transition concerns integration over the entire unbounded hypersurface. It is not a claim of a local singularity or a pointwise blow-up at a finite location.

The active Gaussian taper is

`F_a(u,r) = sqrt(a) u - (sqrt(a) u - f_a(u)) exp(-(u r)^2)`,

with

`f_a(u) = sqrt(a u^2 - 1/(a u^2))`.

At r = 0 the construction recovers the original meridian.

## 2. Verified Lean frontier on main

The active project is now on `main` at merge commit `7ba0f3537d973a9c52bfc08cf13a95b3c696015d`.

The main-branch full pinned Lean [workflow #181](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49122028556) completed successfully on that exact commit. It passed the forbidden-placeholder/user-axiom scan and the complete `lake build`.

The verified DOC-0007 helper results include:

- **TAPER-001–004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009–010:** profile-gap and slope-excess bounds, plus integrability of the critical slope excess and its square root.
- **TAPER-011 — `criticalVolumeMajorant_integrableOn`:** the separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n >= 1.
- **TAPER-012 — `criticalTransformedVolumeDensity_le_majorant`:** the exact transformed critical induced-volume density is pointwise bounded by that majorant for u > 1, w >= 0, n >= 1.
- **TAPER-013 — `criticalTransformedVolumeDensity_integrableOn`:** the exact transformed critical density is integrable over the full parameter quadrant for every real n >= 1.

TAPER-011 and TAPER-012 were first verified by full pinned workflow [#165](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49114273828); TAPER-013 was first verified by [#171](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49115810628). All three are now merged into `main`, and their inclusion in the merged project is covered by successful main workflow #181.

The post-cleanup full pinned build [#178](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49118644044) also succeeded before the merge. The main-branch mathematical-notes/PDF workflow [#41](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49122028601) completed successfully.

## 3. Exact remaining proof obligations

The higher-dimensional global volume classification is **not yet proved**. The next steps are:

1. **Coordinate-to-geometric volume transfer.** Make the original `(u,r)` hypersurface-volume density and the transformed `(u,w)` density explicit, including the substitution `w = u r), its Jacobian, the radial Gram determinant scaling, and the precise measure/domain hypotheses. Then prove that TAPER-013 gives finiteness of the geometric critical volume.
2. **Strict positivity at a = 1.** Prove a positive lower bound on a nonempty open parameter rectangle and use positive measure to show the critical total volume is strictly positive.
3. **Supercritical divergence.** For each a > 1, find a compact meridian interval on which the radial determinant has a uniform positive lower bound for all sufficiently large transverse radius. Integrating over the unbounded transverse tail should then establish infinite volume for every finite n >= 1.
4. **Negative branch and centre.** Extend the construction to the negative meridian branch by the exact reflection intended for the complete model; separately formalize smooth extension at the hyperbolic centre and global injectivity. Do not assume volume doubling until the reflected construction and its measure relation are proved.
5. **Later geometric analysis.** Curvature invariants, geodesic completeness, and any global spacetime foliation remain subsequent questions.

The global results TAPER-005 and TAPER-006 remain **PARTIAL**. TAPER-007 remains partial, and TAPER-008 remains open.

## 4. Build and document history

- PR #25, source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f`: full pinned Lean workflow #165 passed and verified TAPER-011 and TAPER-012.
- PR #25, source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`: full pinned Lean workflow #171 passed and verified TAPER-013.
- Cleaned active source commit `65493f2945cf902d4a88292474b78bcd8279fc0c`: full pinned Lean workflow #178 passed after removal of the obsolete geometry module and aggregate import.
- Main merge commit `7ba0f3537d973a9c52bfc08cf13a95b3c696015d`: full pinned Lean workflow #181 passed; Markdown workflow [#82](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49122028522) passed; mathematical-notes/PDF workflow #41 passed.

No claim of novelty or completed Einstein-equation cosmological solution is made.

## 5. Exact verification rule

A claim is called **Lean-verified** only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder scan passes, and the full pinned project builds successfully. A failed or pending run never counts as verification. A successful PDF build is not itself a mathematical proof.
