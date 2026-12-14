# DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 14 December 2026  
**Active geometry:** DOC-0007 Gaussian-tapered hyperbolic spacelike hypersurfaces.  
**Authoritative branch:** \`main\`  
**Latest verified Lean source commit:** \`46263583dcc83a67317b22ff87c3fe4ed074e3e2\`  
**Overall DOC-0007 status: PARTIAL**

> The finite-positive critical volume and infinite supercritical volume are Lean-verified on the positive meridian/transverse branch. A Z-reflected copy and its branch-volume identities are also formalized, and a conditional time-dependent volume-jump theorem is proved. However, the reflected copies do not meet along the full natural lower boundary, so they do not yet constitute a smooth edge-free global hypersurface.

## 1. Mathematical target and volume transition

For every finite hyperbolic section dimension $`n\geq1`$, the positive-branch target is

```math
0\ltV_+(1,n)\lt\infty,
\qquad
V_+(a,n)=+\infty\quad(a>1).
```

Here $`V_+`$ is the induced-volume integral over the positive meridian/transverse parameter quadrant. The radial densities omit the angular unit-sphere area factor; for each finite integer $`n\geq1`$, that factor is finite and strictly positive and therefore does not change the finite/infinite classification.

TAPER-016 proves that the critical density is integrable over the full positive quadrant and that its total integral is strictly positive. TAPER-018 proves that for every $`a>1`$ and $`n\geq1`$, the extended-real supercritical volume is $`+\infty`$. The divergence is global and comes from the unbounded tail; no pointwise singularity at a finite coordinate is asserted.

The active Gaussian profile is

```math
F_a(u,r)=\sqrt a\,u-
\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2},
\qquad
f_a(u)=\sqrt{a u^2-\frac{1}{a u^2}}.
```

It recovers the original meridian at $`r=0`$.

## 2. Verified positive-branch Lean results

The current full pinned Lean builds include:

- **TAPER-001–004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009–010:** profile-gap and slope-excess bounds, plus integrability of the critical slope excess and its square root.
- **TAPER-011 — \`criticalVolumeMajorant_integrableOn\`:** integrability of the separated Gaussian majorant for every real $`n\geq1`$.
- **TAPER-012 — \`criticalTransformedVolumeDensity_le_majorant\`:** pointwise domination of the transformed critical density.
- **TAPER-013 — \`criticalTransformedVolumeDensity_integrableOn\`:** integrability of the exact transformed critical density.
- **TAPER-014 — \`criticalOriginalVolumeDensity_transformed\`:** exact density/Jacobian identity under $`w=ur`$.
- **TAPER-015 — \`criticalOriginalRadialSliceIntegral_eq\`:** the radial-slice change of variables.
- **TAPER-016 — \`criticalOriginalVolumeDensity_integrableOn\`, \`criticalOriginalTotalVolume_pos\`:** full original-coordinate critical-volume integrability and strict positivity.
- **TAPER-017 — \`radialGramDeterminantFactored_ge_supercritical\`:** the uniform lower bound for the supercritical radial Gram determinant.
- **TAPER-018 — \`supercriticalTotalVolumeENN_eq_top\`:** infinite supercritical volume for every $`a>1`$, $`n\geq1`$.

## 3. Reflected copy and temporal jump

The current source defines the reflected height by $`F^-_a(u,r)=-F_a(u,r)`$, i.e. reflection in the final ambient coordinate $`Z`$. This reflection preserves the radial Gram determinant and local induced-volume density.

**TAPER-019 — reflected branch-volume identities.** Lean proves that the reflected critical and supercritical branch integrals equal their positive-branch counterparts. The branch-labelled sum is exactly twice the one-branch value: finite and strictly positive at $`a=1`$, and $`+\infty`$ for $`a>1`$. This is a result about two labelled copies; it is not a smooth-gluing theorem.

**TAPER-020 — time-dependent transition.** For a strictly increasing parameter history $`a:\mathbb R\to\mathbb R`$, a critical epoch $`a(t_0)=1`$, and any later $`t_0<t`$, Lean proves that the critical three-dimensional density at $`t_0`$ is the critical integrable density, the two-branch critical radial volume is finite and strictly positive, and the two-branch volume at the later slice is $`+\infty`$ on the same fixed coordinate chart $`u>1,r>0`$. The hypothesis is strict monotonicity; the theorem does not derive $`a(t)`$ from Einstein's equations. The angular factor $`2\pi`$ is omitted, as in the dimension-parameterized classification.

## 4. Lower-boundary obstruction to simple reflection

Let $`u_0=a^{-1/2}`$. The exact endpoint calculation is

```math
F_a(u_0,r)=1-e^{-r^2/a},
\qquad
F^-_a(u_0,r)=-\left(1-e^{-r^2/a}\right).
```

For every $`a>0`$ and $`r>0`$, the positive height is strictly positive and the reflected height is strictly negative. At # DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 14 December 2026  
**Active geometry:** DOC-0007 Gaussian-tapered hyperbolic spacelike hypersurfaces.  
**Authoritative branch:** \`main\`  
**Latest verified Lean source commit:** \`46263583dcc83a67317b22ff87c3fe4ed074e3e2\`  
**Overall DOC-0007 status: PARTIAL**

> The finite-positive critical volume and infinite supercritical volume are Lean-verified on the positive meridian/transverse branch. A Z-reflected copy and its branch-volume identities are also formalized, and a conditional time-dependent volume-jump theorem is proved. However, the reflected copies do not meet along the full natural lower boundary, so they do not yet constitute a smooth edge-free global hypersurface.

## 1. Mathematical target and volume transition

For every finite hyperbolic section dimension $`n\geq1`$, the positive-branch target is

```math
0\ltV_+(1,n)\lt\infty,
\qquad
V_+(a,n)=+\infty\quad(a>1).
```

Here $`V_+`$ is the induced-volume integral over the positive meridian/transverse parameter quadrant. The radial densities omit the angular unit-sphere area factor; for each finite integer $`n\geq1`$, that factor is finite and strictly positive and therefore does not change the finite/infinite classification.

TAPER-016 proves that the critical density is integrable over the full positive quadrant and that its total integral is strictly positive. TAPER-018 proves that for every $`a>1`$ and $`n\geq1`$, the extended-real supercritical volume is $`+\infty`$. The divergence is global and comes from the unbounded tail; no pointwise singularity at a finite coordinate is asserted.

The active Gaussian profile is

```math
F_a(u,r)=\sqrt a\,u-
\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2},
\qquad
f_a(u)=\sqrt{a u^2-\frac{1}{a u^2}}.
```

It recovers the original meridian at $`r=0`$.

## 2. Verified positive-branch Lean results

The current full pinned Lean builds include:

- **TAPER-001–004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009–010:** profile-gap and slope-excess bounds, plus integrability of the critical slope excess and its square root.
- **TAPER-011 — \`criticalVolumeMajorant_integrableOn\`:** integrability of the separated Gaussian majorant for every real $`n\geq1`$.
- **TAPER-012 — \`criticalTransformedVolumeDensity_le_majorant\`:** pointwise domination of the transformed critical density.
- **TAPER-013 — \`criticalTransformedVolumeDensity_integrableOn\`:** integrability of the exact transformed critical density.
- **TAPER-014 — \`criticalOriginalVolumeDensity_transformed\`:** exact density/Jacobian identity under $`w=ur`$.
- **TAPER-015 — \`criticalOriginalRadialSliceIntegral_eq\`:** the radial-slice change of variables.
- **TAPER-016 — \`criticalOriginalVolumeDensity_integrableOn\`, \`criticalOriginalTotalVolume_pos\`:** full original-coordinate critical-volume integrability and strict positivity.
- **TAPER-017 — \`radialGramDeterminantFactored_ge_supercritical\`:** the uniform lower bound for the supercritical radial Gram determinant.
- **TAPER-018 — \`supercriticalTotalVolumeENN_eq_top\`:** infinite supercritical volume for every $`a>1`$, $`n\geq1`$.

## 3. Reflected copy and temporal jump

The current source defines the reflected height by $`F^-_a(u,r)=-F_a(u,r)`$, i.e. reflection in the final ambient coordinate $`Z`$. This reflection preserves the radial Gram determinant and local induced-volume density.

**TAPER-019 — reflected branch-volume identities.** Lean proves that the reflected critical and supercritical branch integrals equal their positive-branch counterparts. The branch-labelled sum is exactly twice the one-branch value: finite and strictly positive at $`a=1`$, and $`+\infty`$ for $`a>1`$. This is a result about two labelled copies; it is not a smooth-gluing theorem.

**TAPER-020 — time-dependent transition.** For a strictly increasing parameter history $`a:\mathbb R\to\mathbb R`$, a critical epoch $`a(t_0)=1`$, and any later $`t_0<t`$, Lean proves that the critical three-dimensional density at $`t_0`$ is the critical integrable density, the two-branch critical radial volume is finite and strictly positive, and the two-branch volume at the later slice is $`+\infty`$ on the same fixed coordinate chart $`u>1,r>0`$. The hypothesis is strict monotonicity; the theorem does not derive $`a(t)`$ from Einstein's equations. The angular factor $`2\pi`$ is omitted, as in the dimension-parameterized classification.

## 4. Lower-boundary obstruction to simple reflection

Let $`u_0=a^{-1/2}`$. The exact endpoint calculation is

```math
F_a(u_0,r)=1-e^{-r^2/a},
\qquad
F^-_a(u_0,r)=-\left(1-e^{-r^2/a}\right).
```

For every $`a>0`$ and $`r>0`$, the positive height is strictly positive and the reflected height is strictly negative. r=0`$ the endpoint value is zero, so the closures share only the single corner # DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 14 December 2026  
**Active geometry:** DOC-0007 Gaussian-tapered hyperbolic spacelike hypersurfaces.  
**Authoritative branch:** \`main\`  
**Latest verified Lean source commit:** \`46263583dcc83a67317b22ff87c3fe4ed074e3e2\`  
**Overall DOC-0007 status: PARTIAL**

> The finite-positive critical volume and infinite supercritical volume are Lean-verified on the positive meridian/transverse branch. A Z-reflected copy and its branch-volume identities are also formalized, and a conditional time-dependent volume-jump theorem is proved. However, the reflected copies do not meet along the full natural lower boundary, so they do not yet constitute a smooth edge-free global hypersurface.

## 1. Mathematical target and volume transition

For every finite hyperbolic section dimension $`n\geq1`$, the positive-branch target is

```math
0\ltV_+(1,n)\lt\infty,
\qquad
V_+(a,n)=+\infty\quad(a>1).
```

Here $`V_+`$ is the induced-volume integral over the positive meridian/transverse parameter quadrant. The radial densities omit the angular unit-sphere area factor; for each finite integer $`n\geq1`$, that factor is finite and strictly positive and therefore does not change the finite/infinite classification.

TAPER-016 proves that the critical density is integrable over the full positive quadrant and that its total integral is strictly positive. TAPER-018 proves that for every $`a>1`$ and $`n\geq1`$, the extended-real supercritical volume is $`+\infty`$. The divergence is global and comes from the unbounded tail; no pointwise singularity at a finite coordinate is asserted.

The active Gaussian profile is

```math
F_a(u,r)=\sqrt a\,u-
\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2},
\qquad
f_a(u)=\sqrt{a u^2-\frac{1}{a u^2}}.
```

It recovers the original meridian at $`r=0`$.

## 2. Verified positive-branch Lean results

The current full pinned Lean builds include:

- **TAPER-001–004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009–010:** profile-gap and slope-excess bounds, plus integrability of the critical slope excess and its square root.
- **TAPER-011 — \`criticalVolumeMajorant_integrableOn\`:** integrability of the separated Gaussian majorant for every real $`n\geq1`$.
- **TAPER-012 — \`criticalTransformedVolumeDensity_le_majorant\`:** pointwise domination of the transformed critical density.
- **TAPER-013 — \`criticalTransformedVolumeDensity_integrableOn\`:** integrability of the exact transformed critical density.
- **TAPER-014 — \`criticalOriginalVolumeDensity_transformed\`:** exact density/Jacobian identity under $`w=ur`$.
- **TAPER-015 — \`criticalOriginalRadialSliceIntegral_eq\`:** the radial-slice change of variables.
- **TAPER-016 — \`criticalOriginalVolumeDensity_integrableOn\`, \`criticalOriginalTotalVolume_pos\`:** full original-coordinate critical-volume integrability and strict positivity.
- **TAPER-017 — \`radialGramDeterminantFactored_ge_supercritical\`:** the uniform lower bound for the supercritical radial Gram determinant.
- **TAPER-018 — \`supercriticalTotalVolumeENN_eq_top\`:** infinite supercritical volume for every $`a>1`$, $`n\geq1`$.

## 3. Reflected copy and temporal jump

The current source defines the reflected height by $`F^-_a(u,r)=-F_a(u,r)`$, i.e. reflection in the final ambient coordinate $`Z`$. This reflection preserves the radial Gram determinant and local induced-volume density.

**TAPER-019 — reflected branch-volume identities.** Lean proves that the reflected critical and supercritical branch integrals equal their positive-branch counterparts. The branch-labelled sum is exactly twice the one-branch value: finite and strictly positive at $`a=1`$, and $`+\infty`$ for $`a>1`$. This is a result about two labelled copies; it is not a smooth-gluing theorem.

**TAPER-020 — time-dependent transition.** For a strictly increasing parameter history $`a:\mathbb R\to\mathbb R`$, a critical epoch $`a(t_0)=1`$, and any later $`t_0<t`$, Lean proves that the critical three-dimensional density at $`t_0`$ is the critical integrable density, the two-branch critical radial volume is finite and strictly positive, and the two-branch volume at the later slice is $`+\infty`$ on the same fixed coordinate chart $`u>1,r>0`$. The hypothesis is strict monotonicity; the theorem does not derive $`a(t)`$ from Einstein's equations. The angular factor $`2\pi`$ is omitted, as in the dimension-parameterized classification.

## 4. Lower-boundary obstruction to simple reflection

Let $`u_0=a^{-1/2}`$. The exact endpoint calculation is

```math
F_a(u_0,r)=1-e^{-r^2/a},
\qquad
F^-_a(u_0,r)=-\left(1-e^{-r^2/a}\right).
```

For every $`a>0`$ and $`r>0`$, the positive height is strictly positive and the reflected height is strictly negative. (u_0,0)`$; for every # DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 14 December 2026  
**Active geometry:** DOC-0007 Gaussian-tapered hyperbolic spacelike hypersurfaces.  
**Authoritative branch:** \`main\`  
**Latest verified Lean source commit:** \`46263583dcc83a67317b22ff87c3fe4ed074e3e2\`  
**Overall DOC-0007 status: PARTIAL**

> The finite-positive critical volume and infinite supercritical volume are Lean-verified on the positive meridian/transverse branch. A Z-reflected copy and its branch-volume identities are also formalized, and a conditional time-dependent volume-jump theorem is proved. However, the reflected copies do not meet along the full natural lower boundary, so they do not yet constitute a smooth edge-free global hypersurface.

## 1. Mathematical target and volume transition

For every finite hyperbolic section dimension $`n\geq1`$, the positive-branch target is

```math
0\ltV_+(1,n)\lt\infty,
\qquad
V_+(a,n)=+\infty\quad(a>1).
```

Here $`V_+`$ is the induced-volume integral over the positive meridian/transverse parameter quadrant. The radial densities omit the angular unit-sphere area factor; for each finite integer $`n\geq1`$, that factor is finite and strictly positive and therefore does not change the finite/infinite classification.

TAPER-016 proves that the critical density is integrable over the full positive quadrant and that its total integral is strictly positive. TAPER-018 proves that for every $`a>1`$ and $`n\geq1`$, the extended-real supercritical volume is $`+\infty`$. The divergence is global and comes from the unbounded tail; no pointwise singularity at a finite coordinate is asserted.

The active Gaussian profile is

```math
F_a(u,r)=\sqrt a\,u-
\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2},
\qquad
f_a(u)=\sqrt{a u^2-\frac{1}{a u^2}}.
```

It recovers the original meridian at $`r=0`$.

## 2. Verified positive-branch Lean results

The current full pinned Lean builds include:

- **TAPER-001–004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009–010:** profile-gap and slope-excess bounds, plus integrability of the critical slope excess and its square root.
- **TAPER-011 — \`criticalVolumeMajorant_integrableOn\`:** integrability of the separated Gaussian majorant for every real $`n\geq1`$.
- **TAPER-012 — \`criticalTransformedVolumeDensity_le_majorant\`:** pointwise domination of the transformed critical density.
- **TAPER-013 — \`criticalTransformedVolumeDensity_integrableOn\`:** integrability of the exact transformed critical density.
- **TAPER-014 — \`criticalOriginalVolumeDensity_transformed\`:** exact density/Jacobian identity under $`w=ur`$.
- **TAPER-015 — \`criticalOriginalRadialSliceIntegral_eq\`:** the radial-slice change of variables.
- **TAPER-016 — \`criticalOriginalVolumeDensity_integrableOn\`, \`criticalOriginalTotalVolume_pos\`:** full original-coordinate critical-volume integrability and strict positivity.
- **TAPER-017 — \`radialGramDeterminantFactored_ge_supercritical\`:** the uniform lower bound for the supercritical radial Gram determinant.
- **TAPER-018 — \`supercriticalTotalVolumeENN_eq_top\`:** infinite supercritical volume for every $`a>1`$, $`n\geq1`$.

## 3. Reflected copy and temporal jump

The current source defines the reflected height by $`F^-_a(u,r)=-F_a(u,r)`$, i.e. reflection in the final ambient coordinate $`Z`$. This reflection preserves the radial Gram determinant and local induced-volume density.

**TAPER-019 — reflected branch-volume identities.** Lean proves that the reflected critical and supercritical branch integrals equal their positive-branch counterparts. The branch-labelled sum is exactly twice the one-branch value: finite and strictly positive at $`a=1`$, and $`+\infty`$ for $`a>1`$. This is a result about two labelled copies; it is not a smooth-gluing theorem.

**TAPER-020 — time-dependent transition.** For a strictly increasing parameter history $`a:\mathbb R\to\mathbb R`$, a critical epoch $`a(t_0)=1`$, and any later $`t_0<t`$, Lean proves that the critical three-dimensional density at $`t_0`$ is the critical integrable density, the two-branch critical radial volume is finite and strictly positive, and the two-branch volume at the later slice is $`+\infty`$ on the same fixed coordinate chart $`u>1,r>0`$. The hypothesis is strict monotonicity; the theorem does not derive $`a(t)`$ from Einstein's equations. The angular factor $`2\pi`$ is omitted, as in the dimension-parameterized classification.

## 4. Lower-boundary obstruction to simple reflection

Let $`u_0=a^{-1/2}`$. The exact endpoint calculation is

```math
F_a(u_0,r)=1-e^{-r^2/a},
\qquad
F^-_a(u_0,r)=-\left(1-e^{-r^2/a}\right).
```

For every $`a>0`$ and $`r>0`$, the positive height is strictly positive and the reflected height is strictly negative. r>0`$ the lower boundary points remain separated. Along the interior meridian, the two heights also have opposite nonzero signs.

