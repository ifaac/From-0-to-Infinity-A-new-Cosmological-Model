# DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 14 December 2026  
**Active geometry:** DOC-0007 Gaussian-tapered hyperbolic spacelike hypersurfaces.  
**Development branch:** `work/edge-free-signed-meridian` (draft PR [#26](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/pull/26))  
**Latest verified negative-x source commit:** `0e916db059acd9dbd72e555c2521c9241fb395ce`  
**Overall DOC-0007 status: PARTIAL**

> The finite-positive critical volume and infinite supercritical volume are Lean-verified on the positive branch. The original negative-x branch is now formalized separately as the past-cone time-reversal component, with the same induced metric and volume density. This is distinct from the separate Z-reflected sheet, which does not glue along its lower boundary. The combined x-sign branches satisfy the same finite-to-infinite classification and a conditional time-dependent jump on a fixed chart. Higher-dimensional centre regularity, curvature, and global spacetime geometry remain open.

## 1. Positive-branch volume classification

For every finite hyperbolic section dimension $`n\geq1`$, the positive-branch result is

```math
0\lt V_+(1,n)\lt\infty,\qquad V_+(a,n)=+\infty\quad(a>1).
```

Here $`V_+`$ is the induced-volume integral over the positive meridian/transverse parameter quadrant. The radial densities omit the angular unit-sphere area factor; for each finite integer $`n\geq1`$, that factor is finite and strictly positive and does not change the finite/infinite classification.

TAPER-016 proves integrability and strict positivity of the critical density over the full positive quadrant. TAPER-018 proves infinite extended-real volume for every $`a>1`$ and $`n\geq1`$. The divergence is a global tail effect; no finite-coordinate singularity is asserted.

The active height profile is

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2},\qquad f_a(u)=\sqrt{a u^2-\frac{1}{a u^2}}.
```

It recovers the original meridian at $`r=0`$.

## 2. Positive-branch Lean claims

The full pinned builds verify the following claim groups:

- **TAPER-001–004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009–010:** profile-gap and slope-excess bounds and critical integrability estimates.
- **TAPER-011–013:** Gaussian majorant integrability, pointwise transformed-density domination, and transformed critical-density integrability.
- **TAPER-014–016:** exact density/Jacobian identity under $`w=ur`$, radial-slice substitution, and transfer to the original-coordinate finite-positive critical volume.
- **TAPER-017–018:** uniform supercritical determinant lower bound and infinite supercritical total volume.

Key declarations include `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_pos`, `radialGramDeterminantFactored_ge_supercritical`, and `supercriticalTotalVolumeENN_eq_top`.

## 3. Separate Z-reflection: a boundary obstruction

The positive-height sheet and its Z-reflection are

```math
F_a^-(u,r)=-F_a(u,r).
```

This ambient reflection preserves the radial determinant and density. TAPER-019 proves that the reflected critical and supercritical volume integrals equal the positive-branch integrals, so their branch-labelled sum is exactly twice the one-branch result.

However, at the natural lower meridian endpoint $`u_0=a^{-1/2}`$,

```math
F_a(u_0,r)=1-e^{-r^2/a},\qquad F_a^-(u_0,r)=-\left(1-e^{-r^2/a}\right).
```

For every $`r>0`$, these heights have opposite nonzero signs. Their closures share only the single corner $`(u_0,0)`$. TAPER-021 formalizes this obstruction. Therefore the Z-reflection is not a smooth gluing of the lower boundary.

## 4. The actual negative-x branch

The original generating curve is even in its parameter $`x`$. Its negative-x branch is **not** the negative-Z reflection. It is the past-cone time-reversal image of the positive-x branch:

```math
(T,X,Z)\longmapsto(-T,X,Z).
```

In signed Milne coordinates, the past-cone immersion is

```math
\Phi^-_{a}(u,\eta)=\left(-u\cosh\eta,\ u\sinh\eta,\ F_a(u,\eta)\right),\qquad u>a^{-1/2},\quad\eta\in\mathbb R.
```

At $`\eta=0`$, it has meridian $`(T,X,Z)=(-u,0,f_a(u))`$, which is the original negative-x branch. The signed-rapidity coordinate $`\eta\in\mathbb R`$ covers the transverse spatial direction without a polar-coordinate seam.

**TAPER-022** formalizes the negative-x branch in `CosmologicalModel.SignedMeridian`. Its parameter domain is open; the past-cone immersion is smooth at each interior point, injective, and disjoint from the future-cone image because the time coordinate has opposite sign. Its induced radial metric coefficients and Gram determinant agree exactly with those of the positive-x branch.

The negative-x induced-volume density equals the positive-x density pointwise. Consequently, its critical volume is the same finite strictly positive value, and its supercritical extended-real volume is the same $`+\infty`$. The combined positive-x / negative-x volume is exactly twice the positive-branch contribution.

Important limitation: the formalized past-cone component is a disjoint connected component, not a proof of a connected smooth hypersurface through the null apex. The higher-dimensional angular-centre extension and global spacetime completion remain open.

## 5. Conditional time-dependent jump on the two x-sign branches

**TAPER-023** defines the combined positive-x / negative-x supercritical volume on the same fixed chart $`u>1,\ r>0`$. It proves that if $`a:\mathbb R\to\mathbb R`$ is strictly increasing and $`a(t_0)=1`$, then for every later $`t_0<t`$ the combined volume is $`+\infty`$. No change of integration domain is used. The result is conditional on the specified monotone parameter history; it does not derive that history from Einstein's equations.

## 6. Finite ends of the two x-sign branches

**TAPER-024** formalizes the limiting boundary of the negative-x past-cone component. With # DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 14 December 2026  
**Active geometry:** DOC-0007 Gaussian-tapered hyperbolic spacelike hypersurfaces.  
**Development branch:** `work/edge-free-signed-meridian` (draft PR [#26](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/pull/26))  
**Latest verified negative-x source commit:** `0e916db059acd9dbd72e555c2521c9241fb395ce`  
**Overall DOC-0007 status: PARTIAL**

> The finite-positive critical volume and infinite supercritical volume are Lean-verified on the positive branch. The original negative-x branch is now formalized separately as the past-cone time-reversal component, with the same induced metric and volume density. This is distinct from the separate Z-reflected sheet, which does not glue along its lower boundary. The combined x-sign branches satisfy the same finite-to-infinite classification and a conditional time-dependent jump on a fixed chart. Higher-dimensional centre regularity, curvature, and global spacetime geometry remain open.

## 1. Positive-branch volume classification

For every finite hyperbolic section dimension $`n\geq1`$, the positive-branch result is

```math
0\lt V_+(1,n)\lt\infty,\qquad V_+(a,n)=+\infty\quad(a>1).
```

Here $`V_+`$ is the induced-volume integral over the positive meridian/transverse parameter quadrant. The radial densities omit the angular unit-sphere area factor; for each finite integer $`n\geq1`$, that factor is finite and strictly positive and does not change the finite/infinite classification.

TAPER-016 proves integrability and strict positivity of the critical density over the full positive quadrant. TAPER-018 proves infinite extended-real volume for every $`a>1`$ and $`n\geq1`$. The divergence is a global tail effect; no finite-coordinate singularity is asserted.

The active height profile is

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2},\qquad f_a(u)=\sqrt{a u^2-\frac{1}{a u^2}}.
```

It recovers the original meridian at $`r=0`$.

## 2. Positive-branch Lean claims

The full pinned builds verify the following claim groups:

- **TAPER-001–004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009–010:** profile-gap and slope-excess bounds and critical integrability estimates.
- **TAPER-011–013:** Gaussian majorant integrability, pointwise transformed-density domination, and transformed critical-density integrability.
- **TAPER-014–016:** exact density/Jacobian identity under $`w=ur`$, radial-slice substitution, and transfer to the original-coordinate finite-positive critical volume.
- **TAPER-017–018:** uniform supercritical determinant lower bound and infinite supercritical total volume.

Key declarations include `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_pos`, `radialGramDeterminantFactored_ge_supercritical`, and `supercriticalTotalVolumeENN_eq_top`.

## 3. Separate Z-reflection: a boundary obstruction

The positive-height sheet and its Z-reflection are

```math
F_a^-(u,r)=-F_a(u,r).
```

This ambient reflection preserves the radial determinant and density. TAPER-019 proves that the reflected critical and supercritical volume integrals equal the positive-branch integrals, so their branch-labelled sum is exactly twice the one-branch result.

However, at the natural lower meridian endpoint $`u_0=a^{-1/2}`$,

```math
F_a(u_0,r)=1-e^{-r^2/a},\qquad F_a^-(u_0,r)=-\left(1-e^{-r^2/a}\right).
```

For every $`r>0`$, these heights have opposite nonzero signs. Their closures share only the single corner $`(u_0,0)`$. TAPER-021 formalizes this obstruction. Therefore the Z-reflection is not a smooth gluing of the lower boundary.

## 4. The actual negative-x branch

The original generating curve is even in its parameter $`x`$. Its negative-x branch is **not** the negative-Z reflection. It is the past-cone time-reversal image of the positive-x branch:

```math
(T,X,Z)\longmapsto(-T,X,Z).
```

In signed Milne coordinates, the past-cone immersion is

```math
\Phi^-_{a}(u,\eta)=\left(-u\cosh\eta,\ u\sinh\eta,\ F_a(u,\eta)\right),\qquad u>a^{-1/2},\quad\eta\in\mathbb R.
```

At $`\eta=0`$, it has meridian $`(T,X,Z)=(-u,0,f_a(u))`$, which is the original negative-x branch. The signed-rapidity coordinate $`\eta\in\mathbb R`$ covers the transverse spatial direction without a polar-coordinate seam.

**TAPER-022** formalizes the negative-x branch in `CosmologicalModel.SignedMeridian`. Its parameter domain is open; the past-cone immersion is smooth at each interior point, injective, and disjoint from the future-cone image because the time coordinate has opposite sign. Its induced radial metric coefficients and Gram determinant agree exactly with those of the positive-x branch.

The negative-x induced-volume density equals the positive-x density pointwise. Consequently, its critical volume is the same finite strictly positive value, and its supercritical extended-real volume is the same $`+\infty`$. The combined positive-x / negative-x volume is exactly twice the positive-branch contribution.

Important limitation: the formalized past-cone component is a disjoint connected component, not a proof of a connected smooth hypersurface through the null apex. The higher-dimensional angular-centre extension and global spacetime completion remain open.

## 5. Conditional time-dependent jump on the two x-sign branches

**TAPER-023** defines the combined positive-x / negative-x supercritical volume on the same fixed chart $`u>1,\ r>0`$. It proves that if $`a:\mathbb R\to\mathbb R`$ is strictly increasing and $`a(t_0)=1`$, then for every later $`t_0<t`$ the combined volume is $`+\infty`$. No change of integration domain is used. The result is conditional on the specified monotone parameter history; it does not derive that history from Einstein's equations.

u_0=a^{-1/2}`$, its finite endpoint at each finite signed rapidity is
```math
\lim_{u\downarrow u_0}\Phi^-_a(u,\eta)
=\left(-u_0\cosh\eta,\ u_0\sinh\eta,\ 1-e^{-\eta^2/a}\right).
```

The positive-x interior satisfies # DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 14 December 2026  
**Active geometry:** DOC-0007 Gaussian-tapered hyperbolic spacelike hypersurfaces.  
**Development branch:** `work/edge-free-signed-meridian` (draft PR [#26](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/pull/26))  
**Latest verified negative-x source commit:** `0e916db059acd9dbd72e555c2521c9241fb395ce`  
**Overall DOC-0007 status: PARTIAL**

> The finite-positive critical volume and infinite supercritical volume are Lean-verified on the positive branch. The original negative-x branch is now formalized separately as the past-cone time-reversal component, with the same induced metric and volume density. This is distinct from the separate Z-reflected sheet, which does not glue along its lower boundary. The combined x-sign branches satisfy the same finite-to-infinite classification and a conditional time-dependent jump on a fixed chart. Higher-dimensional centre regularity, curvature, and global spacetime geometry remain open.

## 1. Positive-branch volume classification

For every finite hyperbolic section dimension $`n\geq1`$, the positive-branch result is

```math
0\lt V_+(1,n)\lt\infty,\qquad V_+(a,n)=+\infty\quad(a>1).
```

Here $`V_+`$ is the induced-volume integral over the positive meridian/transverse parameter quadrant. The radial densities omit the angular unit-sphere area factor; for each finite integer $`n\geq1`$, that factor is finite and strictly positive and does not change the finite/infinite classification.

TAPER-016 proves integrability and strict positivity of the critical density over the full positive quadrant. TAPER-018 proves infinite extended-real volume for every $`a>1`$ and $`n\geq1`$. The divergence is a global tail effect; no finite-coordinate singularity is asserted.

The active height profile is

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2},\qquad f_a(u)=\sqrt{a u^2-\frac{1}{a u^2}}.
```

It recovers the original meridian at $`r=0`$.

## 2. Positive-branch Lean claims

The full pinned builds verify the following claim groups:

- **TAPER-001–004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009–010:** profile-gap and slope-excess bounds and critical integrability estimates.
- **TAPER-011–013:** Gaussian majorant integrability, pointwise transformed-density domination, and transformed critical-density integrability.
- **TAPER-014–016:** exact density/Jacobian identity under $`w=ur`$, radial-slice substitution, and transfer to the original-coordinate finite-positive critical volume.
- **TAPER-017–018:** uniform supercritical determinant lower bound and infinite supercritical total volume.

Key declarations include `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_pos`, `radialGramDeterminantFactored_ge_supercritical`, and `supercriticalTotalVolumeENN_eq_top`.

## 3. Separate Z-reflection: a boundary obstruction

The positive-height sheet and its Z-reflection are

```math
F_a^-(u,r)=-F_a(u,r).
```

This ambient reflection preserves the radial determinant and density. TAPER-019 proves that the reflected critical and supercritical volume integrals equal the positive-branch integrals, so their branch-labelled sum is exactly twice the one-branch result.

However, at the natural lower meridian endpoint $`u_0=a^{-1/2}`$,

```math
F_a(u_0,r)=1-e^{-r^2/a},\qquad F_a^-(u_0,r)=-\left(1-e^{-r^2/a}\right).
```

For every $`r>0`$, these heights have opposite nonzero signs. Their closures share only the single corner $`(u_0,0)`$. TAPER-021 formalizes this obstruction. Therefore the Z-reflection is not a smooth gluing of the lower boundary.

## 4. The actual negative-x branch

The original generating curve is even in its parameter $`x`$. Its negative-x branch is **not** the negative-Z reflection. It is the past-cone time-reversal image of the positive-x branch:

```math
(T,X,Z)\longmapsto(-T,X,Z).
```

In signed Milne coordinates, the past-cone immersion is

```math
\Phi^-_{a}(u,\eta)=\left(-u\cosh\eta,\ u\sinh\eta,\ F_a(u,\eta)\right),\qquad u>a^{-1/2},\quad\eta\in\mathbb R.
```

At $`\eta=0`$, it has meridian $`(T,X,Z)=(-u,0,f_a(u))`$, which is the original negative-x branch. The signed-rapidity coordinate $`\eta\in\mathbb R`$ covers the transverse spatial direction without a polar-coordinate seam.

**TAPER-022** formalizes the negative-x branch in `CosmologicalModel.SignedMeridian`. Its parameter domain is open; the past-cone immersion is smooth at each interior point, injective, and disjoint from the future-cone image because the time coordinate has opposite sign. Its induced radial metric coefficients and Gram determinant agree exactly with those of the positive-x branch.

The negative-x induced-volume density equals the positive-x density pointwise. Consequently, its critical volume is the same finite strictly positive value, and its supercritical extended-real volume is the same $`+\infty`$. The combined positive-x / negative-x volume is exactly twice the positive-branch contribution.

Important limitation: the formalized past-cone component is a disjoint connected component, not a proof of a connected smooth hypersurface through the null apex. The higher-dimensional angular-centre extension and global spacetime completion remain open.

## 5. Conditional time-dependent jump on the two x-sign branches

**TAPER-023** defines the combined positive-x / negative-x supercritical volume on the same fixed chart $`u>1,\ r>0`$. It proves that if $`a:\mathbb R\to\mathbb R`$ is strictly increasing and $`a(t_0)=1`$, then for every later $`t_0<t`$ the combined volume is $`+\infty`$. No change of integration domain is used. The result is conditional on the specified monotone parameter history; it does not derive that history from Einstein's equations.

T=u\cosh\eta>u_0`$, while the negative-x interior satisfies # DOC-0007: Lean verification log

**Project:** From Zero to Infinity: A New Cosmological Model  
**Date:** 14 December 2026  
**Active geometry:** DOC-0007 Gaussian-tapered hyperbolic spacelike hypersurfaces.  
**Development branch:** `work/edge-free-signed-meridian` (draft PR [#26](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/pull/26))  
**Latest verified negative-x source commit:** `0e916db059acd9dbd72e555c2521c9241fb395ce`  
**Overall DOC-0007 status: PARTIAL**

> The finite-positive critical volume and infinite supercritical volume are Lean-verified on the positive branch. The original negative-x branch is now formalized separately as the past-cone time-reversal component, with the same induced metric and volume density. This is distinct from the separate Z-reflected sheet, which does not glue along its lower boundary. The combined x-sign branches satisfy the same finite-to-infinite classification and a conditional time-dependent jump on a fixed chart. Higher-dimensional centre regularity, curvature, and global spacetime geometry remain open.

## 1. Positive-branch volume classification

For every finite hyperbolic section dimension $`n\geq1`$, the positive-branch result is

```math
0\lt V_+(1,n)\lt\infty,\qquad V_+(a,n)=+\infty\quad(a>1).
```

Here $`V_+`$ is the induced-volume integral over the positive meridian/transverse parameter quadrant. The radial densities omit the angular unit-sphere area factor; for each finite integer $`n\geq1`$, that factor is finite and strictly positive and does not change the finite/infinite classification.

TAPER-016 proves integrability and strict positivity of the critical density over the full positive quadrant. TAPER-018 proves infinite extended-real volume for every $`a>1`$ and $`n\geq1`$. The divergence is a global tail effect; no finite-coordinate singularity is asserted.

The active height profile is

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2},\qquad f_a(u)=\sqrt{a u^2-\frac{1}{a u^2}}.
```

It recovers the original meridian at $`r=0`$.

## 2. Positive-branch Lean claims

The full pinned builds verify the following claim groups:

- **TAPER-001–004:** central-section recovery, exact radial Gram determinant factorization, derivative identities, and positive definiteness of the radial two-coordinate metric block.
- **TAPER-009–010:** profile-gap and slope-excess bounds and critical integrability estimates.
- **TAPER-011–013:** Gaussian majorant integrability, pointwise transformed-density domination, and transformed critical-density integrability.
- **TAPER-014–016:** exact density/Jacobian identity under $`w=ur`$, radial-slice substitution, and transfer to the original-coordinate finite-positive critical volume.
- **TAPER-017–018:** uniform supercritical determinant lower bound and infinite supercritical total volume.

Key declarations include `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_pos`, `radialGramDeterminantFactored_ge_supercritical`, and `supercriticalTotalVolumeENN_eq_top`.

## 3. Separate Z-reflection: a boundary obstruction

The positive-height sheet and its Z-reflection are

```math
F_a^-(u,r)=-F_a(u,r).
```

This ambient reflection preserves the radial determinant and density. TAPER-019 proves that the reflected critical and supercritical volume integrals equal the positive-branch integrals, so their branch-labelled sum is exactly twice the one-branch result.

However, at the natural lower meridian endpoint $`u_0=a^{-1/2}`$,

```math
F_a(u_0,r)=1-e^{-r^2/a},\qquad F_a^-(u_0,r)=-\left(1-e^{-r^2/a}\right).
```

For every $`r>0`$, these heights have opposite nonzero signs. Their closures share only the single corner $`(u_0,0)`$. TAPER-021 formalizes this obstruction. Therefore the Z-reflection is not a smooth gluing of the lower boundary.

## 4. The actual negative-x branch

The original generating curve is even in its parameter $`x`$. Its negative-x branch is **not** the negative-Z reflection. It is the past-cone time-reversal image of the positive-x branch:

```math
(T,X,Z)\longmapsto(-T,X,Z).
```

In signed Milne coordinates, the past-cone immersion is

```math
\Phi^-_{a}(u,\eta)=\left(-u\cosh\eta,\ u\sinh\eta,\ F_a(u,\eta)\right),\qquad u>a^{-1/2},\quad\eta\in\mathbb R.
```

At $`\eta=0`$, it has meridian $`(T,X,Z)=(-u,0,f_a(u))`$, which is the original negative-x branch. The signed-rapidity coordinate $`\eta\in\mathbb R`$ covers the transverse spatial direction without a polar-coordinate seam.

**TAPER-022** formalizes the negative-x branch in `CosmologicalModel.SignedMeridian`. Its parameter domain is open; the past-cone immersion is smooth at each interior point, injective, and disjoint from the future-cone image because the time coordinate has opposite sign. Its induced radial metric coefficients and Gram determinant agree exactly with those of the positive-x branch.

The negative-x induced-volume density equals the positive-x density pointwise. Consequently, its critical volume is the same finite strictly positive value, and its supercritical extended-real volume is the same $`+\infty`$. The combined positive-x / negative-x volume is exactly twice the positive-branch contribution.

Important limitation: the formalized past-cone component is a disjoint connected component, not a proof of a connected smooth hypersurface through the null apex. The higher-dimensional angular-centre extension and global spacetime completion remain open.

## 5. Conditional time-dependent jump on the two x-sign branches

**TAPER-023** defines the combined positive-x / negative-x supercritical volume on the same fixed chart $`u>1,\ r>0`$. It proves that if $`a:\mathbb R\to\mathbb R`$ is strictly increasing and $`a(t_0)=1`$, then for every later $`t_0<t`$ the combined volume is $`+\infty`$. No change of integration domain is used. The result is conditional on the specified monotone parameter history; it does not derive that history from Einstein's equations.

T=-u\cosh\eta<-u_0`$. The two components are therefore separated by a finite time-coordinate gap. Both have finite limiting boundary points; their union doubles the volume contribution but does not connect the two boundaries or remove the finite ends. This is a geometric obstruction to treating branch doubling as an edge-free completion.

The result is proved by `surfaceHeight_continuousAt_natural_meridian_endpoint`, `negativeXRapidImmersion_boundary_value`, `negativeXRapidImmersion_tendsto_boundary`, `positiveXRapidTime_gt_endpoint`, and `negativeXRapidTime_lt_endpoint`. It does not assert that no other connecting geometry exists; it shows that the two x-sign components by themselves do not supply one.

## 7. Remaining geometric and physical obligations

DOC-0007 remains **PARTIAL**. The principal remaining tasks are:

1. Prove smooth extension at the higher-dimensional hyperbolic centre, including the full angular geometry for $`n\geq2`$.
2. Construct a connected completion across the finite limiting ends of the two x-sign components, with a smooth positive-definite induced metric and controlled volume.
3. Compute intrinsic and spacetime curvature invariants and investigate geodesic completeness.
4. Separately test any proposed spacetime metric against Einstein's equations, conservation laws, and explicit matter/energy assumptions.

This is a kinematic embedding in flat ambient Minkowski space, not a completed matter-filled solution of Einstein's equations.

## 8. Verification history

- [Workflow #198](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49127331125) verified TAPER-016 and TAPER-017.
- [Workflow #66](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49129953698) verified TAPER-018.
- [Workflow #286](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49285270972) verified the moving-embedding and time-dependent declarations including TAPER-019–020.
- [Workflow #287](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49286793086) verified TAPER-021.
- [Workflow #288](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49288112577) passed the full pinned Lean build after the status-ledger update.
- [Workflow #493127](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49312766284) passed the forbidden-placeholder/user-axiom scan and full pinned `lake build` on source commit `0e916db059acd9dbd72e555c2521c9241fb395ce`. This includes TAPER-022 and TAPER-023.
- [Workflow #312](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49319941097) passed the forbidden-placeholder/user-axiom scan and full pinned `lake build` on source commit `f2d6faafee53fa1a10fcada59f4a4e1a5fbd4b51`, verifying TAPER-024.

## 9. Exact verification rule

A claim is called **Lean-verified** only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder/user-axiom scan passes, and the complete pinned project builds successfully. A failed or pending run never counts as verification. A successful PDF build is not itself a mathematical proof.