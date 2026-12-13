# DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 13 December 2026  
**Active geometry:** DOC-0007 Gaussian-tapered hyperbolic spacelike hypersurfaces.  
**Authoritative branch:** `main`  
**Latest verified proof source commit:** `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83`  
**Overall DOC-0007 status: PARTIAL**

> This is a verification record, not a claim that the full global geometric construction is complete. The finite-positive critical volume and infinite supercritical volume are both Lean-verified on the currently formalized positive meridian/transverse quadrant. The negative branch, smooth centre completion, and global geometric analysis remain open.

## 1. Mathematical target

For every finite hyperbolic section dimension n >= 1, DOC-0007 aims to prove:

`0 < Vol₊(1,n) < infinity`, and `Vol₊(a,n) = infinity` for every `a > 1`, where `Vol₊` denotes the current positive-branch volume.

The critical parameter is a = 1. The proposed transition concerns integration over the unbounded positive meridian/transverse parameter quadrant. It is not a claim of a local singularity or a pointwise blow-up at a finite location. The radial Lean densities omit the angular unit-sphere area factor; for every finite integer n ≥ 1 this is a finite, strictly positive multiplier, so including it does not change the finite-positive or infinite classification.

The active Gaussian taper is

`F_a(u,r) = sqrt(a) u - (sqrt(a) u - f_a(u)) exp(-(u r)^2)`,

with

`f_a(u) = sqrt(a u^2 - 1/(a u^2))`.

At r = 0 the construction recovers the original meridian.

## 2. Verified Lean frontier on main

Full pinned Lean workflow [#198](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49127331125) succeeded on source commit `6d47ee96a529c2aa106cbae5be647c89afdb04a3`. It passed the forbidden-placeholder/user-axiom scan and the complete project `lake build`.

The verified DOC-0007 results include:

- **TAPER-001–004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009–010:** profile-gap and slope-excess bounds, plus integrability of the critical slope excess and its square root.
- **TAPER-011 — `criticalVolumeMajorant_integrableOn`:** the separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n >= 1.
- **TAPER-012 — `criticalTransformedVolumeDensity_le_majorant`:** the exact transformed critical density is pointwise bounded by that majorant for u > 1, w >= 0, n >= 1.
- **TAPER-013 — `criticalTransformedVolumeDensity_integrableOn`:** the exact transformed critical density is integrable over the full parameter quadrant for every real n >= 1.
- **TAPER-014 — `criticalOriginalVolumeDensity_transformed`:** under w = u r, the original density at r = w/u equals u times the transformed density. This is the pointwise density/Jacobian identity.
- **TAPER-015 — `criticalOriginalRadialSliceIntegral_eq`:** for each fixed u > 1, the original and transformed radial slice integrals agree under w = u r. Verified by full pinned main workflow [#191](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49125054657).
- **TAPER-016 — `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_eq_transformed`, and `criticalOriginalTotalVolume_pos`:** Fubini/product-measure transfer proves integrability and strict positivity of the original-coordinate critical volume on the positive quadrant, and equality of its total integral with the transformed critical integral.
- **TAPER-017 — `radialGramDeterminantFactored_ge_supercritical`:** for a > 1, the factorized radial Gram determinant is bounded below by u²(a−1) throughout the interior domain.
- **TAPER-018 — `supercriticalTotalVolumeENN_eq_top`:** for every a > 1 and n ≥ 1, the extended-real integral of the supercritical induced-volume density over the full positive meridian/transverse quadrant is +∞. The proof combines TAPER-017 with a uniform positive density lower bound on the unbounded strip u > 2, r > 1 and the infinite Lebesgue measure of that strip.

TAPER-011 and TAPER-012 were first verified by full pinned workflow [#165](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49114273828); TAPER-013 by [#171](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49115810628); and TAPER-014 by [#183](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49123194673). TAPER-015 passed in [#191](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49125054657). The full build [#198](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49127331125) verifies TAPER-016 and TAPER-017. Full pinned workflow [#66](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49129953698) verifies TAPER-018 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83`, completing the positive-branch finite-to-infinite classification.

The finite-positive critical result and infinite supercritical result apply to the positive meridian/transverse parameter quadrant currently represented in the formalization. The negative meridian branch and smooth centre completion have not yet been added, so no unproved doubling or global completion is assumed.

## 3. Exact remaining proof obligations

The positive-branch finite-to-infinite transition is no longer an open proof obligation: TAPER-016 establishes finite strict positivity at a = 1, and TAPER-018 establishes infinite extended-real volume for every a > 1. The remaining work is global geometric completion:

1. Extend the construction to the negative meridian branch by the exact reflection intended for the complete model, and prove its measure relation rather than assuming a factor of two.
2. Formalize smooth extension at the hyperbolic centre and prove global injectivity/regularity.
3. Compute curvature invariants, assess geodesic completeness, and define any global spacetime foliation.

The full DOC-0007 status remains PARTIAL until these geometric and physical obligations are addressed. No unproved doubling or global completion is assumed.

TAPER-005 and TAPER-006 are verified on the positive branch; their corresponding full-model geometry remains PARTIAL until negative-branch and centre completion are proved. TAPER-007 remains partial, and TAPER-008 remains open.

## 4. Build and document history

- Full pinned Lean [workflow #165](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49114273828) verified TAPER-011 and TAPER-012 on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f`.
- Full pinned Lean [workflow #171](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49115810628) verified TAPER-013 on source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`.
- Full pinned Lean [workflow #183](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49123194673) verified TAPER-014 on source commit `0abda0fe751fdd495ae3981d7e8ea80db91de9a1`.
- Full pinned Lean [workflow #191](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49125054657) verified TAPER-015 and strict positivity of the transformed critical quadrant integral on source commit `5fd44f6aac3468620a26f2b92ea60aa7074d3984`.
- Full pinned Lean [workflow #198](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49127331125) verified TAPER-016 and TAPER-017 on source commit `6d47ee96a529c2aa106cbae5be647c89afdb04a3`.
- Full pinned Lean build [workflow #66](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49129953698) verified TAPER-018 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83`. The job passed the forbidden-placeholder/user-axiom scan and complete pinned `lake build` (18,258 jobs), then completed its PDF build.
- Earlier cleanup/merge baselines: main workflow #178 and merged-main workflow #181 passed as recorded in the previous verification history.

No claim of novelty or completed Einstein-equation cosmological solution is made.

## 5. Exact verification rule

A claim is called **Lean-verified** only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder scan passes, and the full pinned project builds successfully. A failed or pending run never counts as verification. A successful PDF build is not itself a mathematical proof.