**TAPER-021** formalizes this statement through \`surfaceHeight_at_natural_meridian_endpoint\` and \`reflectedBranches_boundary_heights_ne\`. It establishes why merely adding the mirror copy does not remove the lower boundary. A genuine edge-free completion needs a revised signed-coordinate/taper construction and a fresh proof of smoothness, immersion regularity, and positive definiteness.

The present $`Z\mapsto-Z`$ reflection should not automatically be identified with every possible extension of the original curve to a negative meridian parameter. The exact geometric meaning of that additional extension must be fixed separately.

## 5. Remaining geometric and physical obligations

DOC-0007 remains **PARTIAL**. The principal remaining tasks are:

1. Construct and prove a smooth edge-free continuation across the lower meridian boundary; the current reflected copies do not provide it.
2. Prove smooth extension at the hyperbolic centre for the full $`n\geq2`$ geometry, together with global injectivity and regularity.
3. Compute and classify curvature invariants, investigate the finite-distance asymptotic end, and establish any global spacetime foliation.
4. Separately test any proposed spacetime metric against Einstein's equations, conservation laws, and explicit matter/energy assumptions.

This is a kinematic embedding in flat ambient Minkowski space, not a completed matter-filled solution of Einstein's equations.

## 6. Verification history

- [Workflow #198](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49127331125) verified TAPER-016 and TAPER-017 on source commit \`6d47ee96a529c2aa106cbae5be647c89afdb04a3\`.
- [Workflow #66](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49129953698) verified TAPER-018 on source commit \`81a54dd7fa76a2836b389eb80fe2ad7d41e18f83\`.
- [Workflow #286](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49285270972) passed the placeholder scan and full pinned \`lake build\` on source commit \`e4e7460770ee85ea718daaf9af654cddadedd06e\`; it verifies the moving-embedding and time-dependent declarations, including TAPER-019 and TAPER-020.
- [Workflow #287](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49286793086) passed the placeholder scan and full pinned \`lake build\` on source commit \`46263583dcc83a67317b22ff87c3fe4ed074e3e2\`, verifying TAPER-021.
- Mathematical-notes/PDF workflows [#146](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49285270993) and [#147](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49286793071) succeeded after the full Lean build.

## 7. Exact verification rule

A claim is called **Lean-verified** only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder/user-axiom scan passes, and the complete pinned project builds successfully. A failed or pending run never counts as verification. A successful PDF build is not itself a mathematical proof.
