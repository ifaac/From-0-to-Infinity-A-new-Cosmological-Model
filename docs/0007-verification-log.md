# DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 14 December 2026  
**Development branch:** work/edge-free-signed-meridian (draft PR [#26](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/pull/26))  
**Overall status:** PARTIAL — branch volumes are formalized; connected edge-free completion remains open.

> The positive and negative-x branches have equal induced metrics and equal volume densities. The negative-x branch is the time-reversed past-cone component, not the negative-Z reflection. Their combined critical volume is finite and positive, and their combined supercritical volume is infinite. However, TAPER-024 proves that both components have finite limiting boundaries and remain separated in ambient time. Their union is not a connected edge-free hypersurface.

## 1. Positive-branch volume classification

For every finite hyperbolic section dimension $`n\geq1`$, the positive-branch result is

```math
0\lt V_+(1,n)\lt\infty,\qquad V_+(a,n)=+\infty\quad(a>1).
```

Here $`V_+`$ is the induced-volume integral over the positive meridian/transverse parameter quadrant. The radial densities omit the angular unit-sphere area factor; for finite integer $`n\geq1`$, it is finite and strictly positive, so it does not change the finite/infinite classification.

TAPER-016 proves integrability and strict positivity of the critical density over the full positive quadrant. TAPER-018 proves infinite extended-real volume for every $`a>1`$ and $`n\geq1`$. The divergence is a global tail effect; no finite-coordinate singularity is asserted.

The active height profile is

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2},\qquad f_a(u)=\sqrt{a u^2-\frac{1}{a u^2}}.
```

It recovers the original meridian at $`r=0`$.

## 2. Positive-branch Lean claims

- TAPER-001–004: centre recovery, exact radial Gram determinant, derivative formulas, and positive definiteness of the radial metric block.
- TAPER-009–010: profile-gap and slope-excess bounds and critical integrability estimates.
- TAPER-011–013: Gaussian-majorant integrability, transformed-density domination, and transformed critical-density integrability.
- TAPER-014–016: density/Jacobian identity under $`w=ur`$, radial-slice substitution, and finite-positive original-coordinate critical volume.
- TAPER-017–018: uniform supercritical determinant lower bound and infinite supercritical total volume.

Key declarations include criticalOriginalVolumeDensity_integrableOn, criticalOriginalTotalVolume_pos, radialGramDeterminantFactored_ge_supercritical, and supercriticalTotalVolumeENN_eq_top.

## 3. Separate negative-Z reflection

The negative-Z sheet is defined by

```math
F^-_a(u,r)=-F_a(u,r).
```

TAPER-019 proves that this ambient reflection preserves the radial determinant and volume density, so the branch-labelled sum is twice the one-branch volume. TAPER-021 proves that the two sheets do not meet along the natural lower meridian boundary. At $`u_0=a^{-1/2}`$,

```math
F_a(u_0,r)=1-e^{-r^2/a},\qquad F^-_a(u_0,r)=-\left(1-e^{-r^2/a}\right).
```

For every $`r>0`$ these heights have opposite nonzero signs. Thus negative-Z reflection alone does not provide a smooth lower-boundary gluing.

## 4. The actual negative-x branch

The original generating curve is even in $`x`$. Its negative-x branch is not the negative-Z reflection; it is the past-cone time-reversal image of the positive-x branch:

```math
(T,X,Z)\longmapsto(-T,X,Z).
```

In signed Milne coordinates,

```math
\Phi^-_a(u,\eta)=\left(-u\cosh\eta,\ u\sinh\eta,\ F_a(u,\eta)\right),\qquad u>a^{-1/2},\quad\eta\in\mathbb R.
```

At $`\eta=0`$ this is the original negative-x meridian. Signed rapidity covers the transverse spatial direction without a polar-coordinate seam.

TAPER-022 proves that the past-cone chart is open, its immersion is smooth at interior points and injective, and its image is disjoint from the future-cone image. The time-reversal map preserves the induced radial metric coefficients, Gram determinant, and local volume density. The negative-x critical volume equals the positive-branch finite-positive volume, while its supercritical extended-real volume is $`+\infty`$. The sum over both x-sign branches is exactly twice the positive-branch contribution.

TAPER-023 proves the conditional time-dependent jump for the combined x-sign branches. If $`a:\mathbb R\to\mathbb R`$ is strictly increasing with $`a(t_0)=1`$, every later $`t_0<t`$ has infinite combined volume on the same fixed chart $`u>1,\ r>0`$. This does not derive the history $`a(t)`$ from Einstein's equations.

## 5. Finite limiting ends and separation

Let $`u_0=a^{-1/2}`$. TAPER-024 proves that the negative-x immersion has a finite limiting boundary point at each finite signed rapidity:

```math
\lim_{u\downarrow u_0}\Phi^-_a(u,\eta)=\left(-u_0\cosh\eta,\ u_0\sinh\eta,\ 1-e^{-\eta^2/a}\right).
```

The positive-x interior satisfies $`T=u\cosh\eta>u_0`$, while the negative-x interior satisfies $`T=-u\cosh\eta<-u_0`$. Therefore the two components remain separated by a finite gap in ambient time. Each has a finite limiting boundary; their disjoint union doubles the volume contribution but does not connect those boundaries or remove the finite ends.

TAPER-024 is formalized by surfaceHeight_continuousAt_natural_meridian_endpoint, negativeXRapidImmersion_boundary_value, negativeXRapidImmersion_tendsto_boundary, positiveXRapidTime_gt_endpoint, and negativeXRapidTime_lt_endpoint. This result does not rule out a different connecting construction; it proves that the two x-sign components by themselves do not supply one.

## 6. Remaining geometric and physical obligations

DOC-0007 remains PARTIAL. The principal remaining task is to construct a connected completion across the finite limiting ends of the two x-sign components, with a smooth positive-definite induced metric and controlled volume. The higher-dimensional angular-centre extension, global embedding/foliation, curvature invariants, and any Einstein-equation matter model also remain open.

This is a kinematic embedding in flat ambient Minkowski space, not a completed matter-filled solution of Einstein's equations.

## 7. Verification history

- Main-branch full pinned builds [#198](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49127331125) and [#66](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49129953698) verified TAPER-016–018.
- Main-branch workflows [#286](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49285270972), [#287](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49286793086), and [#288](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49288112577) verified TAPER-019–021 and the prior moving/time-dependent declarations.
- Development-branch workflow [#493127](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49312766284) passed the full pinned Lean build for TAPER-022–023 on source commit 0e916db059acd9dbd72e555c2521c9241fb395ce.
- Development-branch workflow [#312](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49319941097) passed the forbidden-placeholder/user-axiom scan and full pinned lake build on source commit f2d6faafee53fa1a10fcada59f4a4e1a5fbd4b51, verifying TAPER-024.

## 8. Exact verification rule

A claim is called Lean-verified only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder/user-axiom scan passes, and the complete pinned project builds successfully. A failed or pending run never counts as verification. A successful PDF build is not itself a mathematical proof.