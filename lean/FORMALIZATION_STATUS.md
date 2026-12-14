# Lean formalization status

## Acceptance standard

A PDF result is marked **FORMALIZED** only when:

1. Its exact mathematical statements, definitions, and hypotheses are represented in Lean.
2. The complete proof is checked, including differentiability, domain restrictions, endpoint behavior, and every limit argument used by the document.
3. Physical interpretation is kept separate from mathematical theorems. A claimed spacetime solution additionally requires verification of the metric, curvature, Einstein tensor, stress-energy tensor, conservation laws, and relevant energy conditions.
4. The Lean modules contain no `sorry`, `admit`, or user-defined axioms.
5. The full pinned project passes `lake build` and the CI placeholder scan.

A successful build proves only declarations imported by the project. It does not certify a PDF merely because related lemmas compile.

## Status vocabulary

- **NOT FORMALIZED** — no complete Lean derivation.
- **PARTIAL** — some relevant statements are formalized, but at least one established claim remains outside Lean.
- **CONDITIONAL** — the complete implication is proved under explicit theorem hypotheses; this does not prove those hypotheses.
- **NUMERICAL** — supported by reproducible computation, not a general proof.
- **OPEN** — an unresolved target, conjecture, or physical interpretation.
- **FORMALIZED** — every established mathematical claim in the document meets the acceptance standard.
- **SUPERSEDED** — retained as a historical record, but no longer part of the active model.
- **WORKING / UNVERIFIED** — a proof declaration is present on a development branch, but no successful complete pinned Lean build has verified that source commit.

## Document inventory

| Document ID | Source PDF | TeX/source | Lean modules | Overall status |
|---|---|---|---|---|
| DOC-0001 | [0001-proposed-spacelike-curve.pdf](../docs/0001-proposed-spacelike-curve.pdf) | [0001-proposed-spacelike-curve.tex](../docs/0001-proposed-spacelike-curve.tex) | `CosmologicalModel/Curve.lean` | FORMALIZED |
| DOC-0002 | [0002-divergence-of-proper-length-tail.pdf](../docs/0002-divergence-of-proper-length-tail.pdf) | [0002-divergence-of-proper-length-tail.tex](../docs/0002-divergence-of-proper-length-tail.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0003 | [0003-finite-proper-length-at-a-one.pdf](../docs/0003-finite-proper-length-at-a-one.pdf) | [0003-finite-proper-length-at-a-one.tex](../docs/0003-finite-proper-length-at-a-one.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0007 | [0007-curve-generated-hyperbolic-taper.pdf](../docs/0007-curve-generated-hyperbolic-taper.pdf) | [0007-curve-generated-hyperbolic-taper.tex](../docs/0007-curve-generated-hyperbolic-taper.tex) | `CosmologicalModel/CurveGeneratedHyperbolic.lean` | PARTIAL |

## DOC-0001 claim inventory

DOC-0001 is deliberately limited to the positive-branch curve and its local differential geometry. It does not claim a formal classification of the full improper-length integral, a three-dimensional spatial volume, or a solution of Einstein's equations.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| CURVE-001 | The manuscript's positive interior domain implies positive x and dimensionless variable u greater than one; at the boundary, u equals one. | `interior_domain_conditions`, `u_at_boundary` | FORMALIZED |
| CURVE-002 | The radicand is positive whenever the dimensionless variable u is greater than one. | `radicand_pos` | FORMALIZED |
| CURVE-003 | The radicand vanishes when the dimensionless variable u equals one. | `radicand_at_boundary` | FORMALIZED |
| CURVE-004 | Away from zero, the radicand derivative is one plus the reciprocal of u squared. | `radicand_hasDerivAt` | FORMALIZED |
| CURVE-005 | The original curve has the chain-rule derivative on the interior domain. | `curve_hasDerivAt` | FORMALIZED |
| CURVE-006 | The defining square-root expression equals the square root of u squared minus one, divided by the square root of u. | `curve_eq_sqrt_ratio` | FORMALIZED |
| CURVE-007 | On the positive branch, the derivative equals the square root of a times u squared plus one, divided by u times the square root of u squared minus one. | `curveDerivative_simplified` | FORMALIZED |
| CURVE-008 | The squared derivative equals a times the square of u squared plus one, divided by u squared times u squared minus one. | `curveDerivative_sq` | FORMALIZED |
| CURVE-009 | The exact identity for squared slope minus one holds. | `slopeSq_sub_one` | FORMALIZED |
| CURVE-010 | The curve is spacelike when a is at least one and u is greater than one. | `slopeSq_gt_one`, `curve_spacelike` | FORMALIZED |

## Separate analytic length development

The length module is part of the imported Lean project, but its results are not needed to certify DOC-0001. It is the next stage of the research.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| LENGTH-001 | The induced proper-length density is defined from the curve derivative. | `properLengthDensity` | FORMALIZED |
| LENGTH-002 | For a greater than one and u greater than one, the squared-slope excess is strictly greater than a minus one. | `slopeSq_sub_one_gt_a_sub_one` | FORMALIZED |
| LENGTH-003 | For a greater than one, the proper-length density is everywhere greater than the square root of a minus one on the interior domain. | `properLengthDensity_gt_const` | FORMALIZED |
| LENGTH-004 | For every a greater than one and every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. This proves divergence of the full nonnegative curve length. | `properLength_integral_tendsto_atTop` | FORMALIZED |
| LENGTH-005 | At a equals one, the proper-length density is integrable over the entire open positive branch (1, infinity), so the total one-dimensional proper length is finite. | `properLengthDensity_one_integrableOn` | FORMALIZED |
| LENGTH-006 | The endpoint and tail comparison estimates establish integrable majorants near x = 1 and as x tends to infinity. | `properLengthDensity_one_le_endpoint_majorant`, `properLengthDensity_one_le_tail_majorant` | FORMALIZED |

The pointwise lower bound in LENGTH-003 is not, by itself, the theorem that the improper integral diverges. LENGTH-004 supplies the measure/integration argument for a greater than one: every interior tail has truncated integrals tending to positive infinity. For a = 1, LENGTH-005 proves integrability on the full open branch (1, infinity). Its proof uses the endpoint majorant in LENGTH-006 near x = 1 and the inverse-square majorant for x at least 2. Thus the one-dimensional finite/infinite proper-length classification is now fully formalized. This remains a one-dimensional curve result, not a three-dimensional spatial-volume or Einstein-equation result.


## DOC-0002 claim inventory

DOC-0002 is limited to the divergence of the proper-length contribution on every unbounded interior tail when the parameter is greater than one. Its graph is illustrative and is not used as proof. It makes no claim about the finite-length case a = 1 or about three-dimensional spatial volume.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| TAIL-001 | The induced proper-length density is defined from the derivative of the curve. | `properLengthDensity`, `curveDerivative_sq` | FORMALIZED |
| TAIL-002 | For a greater than one, the density is strictly greater than the positive constant sqrt(a minus one) throughout the interior domain. | `slopeSq_sub_one_gt_a_sub_one`, `properLengthDensity_gt_const` | FORMALIZED |
| TAIL-003 | The density is continuous on every closed interval contained in the interior domain. | `properLengthDensity_continuousOn` | FORMALIZED |
| TAIL-004 | On each such compact interval, the proper-length integral is bounded below by the constant-density integral. | `properLength_integral_lower_bound` | FORMALIZED |
| TAIL-005 | From every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. | `properLength_integral_tendsto_atTop` | FORMALIZED |



## DOC-0003 claim inventory

DOC-0003 establishes the finite proper length of the critical curve at a = 1. Its statement is an integrability result for the induced one-dimensional density over the full open branch (1, infinity). The graph illustrates the endpoint and tail majorants; the proof uses the corresponding Lean inequalities and integrability theorem.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| FINITE-001 | At a = 1, the squared density is the rational expression with numerator three times x to the fourth power plus one and denominator x to the fourth power times x to the fourth power minus one, on the positive branch. | `properLengthDensity_one_sq` | FORMALIZED |
| FINITE-002 | Near x = 1, the density is bounded above by the inverse square root of x - 1. | `properLengthDensity_one_le_endpoint_majorant` | FORMALIZED |
| FINITE-003 | For x at least two, the density is bounded above by three divided by x squared. | `properLengthDensity_one_le_tail_majorant` | FORMALIZED |
| FINITE-004 | The density is integrable over the entire open branch (1, infinity). | `properLengthDensity_one_integrableOn` | FORMALIZED |



## DOC-0007 active claim inventory — curve-generated Gaussian hyperbolic taper

DOC-0007 is the active geometric construction. It embeds the original curve as the central meridian of a hypersurface in flat Minkowski space of dimension n+2. The transverse Milne-hyperbolic directions are contracted by a Gaussian taper:

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2}.
```

The positive-branch finite-to-infinite volume classification is Lean-verified for every finite real dimension n ≥ 1: TAPER-016 proves finite strict positivity at a = 1, and TAPER-018 proves +∞ for every a > 1. TAPER-019 formalizes a separate Z-reflected copy, preserving its density but not smoothly joining it to the positive sheet; TAPER-021 proves the precise lower-boundary obstruction to that particular reflection. The original curve is even in its generating coordinate x, so its negative-x branch is a different object: TAPER-022 formalizes it as the past-cone time-reversal copy (T,X,Z) ↦ (−T,X,Z), with the same nonnegative height. The positive- and negative-x components have open parameter domains, disjoint images, equal induced radial metrics and densities, and doubled finite-positive critical volume / infinite supercritical volume. TAPER-023 proves the one-sided finite-to-infinite jump for their sum under a strictly increasing parameter history a(t) with a(t₀) = 1, on the same fixed chart u > 1, r > 0. DOC-0007 remains PARTIAL: the full higher-dimensional smooth-centre/embedding argument, curvature, and global spacetime foliation remain open.

| Claim ID | Claim | Lean declaration / evidence | Status |
|---|---|---|---|
| TAPER-001 | The embedded height recovers the original profile at hyperbolic radius zero. | `surfaceHeight_center` | FORMALIZED |
| TAPER-002 | The radial Gram determinant has the exact Gaussian-taper factorization. | `radialGramDeterminant_factorization` | FORMALIZED |
| TAPER-003 | The displayed formulas for the profile, profile gap, Gaussian taper, and both partial derivatives of the immersion height are the actual derivatives. | `curveProfile_hasDerivAt`, `profileGap_hasDerivAt`, `taperWeight_hasDerivAt_u`, `taperWeight_hasDerivAt_r`, `surfaceHeight_hasDerivAt_u`, `surfaceHeight_hasDerivAt_r` | FORMALIZED |
| TAPER-004 | The induced two-coordinate radial metric block is positive definite for every a ≥ 1 and every interior point. | `radialGramDeterminantFactored_pos`, `radialGramDeterminant_pos`, `radialBlockQuadraticForm_pos` | FORMALIZED |
| TAPER-005 | At a = 1, the radial part of the induced-volume integral is finite and strictly positive on the currently formalized positive meridian/transverse quadrant for every n ≥ 1. | `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_pos`; full pinned main workflow #198 | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-006 | For every a > 1, the radial part of the induced-volume integral is infinite on the currently formalized positive meridian/transverse quadrant for every n ≥ 1. | `supercriticalVolumeDensity_ge_const`, `supercriticalTotalVolumeENN_eq_top`; full pinned workflow #66 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83` | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-007 | The 2+1-dimensional future- and past-cone signed-rapidity charts are smooth on their interior domains, injective, mutually disjoint, and have the same strictly spacelike radial metric. The full higher-dimensional angular-centre extension and any connected global completion remain open. | `surfaceHeight_contDiff_rapidity`, `positiveRapidImmersion_injective`, `negativeXRapidImmersion_contDiffAt`, `negativeXRapidImmersion_injective`, `positiveAndNegativeXRapidImmersions_disjoint`, `negativeXRapidMetricUU`, `negativeXRapidMetricEtaEta`, `negativeXRapidMetricUEta`; full pinned PR workflow #493127 | PARTIAL: 2+1-dimensional components formalized; n ≥ 2 centre extension OPEN |
| TAPER-008 | Curvature invariants, geodesic completeness, and any global spacetime foliation have been fully classified. | Not yet developed | OPEN |
| TAPER-009 | The profile gap is positive, has an exact rationalized expression and inverse-cubic bound, and the profile slope excess is positive; the profile derivative agrees with the original curve derivative. | `profileGap_pos`, `profileGap_rationalized`, `profileGap_le_inverse_asymptoticProduct`, `slopeExcess_pos`, `profileDerivative_eq_curveDerivative` | FORMALIZED |
| TAPER-010 | At the critical parameter, the profile slope excess and its square root are integrable over the full open branch, each dominated by the original proper-length density. | `slopeExcess_one_le_properLengthDensity`, `sqrt_slopeExcess_one_le_properLengthDensity`, `slopeExcess_one_integrableOn`, `sqrt_slopeExcess_one_integrableOn` | FORMALIZED |
| TAPER-011 | The separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n ≥ 1. | `criticalVolumeMajorant_integrableOn`; full pinned PR workflow #165 on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f` | FORMALIZED on main |
| TAPER-012 | The exact transformed critical induced-volume density is pointwise bounded by that majorant for u > 1, w ≥ 0, and n ≥ 1. | `criticalTransformedVolumeDensity_le_majorant` | FORMALIZED on main (#181; originally #165) |
| TAPER-013 | The exact transformed critical induced-volume density is integrable over the full parameter quadrant for every n ≥ 1. | `criticalTransformedVolumeDensity_integrableOn`; full pinned main workflow #181 (original PR workflow #171, source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`) | FORMALIZED on main |
| TAPER-014 | The original critical density at r = w/u equals u times the transformed density, recording the exact pointwise density/Jacobian relation. | `criticalOriginalVolumeDensity_transformed`; full pinned main workflow #183 | FORMALIZED on main |
| TAPER-015 | For each fixed u > 1, the original and transformed radial slice integrals agree under w = u r. | `criticalOriginalRadialSliceIntegral_eq`; full pinned main workflow #191 | FORMALIZED on main |
| TAPER-016 | The original-coordinate critical density is integrable on the full positive quadrant; its full product-measure integral equals the transformed critical integral and is strictly positive. | `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_eq_transformed`, `criticalOriginalTotalVolume_pos`; full pinned main workflow #198 | FORMALIZED on main |
| TAPER-017 | For a > 1, the factorized radial Gram determinant obeys the uniform lower bound u²(a−1) on the interior domain. | `radialGramDeterminantFactored_ge_supercritical`; full pinned main workflow #198 | FORMALIZED on main |
| TAPER-018 | For every a > 1 and n ≥ 1, the extended-real integral of the supercritical radial volume density over the full positive meridian/transverse quadrant is +∞. | `supercriticalVolumeDensity_ge_const`, `supercriticalTotalVolumeENN_eq_top`; full pinned workflow #66 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83` | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-019 | Reflection of the final ambient coordinate Z ↦ −Z preserves the radial determinant and local volume density. The reflected critical and supercritical branch integrals equal the positive-branch integrals, so the branch-labelled sum is exactly twice the one-branch value (finite-positive at a = 1, infinite for a > 1). | `reflectedRadialGramDeterminant_eq`, `reflectedVolumeDensity_eq_supercritical`, `reflectedCriticalTotalVolume_eq`, `twoBranchCriticalTotalVolume_eq_two`, `reflectedSupercriticalTotalVolumeENN_eq`, `twoBranchSupercriticalTotalVolumeENN_eq_top`; full pinned workflow #286 | FORMALIZED as two reflected copies; not a smooth-gluing theorem |
| TAPER-020 | If a : ℝ → ℝ is strictly increasing and a(t₀) = 1, then the critical three-dimensional density agrees with the critical density, the two-branch critical radial volume is strictly positive and finite, and every later slice t > t₀ has +∞ two-branch radial volume on the same fixed chart u > 1, r > 0. | `timeDependentCriticalToSupercriticalVolumeJump`, `timeDependentTwoBranchSpatialVolumeENN_after_critical_epoch`; full pinned workflow #286 | CONDITIONAL on the stated parameter-history hypotheses; Lean-verified |
| TAPER-021 | At u₀ = 1/√a, the positive height is exactly 1 − exp(−r²/a); for r > 0 it is strictly positive, while the reflected height is strictly negative. Thus the two Z-reflected sheets do not meet along the full lower meridian boundary. | `surfaceHeight_at_natural_meridian_endpoint`, `reflectedBranches_boundary_heights_ne`; full pinned workflow #287 | FORMALIZED boundary obstruction; smooth gluing remains OPEN |

| TAPER-022 | The original curve is even in x; its negative-x branch is the past-cone copy with T < 0 and the same Z-height. The negative-x parameter chart is open; the past-cone immersion is smooth at every interior point, injective, disjoint from the future-cone image, and has exactly the same radial metric/density. Its critical volume equals the positive branch's finite-positive volume, and its supercritical extended-real volume equals the positive branch's +∞ volume; the two x-sign branches therefore contribute exactly twice the positive-branch volume. | `originalCurve_even`, `negativeXParameterDomain_isOpen`, `surfaceHeight_contDiffAt_of_domain`, `negativeXRapidImmersion_contDiffAt`, `negativeXRapidImmersion_center`, `negativeXRapidImmersion_injective`, `positiveAndNegativeXRapidImmersions_disjoint`, `negativeXRapidMetricUU`, `negativeXRapidMetricEtaEta`, `negativeXRapidMetricUEta`, `negativeXRapidRadialGramDeterminant_eq`, `negativeXSupercriticalVolumeDensity_eq`, `negativeXCriticalTotalVolume_eq`, `negativeXCriticalTotalVolume_pos`, `negativeXSupercriticalTotalVolumeENN_eq`, `negativeXSupercriticalTotalVolumeENN_eq_top`, `bothXBranchesCriticalTotalVolume_eq`, `bothXBranchesSupercriticalTotalVolumeENN_eq`; full pinned PR workflow #493118 | FORMALIZED as a disjoint past-cone component; higher-dimensional centre regularity remains PARTIAL |
| TAPER-023 | If a : ℝ → ℝ is strictly increasing and a(t₀) = 1, then every later t > t₀ has infinite combined positive-x / negative-x volume on the same fixed chart u > 1, r > 0. The negative-x branch density agrees pointwise with the positive-x density, so the two-branch common-chart measure is exactly twice the positive-branch measure. | `negativeXSupercriticalCommonDomainTotalVolumeENN_eq`, `bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq`, `bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq_top`, `timeDependentBothXBranchesSpatialVolumeENN_after_critical_epoch`; full pinned PR workflow #493127 | CONDITIONAL on strict monotonicity and a(t₀)=1; Lean-verified |
| TAPER-024 | The negative-x past-cone immersion has a finite limiting boundary point at $`u0 = a^(-1/2)`$, with coordinates $`(-u0 cosh(eta), u0 sinh(eta), 1 - exp(-eta^2/a))`$. Its interior image remains separated from the positive-x image: ambient time satisfies $`T > u0`$ on the future branch and $`T < -u0`$ on the past branch. Thus adding the negative-x component doubles the measure but does not glue the two finite ends or produce a connected edge-free hypersurface. | `surfaceHeight_continuousAt_natural_meridian_endpoint`, `negativeXRapidImmersion_boundary_value`, `negativeXRapidImmersion_tendsto_boundary`, `positiveXRapidTime_gt_endpoint`, `negativeXRapidTime_lt_endpoint`; full pinned PR workflow #312 | FORMALIZED boundary-limit and separation result; connected edge-free completion remains OPEN |

## Acceptance standard

A PDF result is marked **FORMALIZED** only when:

1. Its exact mathematical statements, definitions, and hypotheses are represented in Lean.
2. The complete proof is checked, including differentiability, domain restrictions, endpoint behavior, and every limit argument used by the document.
3. Physical interpretation is kept separate from mathematical theorems. A claimed spacetime solution additionally requires verification of the metric, curvature, Einstein tensor, stress-energy tensor, conservation laws, and relevant energy conditions.
4. The Lean modules contain no `sorry`, `admit`, or user-defined axioms.
5. The full pinned project passes `lake build` and the CI placeholder scan.

A successful build proves only declarations imported by the project. It does not certify a PDF merely because related lemmas compile.

## Status vocabulary

- **NOT FORMALIZED** — no complete Lean derivation.
- **PARTIAL** — some relevant statements are formalized, but at least one established claim remains outside Lean.
- **CONDITIONAL** — the complete implication is proved under explicit theorem hypotheses; this does not prove those hypotheses.
- **NUMERICAL** — supported by reproducible computation, not a general proof.
- **OPEN** — an unresolved target, conjecture, or physical interpretation.
- **FORMALIZED** — every established mathematical claim in the document meets the acceptance standard.
- **SUPERSEDED** — retained as a historical record, but no longer part of the active model.
- **WORKING / UNVERIFIED** — a proof declaration is present on a development branch, but no successful complete pinned Lean build has verified that source commit.

## Document inventory

| Document ID | Source PDF | TeX/source | Lean modules | Overall status |
|---|---|---|---|---|
| DOC-0001 | [0001-proposed-spacelike-curve.pdf](../docs/0001-proposed-spacelike-curve.pdf) | [0001-proposed-spacelike-curve.tex](../docs/0001-proposed-spacelike-curve.tex) | `CosmologicalModel/Curve.lean` | FORMALIZED |
| DOC-0002 | [0002-divergence-of-proper-length-tail.pdf](../docs/0002-divergence-of-proper-length-tail.pdf) | [0002-divergence-of-proper-length-tail.tex](../docs/0002-divergence-of-proper-length-tail.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0003 | [0003-finite-proper-length-at-a-one.pdf](../docs/0003-finite-proper-length-at-a-one.pdf) | [0003-finite-proper-length-at-a-one.tex](../docs/0003-finite-proper-length-at-a-one.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0007 | [0007-curve-generated-hyperbolic-taper.pdf](../docs/0007-curve-generated-hyperbolic-taper.pdf) | [0007-curve-generated-hyperbolic-taper.tex](../docs/0007-curve-generated-hyperbolic-taper.tex) | `CosmologicalModel/CurveGeneratedHyperbolic.lean` | PARTIAL |

## DOC-0001 claim inventory

DOC-0001 is deliberately limited to the positive-branch curve and its local differential geometry. It does not claim a formal classification of the full improper-length integral, a three-dimensional spatial volume, or a solution of Einstein's equations.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| CURVE-001 | The manuscript's positive interior domain implies positive x and dimensionless variable u greater than one; at the boundary, u equals one. | `interior_domain_conditions`, `u_at_boundary` | FORMALIZED |
| CURVE-002 | The radicand is positive whenever the dimensionless variable u is greater than one. | `radicand_pos` | FORMALIZED |
| CURVE-003 | The radicand vanishes when the dimensionless variable u equals one. | `radicand_at_boundary` | FORMALIZED |
| CURVE-004 | Away from zero, the radicand derivative is one plus the reciprocal of u squared. | `radicand_hasDerivAt` | FORMALIZED |
| CURVE-005 | The original curve has the chain-rule derivative on the interior domain. | `curve_hasDerivAt` | FORMALIZED |
| CURVE-006 | The defining square-root expression equals the square root of u squared minus one, divided by the square root of u. | `curve_eq_sqrt_ratio` | FORMALIZED |
| CURVE-007 | On the positive branch, the derivative equals the square root of a times u squared plus one, divided by u times the square root of u squared minus one. | `curveDerivative_simplified` | FORMALIZED |
| CURVE-008 | The squared derivative equals a times the square of u squared plus one, divided by u squared times u squared minus one. | `curveDerivative_sq` | FORMALIZED |
| CURVE-009 | The exact identity for squared slope minus one holds. | `slopeSq_sub_one` | FORMALIZED |
| CURVE-010 | The curve is spacelike when a is at least one and u is greater than one. | `slopeSq_gt_one`, `curve_spacelike` | FORMALIZED |

## Separate analytic length development

The length module is part of the imported Lean project, but its results are not needed to certify DOC-0001. It is the next stage of the research.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| LENGTH-001 | The induced proper-length density is defined from the curve derivative. | `properLengthDensity` | FORMALIZED |
| LENGTH-002 | For a greater than one and u greater than one, the squared-slope excess is strictly greater than a minus one. | `slopeSq_sub_one_gt_a_sub_one` | FORMALIZED |
| LENGTH-003 | For a greater than one, the proper-length density is everywhere greater than the square root of a minus one on the interior domain. | `properLengthDensity_gt_const` | FORMALIZED |
| LENGTH-004 | For every a greater than one and every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. This proves divergence of the full nonnegative curve length. | `properLength_integral_tendsto_atTop` | FORMALIZED |
| LENGTH-005 | At a equals one, the proper-length density is integrable over the entire open positive branch (1, infinity), so the total one-dimensional proper length is finite. | `properLengthDensity_one_integrableOn` | FORMALIZED |
| LENGTH-006 | The endpoint and tail comparison estimates establish integrable majorants near x = 1 and as x tends to infinity. | `properLengthDensity_one_le_endpoint_majorant`, `properLengthDensity_one_le_tail_majorant` | FORMALIZED |

The pointwise lower bound in LENGTH-003 is not, by itself, the theorem that the improper integral diverges. LENGTH-004 supplies the measure/integration argument for a greater than one: every interior tail has truncated integrals tending to positive infinity. For a = 1, LENGTH-005 proves integrability on the full open branch (1, infinity). Its proof uses the endpoint majorant in LENGTH-006 near x = 1 and the inverse-square majorant for x at least 2. Thus the one-dimensional finite/infinite proper-length classification is now fully formalized. This remains a one-dimensional curve result, not a three-dimensional spatial-volume or Einstein-equation result.


## DOC-0002 claim inventory

DOC-0002 is limited to the divergence of the proper-length contribution on every unbounded interior tail when the parameter is greater than one. Its graph is illustrative and is not used as proof. It makes no claim about the finite-length case a = 1 or about three-dimensional spatial volume.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| TAIL-001 | The induced proper-length density is defined from the derivative of the curve. | `properLengthDensity`, `curveDerivative_sq` | FORMALIZED |
| TAIL-002 | For a greater than one, the density is strictly greater than the positive constant sqrt(a minus one) throughout the interior domain. | `slopeSq_sub_one_gt_a_sub_one`, `properLengthDensity_gt_const` | FORMALIZED |
| TAIL-003 | The density is continuous on every closed interval contained in the interior domain. | `properLengthDensity_continuousOn` | FORMALIZED |
| TAIL-004 | On each such compact interval, the proper-length integral is bounded below by the constant-density integral. | `properLength_integral_lower_bound` | FORMALIZED |
| TAIL-005 | From every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. | `properLength_integral_tendsto_atTop` | FORMALIZED |



## DOC-0003 claim inventory

DOC-0003 establishes the finite proper length of the critical curve at a = 1. Its statement is an integrability result for the induced one-dimensional density over the full open branch (1, infinity). The graph illustrates the endpoint and tail majorants; the proof uses the corresponding Lean inequalities and integrability theorem.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| FINITE-001 | At a = 1, the squared density is the rational expression with numerator three times x to the fourth power plus one and denominator x to the fourth power times x to the fourth power minus one, on the positive branch. | `properLengthDensity_one_sq` | FORMALIZED |
| FINITE-002 | Near x = 1, the density is bounded above by the inverse square root of x - 1. | `properLengthDensity_one_le_endpoint_majorant` | FORMALIZED |
| FINITE-003 | For x at least two, the density is bounded above by three divided by x squared. | `properLengthDensity_one_le_tail_majorant` | FORMALIZED |
| FINITE-004 | The density is integrable over the entire open branch (1, infinity). | `properLengthDensity_one_integrableOn` | FORMALIZED |



## DOC-0007 active claim inventory — curve-generated Gaussian hyperbolic taper

DOC-0007 is the active geometric construction. It embeds the original curve as the central meridian of a hypersurface in flat Minkowski space of dimension n+2. The transverse Milne-hyperbolic directions are contracted by a Gaussian taper:

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2}.
```

The positive-branch finite-to-infinite volume classification is Lean-verified for every finite real dimension n ≥ 1: TAPER-016 proves finite strict positivity at a = 1, and TAPER-018 proves +∞ for every a > 1. TAPER-019 formalizes a separate Z-reflected copy, preserving its density but not smoothly joining it to the positive sheet; TAPER-021 proves the precise lower-boundary obstruction to that particular reflection. The original curve is even in its generating coordinate x, so its negative-x branch is a different object: TAPER-022 formalizes it as the past-cone time-reversal copy (T,X,Z) ↦ (−T,X,Z), with the same nonnegative height. The positive- and negative-x components have open parameter domains, disjoint images, equal induced radial metrics and densities, and doubled finite-positive critical volume / infinite supercritical volume. TAPER-023 proves the one-sided finite-to-infinite jump for their sum under a strictly increasing parameter history a(t) with a(t₀) = 1, on the same fixed chart u > 1, r > 0. DOC-0007 remains PARTIAL: the full higher-dimensional smooth-centre/embedding argument, curvature, and global spacetime foliation remain open.

| Claim ID | Claim | Lean declaration / evidence | Status |
|---|---|---|---|
| TAPER-001 | The embedded height recovers the original profile at hyperbolic radius zero. | `surfaceHeight_center` | FORMALIZED |
| TAPER-002 | The radial Gram determinant has the exact Gaussian-taper factorization. | `radialGramDeterminant_factorization` | FORMALIZED |
| TAPER-003 | The displayed formulas for the profile, profile gap, Gaussian taper, and both partial derivatives of the immersion height are the actual derivatives. | `curveProfile_hasDerivAt`, `profileGap_hasDerivAt`, `taperWeight_hasDerivAt_u`, `taperWeight_hasDerivAt_r`, `surfaceHeight_hasDerivAt_u`, `surfaceHeight_hasDerivAt_r` | FORMALIZED |
| TAPER-004 | The induced two-coordinate radial metric block is positive definite for every a ≥ 1 and every interior point. | `radialGramDeterminantFactored_pos`, `radialGramDeterminant_pos`, `radialBlockQuadraticForm_pos` | FORMALIZED |
| TAPER-005 | At a = 1, the radial part of the induced-volume integral is finite and strictly positive on the currently formalized positive meridian/transverse quadrant for every n ≥ 1. | `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_pos`; full pinned main workflow #198 | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-006 | For every a > 1, the radial part of the induced-volume integral is infinite on the currently formalized positive meridian/transverse quadrant for every n ≥ 1. | `supercriticalVolumeDensity_ge_const`, `supercriticalTotalVolumeENN_eq_top`; full pinned workflow #66 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83` | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-007 | The 2+1-dimensional future- and past-cone signed-rapidity charts are smooth on their interior domains, injective, mutually disjoint, and have the same strictly spacelike radial metric. The full higher-dimensional angular-centre extension and any connected global completion remain open. | `surfaceHeight_contDiff_rapidity`, `positiveRapidImmersion_injective`, `negativeXRapidImmersion_contDiffAt`, `negativeXRapidImmersion_injective`, `positiveAndNegativeXRapidImmersions_disjoint`, `negativeXRapidMetricUU`, `negativeXRapidMetricEtaEta`, `negativeXRapidMetricUEta`; full pinned PR workflow #493127 | PARTIAL: 2+1-dimensional components formalized; n ≥ 2 centre extension OPEN |
| TAPER-008 | Curvature invariants, geodesic completeness, and any global spacetime foliation have been fully classified. | Not yet developed | OPEN |
| TAPER-009 | The profile gap is positive, has an exact rationalized expression and inverse-cubic bound, and the profile slope excess is positive; the profile derivative agrees with the original curve derivative. | `profileGap_pos`, `profileGap_rationalized`, `profileGap_le_inverse_asymptoticProduct`, `slopeExcess_pos`, `profileDerivative_eq_curveDerivative` | FORMALIZED |
| TAPER-010 | At the critical parameter, the profile slope excess and its square root are integrable over the full open branch, each dominated by the original proper-length density. | `slopeExcess_one_le_properLengthDensity`, `sqrt_slopeExcess_one_le_properLengthDensity`, `slopeExcess_one_integrableOn`, `sqrt_slopeExcess_one_integrableOn` | FORMALIZED |
| TAPER-011 | The separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n ≥ 1. | `criticalVolumeMajorant_integrableOn`; full pinned PR workflow #165 on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f` | FORMALIZED on main |
| TAPER-012 | The exact transformed critical induced-volume density is pointwise bounded by that majorant for u > 1, w ≥ 0, and n ≥ 1. | `criticalTransformedVolumeDensity_le_majorant` | FORMALIZED on main (#181; originally #165) |
| TAPER-013 | The exact transformed critical induced-volume density is integrable over the full parameter quadrant for every n ≥ 1. | `criticalTransformedVolumeDensity_integrableOn`; full pinned main workflow #181 (original PR workflow #171, source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`) | FORMALIZED on main |
| TAPER-014 | The original critical density at r = w/u equals u times the transformed density, recording the exact pointwise density/Jacobian relation. | `criticalOriginalVolumeDensity_transformed`; full pinned main workflow #183 | FORMALIZED on main |
| TAPER-015 | For each fixed u > 1, the original and transformed radial slice integrals agree under w = u r. | `criticalOriginalRadialSliceIntegral_eq`; full pinned main workflow #191 | FORMALIZED on main |
| TAPER-016 | The original-coordinate critical density is integrable on the full positive quadrant; its full product-measure integral equals the transformed critical integral and is strictly positive. | `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_eq_transformed`, `criticalOriginalTotalVolume_pos`; full pinned main workflow #198 | FORMALIZED on main |
| TAPER-017 | For a > 1, the factorized radial Gram determinant obeys the uniform lower bound u²(a−1) on the interior domain. | `radialGramDeterminantFactored_ge_supercritical`; full pinned main workflow #198 | FORMALIZED on main |
| TAPER-018 | For every a > 1 and n ≥ 1, the extended-real integral of the supercritical radial volume density over the full positive meridian/transverse quadrant is +∞. | `supercriticalVolumeDensity_ge_const`, `supercriticalTotalVolumeENN_eq_top`; full pinned workflow #66 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83` | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-019 | Reflection of the final ambient coordinate Z ↦ −Z preserves the radial determinant and local volume density. The reflected critical and supercritical branch integrals equal the positive-branch integrals, so the branch-labelled sum is exactly twice the one-branch value (finite-positive at a = 1, infinite for a > 1). | `reflectedRadialGramDeterminant_eq`, `reflectedVolumeDensity_eq_supercritical`, `reflectedCriticalTotalVolume_eq`, `twoBranchCriticalTotalVolume_eq_two`, `reflectedSupercriticalTotalVolumeENN_eq`, `twoBranchSupercriticalTotalVolumeENN_eq_top`; full pinned workflow #286 | FORMALIZED as two reflected copies; not a smooth-gluing theorem |
| TAPER-020 | If a : ℝ → ℝ is strictly increasing and a(t₀) = 1, then the critical three-dimensional density agrees with the critical density, the two-branch critical radial volume is strictly positive and finite, and every later slice t > t₀ has +∞ two-branch radial volume on the same fixed chart u > 1, r > 0. | `timeDependentCriticalToSupercriticalVolumeJump`, `timeDependentTwoBranchSpatialVolumeENN_after_critical_epoch`; full pinned workflow #286 | CONDITIONAL on the stated parameter-history hypotheses; Lean-verified |
| TAPER-021 | At u₀ = 1/√a, the positive height is exactly 1 − exp(−r²/a); for r > 0 it is strictly positive, while the reflected height is strictly negative. Thus the two Z-reflected sheets do not meet along the full lower meridian boundary. | `surfaceHeight_at_natural_meridian_endpoint`, `reflectedBranches_boundary_heights_ne`; full pinned workflow #287 | FORMALIZED boundary obstruction; smooth gluing remains OPEN |

| TAPER-022 | The original curve is even in x; its negative-x branch is the past-cone copy with T < 0 and the same Z-height. The negative-x parameter chart is open; the past-cone immersion is smooth at every interior point, injective, disjoint from the future-cone image, and has exactly the same radial metric/density. Its critical volume equals the positive branch's finite-positive volume, and its supercritical extended-real volume equals the positive branch's +∞ volume; the two x-sign branches therefore contribute exactly twice the positive-branch volume. | `originalCurve_even`, `negativeXParameterDomain_isOpen`, `surfaceHeight_contDiffAt_of_domain`, `negativeXRapidImmersion_contDiffAt`, `negativeXRapidImmersion_center`, `negativeXRapidImmersion_injective`, `positiveAndNegativeXRapidImmersions_disjoint`, `negativeXRapidMetricUU`, `negativeXRapidMetricEtaEta`, `negativeXRapidMetricUEta`, `negativeXRapidRadialGramDeterminant_eq`, `negativeXSupercriticalVolumeDensity_eq`, `negativeXCriticalTotalVolume_eq`, `negativeXCriticalTotalVolume_pos`, `negativeXSupercriticalTotalVolumeENN_eq`, `negativeXSupercriticalTotalVolumeENN_eq_top`, `bothXBranchesCriticalTotalVolume_eq`, `bothXBranchesSupercriticalTotalVolumeENN_eq`; full pinned PR workflow #493118 | FORMALIZED as a disjoint past-cone component; higher-dimensional centre regularity remains PARTIAL |
| TAPER-023 | If a : ℝ → ℝ is strictly increasing and a(t₀) = 1, then every later t > t₀ has infinite combined positive-x / negative-x volume on the same fixed chart u > 1, r > 0. The negative-x branch density agrees pointwise with the positive-x density, so the two-branch common-chart measure is exactly twice the positive-branch measure. | `negativeXSupercriticalCommonDomainTotalVolumeENN_eq`, `bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq`, `bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq_top`, `timeDependentBothXBranchesSpatialVolumeENN_after_critical_epoch`; full pinned PR workflow #493127 | CONDITIONAL on strict monotonicity and a(t₀)=1; Lean-verified |
u_0=a^{-1/2}`$, with coordinates # Lean formalization status

## Acceptance standard

A PDF result is marked **FORMALIZED** only when:

1. Its exact mathematical statements, definitions, and hypotheses are represented in Lean.
2. The complete proof is checked, including differentiability, domain restrictions, endpoint behavior, and every limit argument used by the document.
3. Physical interpretation is kept separate from mathematical theorems. A claimed spacetime solution additionally requires verification of the metric, curvature, Einstein tensor, stress-energy tensor, conservation laws, and relevant energy conditions.
4. The Lean modules contain no `sorry`, `admit`, or user-defined axioms.
5. The full pinned project passes `lake build` and the CI placeholder scan.

A successful build proves only declarations imported by the project. It does not certify a PDF merely because related lemmas compile.

## Status vocabulary

- **NOT FORMALIZED** — no complete Lean derivation.
- **PARTIAL** — some relevant statements are formalized, but at least one established claim remains outside Lean.
- **CONDITIONAL** — the complete implication is proved under explicit theorem hypotheses; this does not prove those hypotheses.
- **NUMERICAL** — supported by reproducible computation, not a general proof.
- **OPEN** — an unresolved target, conjecture, or physical interpretation.
- **FORMALIZED** — every established mathematical claim in the document meets the acceptance standard.
- **SUPERSEDED** — retained as a historical record, but no longer part of the active model.
- **WORKING / UNVERIFIED** — a proof declaration is present on a development branch, but no successful complete pinned Lean build has verified that source commit.

## Document inventory

| Document ID | Source PDF | TeX/source | Lean modules | Overall status |
|---|---|---|---|---|
| DOC-0001 | [0001-proposed-spacelike-curve.pdf](../docs/0001-proposed-spacelike-curve.pdf) | [0001-proposed-spacelike-curve.tex](../docs/0001-proposed-spacelike-curve.tex) | `CosmologicalModel/Curve.lean` | FORMALIZED |
| DOC-0002 | [0002-divergence-of-proper-length-tail.pdf](../docs/0002-divergence-of-proper-length-tail.pdf) | [0002-divergence-of-proper-length-tail.tex](../docs/0002-divergence-of-proper-length-tail.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0003 | [0003-finite-proper-length-at-a-one.pdf](../docs/0003-finite-proper-length-at-a-one.pdf) | [0003-finite-proper-length-at-a-one.tex](../docs/0003-finite-proper-length-at-a-one.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0007 | [0007-curve-generated-hyperbolic-taper.pdf](../docs/0007-curve-generated-hyperbolic-taper.pdf) | [0007-curve-generated-hyperbolic-taper.tex](../docs/0007-curve-generated-hyperbolic-taper.tex) | `CosmologicalModel/CurveGeneratedHyperbolic.lean` | PARTIAL |

## DOC-0001 claim inventory

DOC-0001 is deliberately limited to the positive-branch curve and its local differential geometry. It does not claim a formal classification of the full improper-length integral, a three-dimensional spatial volume, or a solution of Einstein's equations.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| CURVE-001 | The manuscript's positive interior domain implies positive x and dimensionless variable u greater than one; at the boundary, u equals one. | `interior_domain_conditions`, `u_at_boundary` | FORMALIZED |
| CURVE-002 | The radicand is positive whenever the dimensionless variable u is greater than one. | `radicand_pos` | FORMALIZED |
| CURVE-003 | The radicand vanishes when the dimensionless variable u equals one. | `radicand_at_boundary` | FORMALIZED |
| CURVE-004 | Away from zero, the radicand derivative is one plus the reciprocal of u squared. | `radicand_hasDerivAt` | FORMALIZED |
| CURVE-005 | The original curve has the chain-rule derivative on the interior domain. | `curve_hasDerivAt` | FORMALIZED |
| CURVE-006 | The defining square-root expression equals the square root of u squared minus one, divided by the square root of u. | `curve_eq_sqrt_ratio` | FORMALIZED |
| CURVE-007 | On the positive branch, the derivative equals the square root of a times u squared plus one, divided by u times the square root of u squared minus one. | `curveDerivative_simplified` | FORMALIZED |
| CURVE-008 | The squared derivative equals a times the square of u squared plus one, divided by u squared times u squared minus one. | `curveDerivative_sq` | FORMALIZED |
| CURVE-009 | The exact identity for squared slope minus one holds. | `slopeSq_sub_one` | FORMALIZED |
| CURVE-010 | The curve is spacelike when a is at least one and u is greater than one. | `slopeSq_gt_one`, `curve_spacelike` | FORMALIZED |

## Separate analytic length development

The length module is part of the imported Lean project, but its results are not needed to certify DOC-0001. It is the next stage of the research.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| LENGTH-001 | The induced proper-length density is defined from the curve derivative. | `properLengthDensity` | FORMALIZED |
| LENGTH-002 | For a greater than one and u greater than one, the squared-slope excess is strictly greater than a minus one. | `slopeSq_sub_one_gt_a_sub_one` | FORMALIZED |
| LENGTH-003 | For a greater than one, the proper-length density is everywhere greater than the square root of a minus one on the interior domain. | `properLengthDensity_gt_const` | FORMALIZED |
| LENGTH-004 | For every a greater than one and every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. This proves divergence of the full nonnegative curve length. | `properLength_integral_tendsto_atTop` | FORMALIZED |
| LENGTH-005 | At a equals one, the proper-length density is integrable over the entire open positive branch (1, infinity), so the total one-dimensional proper length is finite. | `properLengthDensity_one_integrableOn` | FORMALIZED |
| LENGTH-006 | The endpoint and tail comparison estimates establish integrable majorants near x = 1 and as x tends to infinity. | `properLengthDensity_one_le_endpoint_majorant`, `properLengthDensity_one_le_tail_majorant` | FORMALIZED |

The pointwise lower bound in LENGTH-003 is not, by itself, the theorem that the improper integral diverges. LENGTH-004 supplies the measure/integration argument for a greater than one: every interior tail has truncated integrals tending to positive infinity. For a = 1, LENGTH-005 proves integrability on the full open branch (1, infinity). Its proof uses the endpoint majorant in LENGTH-006 near x = 1 and the inverse-square majorant for x at least 2. Thus the one-dimensional finite/infinite proper-length classification is now fully formalized. This remains a one-dimensional curve result, not a three-dimensional spatial-volume or Einstein-equation result.


## DOC-0002 claim inventory

DOC-0002 is limited to the divergence of the proper-length contribution on every unbounded interior tail when the parameter is greater than one. Its graph is illustrative and is not used as proof. It makes no claim about the finite-length case a = 1 or about three-dimensional spatial volume.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| TAIL-001 | The induced proper-length density is defined from the derivative of the curve. | `properLengthDensity`, `curveDerivative_sq` | FORMALIZED |
| TAIL-002 | For a greater than one, the density is strictly greater than the positive constant sqrt(a minus one) throughout the interior domain. | `slopeSq_sub_one_gt_a_sub_one`, `properLengthDensity_gt_const` | FORMALIZED |
| TAIL-003 | The density is continuous on every closed interval contained in the interior domain. | `properLengthDensity_continuousOn` | FORMALIZED |
| TAIL-004 | On each such compact interval, the proper-length integral is bounded below by the constant-density integral. | `properLength_integral_lower_bound` | FORMALIZED |
| TAIL-005 | From every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. | `properLength_integral_tendsto_atTop` | FORMALIZED |



## DOC-0003 claim inventory

DOC-0003 establishes the finite proper length of the critical curve at a = 1. Its statement is an integrability result for the induced one-dimensional density over the full open branch (1, infinity). The graph illustrates the endpoint and tail majorants; the proof uses the corresponding Lean inequalities and integrability theorem.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| FINITE-001 | At a = 1, the squared density is the rational expression with numerator three times x to the fourth power plus one and denominator x to the fourth power times x to the fourth power minus one, on the positive branch. | `properLengthDensity_one_sq` | FORMALIZED |
| FINITE-002 | Near x = 1, the density is bounded above by the inverse square root of x - 1. | `properLengthDensity_one_le_endpoint_majorant` | FORMALIZED |
| FINITE-003 | For x at least two, the density is bounded above by three divided by x squared. | `properLengthDensity_one_le_tail_majorant` | FORMALIZED |
| FINITE-004 | The density is integrable over the entire open branch (1, infinity). | `properLengthDensity_one_integrableOn` | FORMALIZED |



## DOC-0007 active claim inventory — curve-generated Gaussian hyperbolic taper

DOC-0007 is the active geometric construction. It embeds the original curve as the central meridian of a hypersurface in flat Minkowski space of dimension n+2. The transverse Milne-hyperbolic directions are contracted by a Gaussian taper:

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2}.
```

The positive-branch finite-to-infinite volume classification is Lean-verified for every finite real dimension n ≥ 1: TAPER-016 proves finite strict positivity at a = 1, and TAPER-018 proves +∞ for every a > 1. TAPER-019 formalizes a separate Z-reflected copy, preserving its density but not smoothly joining it to the positive sheet; TAPER-021 proves the precise lower-boundary obstruction to that particular reflection. The original curve is even in its generating coordinate x, so its negative-x branch is a different object: TAPER-022 formalizes it as the past-cone time-reversal copy (T,X,Z) ↦ (−T,X,Z), with the same nonnegative height. The positive- and negative-x components have open parameter domains, disjoint images, equal induced radial metrics and densities, and doubled finite-positive critical volume / infinite supercritical volume. TAPER-023 proves the one-sided finite-to-infinite jump for their sum under a strictly increasing parameter history a(t) with a(t₀) = 1, on the same fixed chart u > 1, r > 0. DOC-0007 remains PARTIAL: the full higher-dimensional smooth-centre/embedding argument, curvature, and global spacetime foliation remain open.

| Claim ID | Claim | Lean declaration / evidence | Status |
|---|---|---|---|
| TAPER-001 | The embedded height recovers the original profile at hyperbolic radius zero. | `surfaceHeight_center` | FORMALIZED |
| TAPER-002 | The radial Gram determinant has the exact Gaussian-taper factorization. | `radialGramDeterminant_factorization` | FORMALIZED |
| TAPER-003 | The displayed formulas for the profile, profile gap, Gaussian taper, and both partial derivatives of the immersion height are the actual derivatives. | `curveProfile_hasDerivAt`, `profileGap_hasDerivAt`, `taperWeight_hasDerivAt_u`, `taperWeight_hasDerivAt_r`, `surfaceHeight_hasDerivAt_u`, `surfaceHeight_hasDerivAt_r` | FORMALIZED |
| TAPER-004 | The induced two-coordinate radial metric block is positive definite for every a ≥ 1 and every interior point. | `radialGramDeterminantFactored_pos`, `radialGramDeterminant_pos`, `radialBlockQuadraticForm_pos` | FORMALIZED |
| TAPER-005 | At a = 1, the radial part of the induced-volume integral is finite and strictly positive on the currently formalized positive meridian/transverse quadrant for every n ≥ 1. | `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_pos`; full pinned main workflow #198 | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-006 | For every a > 1, the radial part of the induced-volume integral is infinite on the currently formalized positive meridian/transverse quadrant for every n ≥ 1. | `supercriticalVolumeDensity_ge_const`, `supercriticalTotalVolumeENN_eq_top`; full pinned workflow #66 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83` | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-007 | The 2+1-dimensional future- and past-cone signed-rapidity charts are smooth on their interior domains, injective, mutually disjoint, and have the same strictly spacelike radial metric. The full higher-dimensional angular-centre extension and any connected global completion remain open. | `surfaceHeight_contDiff_rapidity`, `positiveRapidImmersion_injective`, `negativeXRapidImmersion_contDiffAt`, `negativeXRapidImmersion_injective`, `positiveAndNegativeXRapidImmersions_disjoint`, `negativeXRapidMetricUU`, `negativeXRapidMetricEtaEta`, `negativeXRapidMetricUEta`; full pinned PR workflow #493127 | PARTIAL: 2+1-dimensional components formalized; n ≥ 2 centre extension OPEN |
| TAPER-008 | Curvature invariants, geodesic completeness, and any global spacetime foliation have been fully classified. | Not yet developed | OPEN |
| TAPER-009 | The profile gap is positive, has an exact rationalized expression and inverse-cubic bound, and the profile slope excess is positive; the profile derivative agrees with the original curve derivative. | `profileGap_pos`, `profileGap_rationalized`, `profileGap_le_inverse_asymptoticProduct`, `slopeExcess_pos`, `profileDerivative_eq_curveDerivative` | FORMALIZED |
| TAPER-010 | At the critical parameter, the profile slope excess and its square root are integrable over the full open branch, each dominated by the original proper-length density. | `slopeExcess_one_le_properLengthDensity`, `sqrt_slopeExcess_one_le_properLengthDensity`, `slopeExcess_one_integrableOn`, `sqrt_slopeExcess_one_integrableOn` | FORMALIZED |
| TAPER-011 | The separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n ≥ 1. | `criticalVolumeMajorant_integrableOn`; full pinned PR workflow #165 on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f` | FORMALIZED on main |
| TAPER-012 | The exact transformed critical induced-volume density is pointwise bounded by that majorant for u > 1, w ≥ 0, and n ≥ 1. | `criticalTransformedVolumeDensity_le_majorant` | FORMALIZED on main (#181; originally #165) |
| TAPER-013 | The exact transformed critical induced-volume density is integrable over the full parameter quadrant for every n ≥ 1. | `criticalTransformedVolumeDensity_integrableOn`; full pinned main workflow #181 (original PR workflow #171, source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`) | FORMALIZED on main |
| TAPER-014 | The original critical density at r = w/u equals u times the transformed density, recording the exact pointwise density/Jacobian relation. | `criticalOriginalVolumeDensity_transformed`; full pinned main workflow #183 | FORMALIZED on main |
| TAPER-015 | For each fixed u > 1, the original and transformed radial slice integrals agree under w = u r. | `criticalOriginalRadialSliceIntegral_eq`; full pinned main workflow #191 | FORMALIZED on main |
| TAPER-016 | The original-coordinate critical density is integrable on the full positive quadrant; its full product-measure integral equals the transformed critical integral and is strictly positive. | `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_eq_transformed`, `criticalOriginalTotalVolume_pos`; full pinned main workflow #198 | FORMALIZED on main |
| TAPER-017 | For a > 1, the factorized radial Gram determinant obeys the uniform lower bound u²(a−1) on the interior domain. | `radialGramDeterminantFactored_ge_supercritical`; full pinned main workflow #198 | FORMALIZED on main |
| TAPER-018 | For every a > 1 and n ≥ 1, the extended-real integral of the supercritical radial volume density over the full positive meridian/transverse quadrant is +∞. | `supercriticalVolumeDensity_ge_const`, `supercriticalTotalVolumeENN_eq_top`; full pinned workflow #66 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83` | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-019 | Reflection of the final ambient coordinate Z ↦ −Z preserves the radial determinant and local volume density. The reflected critical and supercritical branch integrals equal the positive-branch integrals, so the branch-labelled sum is exactly twice the one-branch value (finite-positive at a = 1, infinite for a > 1). | `reflectedRadialGramDeterminant_eq`, `reflectedVolumeDensity_eq_supercritical`, `reflectedCriticalTotalVolume_eq`, `twoBranchCriticalTotalVolume_eq_two`, `reflectedSupercriticalTotalVolumeENN_eq`, `twoBranchSupercriticalTotalVolumeENN_eq_top`; full pinned workflow #286 | FORMALIZED as two reflected copies; not a smooth-gluing theorem |
| TAPER-020 | If a : ℝ → ℝ is strictly increasing and a(t₀) = 1, then the critical three-dimensional density agrees with the critical density, the two-branch critical radial volume is strictly positive and finite, and every later slice t > t₀ has +∞ two-branch radial volume on the same fixed chart u > 1, r > 0. | `timeDependentCriticalToSupercriticalVolumeJump`, `timeDependentTwoBranchSpatialVolumeENN_after_critical_epoch`; full pinned workflow #286 | CONDITIONAL on the stated parameter-history hypotheses; Lean-verified |
| TAPER-021 | At u₀ = 1/√a, the positive height is exactly 1 − exp(−r²/a); for r > 0 it is strictly positive, while the reflected height is strictly negative. Thus the two Z-reflected sheets do not meet along the full lower meridian boundary. | `surfaceHeight_at_natural_meridian_endpoint`, `reflectedBranches_boundary_heights_ne`; full pinned workflow #287 | FORMALIZED boundary obstruction; smooth gluing remains OPEN |

| TAPER-022 | The original curve is even in x; its negative-x branch is the past-cone copy with T < 0 and the same Z-height. The negative-x parameter chart is open; the past-cone immersion is smooth at every interior point, injective, disjoint from the future-cone image, and has exactly the same radial metric/density. Its critical volume equals the positive branch's finite-positive volume, and its supercritical extended-real volume equals the positive branch's +∞ volume; the two x-sign branches therefore contribute exactly twice the positive-branch volume. | `originalCurve_even`, `negativeXParameterDomain_isOpen`, `surfaceHeight_contDiffAt_of_domain`, `negativeXRapidImmersion_contDiffAt`, `negativeXRapidImmersion_center`, `negativeXRapidImmersion_injective`, `positiveAndNegativeXRapidImmersions_disjoint`, `negativeXRapidMetricUU`, `negativeXRapidMetricEtaEta`, `negativeXRapidMetricUEta`, `negativeXRapidRadialGramDeterminant_eq`, `negativeXSupercriticalVolumeDensity_eq`, `negativeXCriticalTotalVolume_eq`, `negativeXCriticalTotalVolume_pos`, `negativeXSupercriticalTotalVolumeENN_eq`, `negativeXSupercriticalTotalVolumeENN_eq_top`, `bothXBranchesCriticalTotalVolume_eq`, `bothXBranchesSupercriticalTotalVolumeENN_eq`; full pinned PR workflow #493118 | FORMALIZED as a disjoint past-cone component; higher-dimensional centre regularity remains PARTIAL |
| TAPER-023 | If a : ℝ → ℝ is strictly increasing and a(t₀) = 1, then every later t > t₀ has infinite combined positive-x / negative-x volume on the same fixed chart u > 1, r > 0. The negative-x branch density agrees pointwise with the positive-x density, so the two-branch common-chart measure is exactly twice the positive-branch measure. | `negativeXSupercriticalCommonDomainTotalVolumeENN_eq`, `bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq`, `bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq_top`, `timeDependentBothXBranchesSpatialVolumeENN_after_critical_epoch`; full pinned PR workflow #493127 | CONDITIONAL on strict monotonicity and a(t₀)=1; Lean-verified |
(-u_0\cosh\eta,\ u_0\sinh\eta,\ 1-e^{-\eta^2/a})`$. Its interior image remains separated from the positive-x image: ambient time satisfies # Lean formalization status

## Acceptance standard

A PDF result is marked **FORMALIZED** only when:

1. Its exact mathematical statements, definitions, and hypotheses are represented in Lean.
2. The complete proof is checked, including differentiability, domain restrictions, endpoint behavior, and every limit argument used by the document.
3. Physical interpretation is kept separate from mathematical theorems. A claimed spacetime solution additionally requires verification of the metric, curvature, Einstein tensor, stress-energy tensor, conservation laws, and relevant energy conditions.
4. The Lean modules contain no `sorry`, `admit`, or user-defined axioms.
5. The full pinned project passes `lake build` and the CI placeholder scan.

A successful build proves only declarations imported by the project. It does not certify a PDF merely because related lemmas compile.

## Status vocabulary

- **NOT FORMALIZED** — no complete Lean derivation.
- **PARTIAL** — some relevant statements are formalized, but at least one established claim remains outside Lean.
- **CONDITIONAL** — the complete implication is proved under explicit theorem hypotheses; this does not prove those hypotheses.
- **NUMERICAL** — supported by reproducible computation, not a general proof.
- **OPEN** — an unresolved target, conjecture, or physical interpretation.
- **FORMALIZED** — every established mathematical claim in the document meets the acceptance standard.
- **SUPERSEDED** — retained as a historical record, but no longer part of the active model.
- **WORKING / UNVERIFIED** — a proof declaration is present on a development branch, but no successful complete pinned Lean build has verified that source commit.

## Document inventory

| Document ID | Source PDF | TeX/source | Lean modules | Overall status |
|---|---|---|---|---|
| DOC-0001 | [0001-proposed-spacelike-curve.pdf](../docs/0001-proposed-spacelike-curve.pdf) | [0001-proposed-spacelike-curve.tex](../docs/0001-proposed-spacelike-curve.tex) | `CosmologicalModel/Curve.lean` | FORMALIZED |
| DOC-0002 | [0002-divergence-of-proper-length-tail.pdf](../docs/0002-divergence-of-proper-length-tail.pdf) | [0002-divergence-of-proper-length-tail.tex](../docs/0002-divergence-of-proper-length-tail.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0003 | [0003-finite-proper-length-at-a-one.pdf](../docs/0003-finite-proper-length-at-a-one.pdf) | [0003-finite-proper-length-at-a-one.tex](../docs/0003-finite-proper-length-at-a-one.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0007 | [0007-curve-generated-hyperbolic-taper.pdf](../docs/0007-curve-generated-hyperbolic-taper.pdf) | [0007-curve-generated-hyperbolic-taper.tex](../docs/0007-curve-generated-hyperbolic-taper.tex) | `CosmologicalModel/CurveGeneratedHyperbolic.lean` | PARTIAL |

## DOC-0001 claim inventory

DOC-0001 is deliberately limited to the positive-branch curve and its local differential geometry. It does not claim a formal classification of the full improper-length integral, a three-dimensional spatial volume, or a solution of Einstein's equations.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| CURVE-001 | The manuscript's positive interior domain implies positive x and dimensionless variable u greater than one; at the boundary, u equals one. | `interior_domain_conditions`, `u_at_boundary` | FORMALIZED |
| CURVE-002 | The radicand is positive whenever the dimensionless variable u is greater than one. | `radicand_pos` | FORMALIZED |
| CURVE-003 | The radicand vanishes when the dimensionless variable u equals one. | `radicand_at_boundary` | FORMALIZED |
| CURVE-004 | Away from zero, the radicand derivative is one plus the reciprocal of u squared. | `radicand_hasDerivAt` | FORMALIZED |
| CURVE-005 | The original curve has the chain-rule derivative on the interior domain. | `curve_hasDerivAt` | FORMALIZED |
| CURVE-006 | The defining square-root expression equals the square root of u squared minus one, divided by the square root of u. | `curve_eq_sqrt_ratio` | FORMALIZED |
| CURVE-007 | On the positive branch, the derivative equals the square root of a times u squared plus one, divided by u times the square root of u squared minus one. | `curveDerivative_simplified` | FORMALIZED |
| CURVE-008 | The squared derivative equals a times the square of u squared plus one, divided by u squared times u squared minus one. | `curveDerivative_sq` | FORMALIZED |
| CURVE-009 | The exact identity for squared slope minus one holds. | `slopeSq_sub_one` | FORMALIZED |
| CURVE-010 | The curve is spacelike when a is at least one and u is greater than one. | `slopeSq_gt_one`, `curve_spacelike` | FORMALIZED |

## Separate analytic length development

The length module is part of the imported Lean project, but its results are not needed to certify DOC-0001. It is the next stage of the research.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| LENGTH-001 | The induced proper-length density is defined from the curve derivative. | `properLengthDensity` | FORMALIZED |
| LENGTH-002 | For a greater than one and u greater than one, the squared-slope excess is strictly greater than a minus one. | `slopeSq_sub_one_gt_a_sub_one` | FORMALIZED |
| LENGTH-003 | For a greater than one, the proper-length density is everywhere greater than the square root of a minus one on the interior domain. | `properLengthDensity_gt_const` | FORMALIZED |
| LENGTH-004 | For every a greater than one and every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. This proves divergence of the full nonnegative curve length. | `properLength_integral_tendsto_atTop` | FORMALIZED |
| LENGTH-005 | At a equals one, the proper-length density is integrable over the entire open positive branch (1, infinity), so the total one-dimensional proper length is finite. | `properLengthDensity_one_integrableOn` | FORMALIZED |
| LENGTH-006 | The endpoint and tail comparison estimates establish integrable majorants near x = 1 and as x tends to infinity. | `properLengthDensity_one_le_endpoint_majorant`, `properLengthDensity_one_le_tail_majorant` | FORMALIZED |

The pointwise lower bound in LENGTH-003 is not, by itself, the theorem that the improper integral diverges. LENGTH-004 supplies the measure/integration argument for a greater than one: every interior tail has truncated integrals tending to positive infinity. For a = 1, LENGTH-005 proves integrability on the full open branch (1, infinity). Its proof uses the endpoint majorant in LENGTH-006 near x = 1 and the inverse-square majorant for x at least 2. Thus the one-dimensional finite/infinite proper-length classification is now fully formalized. This remains a one-dimensional curve result, not a three-dimensional spatial-volume or Einstein-equation result.


## DOC-0002 claim inventory

DOC-0002 is limited to the divergence of the proper-length contribution on every unbounded interior tail when the parameter is greater than one. Its graph is illustrative and is not used as proof. It makes no claim about the finite-length case a = 1 or about three-dimensional spatial volume.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| TAIL-001 | The induced proper-length density is defined from the derivative of the curve. | `properLengthDensity`, `curveDerivative_sq` | FORMALIZED |
| TAIL-002 | For a greater than one, the density is strictly greater than the positive constant sqrt(a minus one) throughout the interior domain. | `slopeSq_sub_one_gt_a_sub_one`, `properLengthDensity_gt_const` | FORMALIZED |
| TAIL-003 | The density is continuous on every closed interval contained in the interior domain. | `properLengthDensity_continuousOn` | FORMALIZED |
| TAIL-004 | On each such compact interval, the proper-length integral is bounded below by the constant-density integral. | `properLength_integral_lower_bound` | FORMALIZED |
| TAIL-005 | From every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. | `properLength_integral_tendsto_atTop` | FORMALIZED |



## DOC-0003 claim inventory

DOC-0003 establishes the finite proper length of the critical curve at a = 1. Its statement is an integrability result for the induced one-dimensional density over the full open branch (1, infinity). The graph illustrates the endpoint and tail majorants; the proof uses the corresponding Lean inequalities and integrability theorem.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| FINITE-001 | At a = 1, the squared density is the rational expression with numerator three times x to the fourth power plus one and denominator x to the fourth power times x to the fourth power minus one, on the positive branch. | `properLengthDensity_one_sq` | FORMALIZED |
| FINITE-002 | Near x = 1, the density is bounded above by the inverse square root of x - 1. | `properLengthDensity_one_le_endpoint_majorant` | FORMALIZED |
| FINITE-003 | For x at least two, the density is bounded above by three divided by x squared. | `properLengthDensity_one_le_tail_majorant` | FORMALIZED |
| FINITE-004 | The density is integrable over the entire open branch (1, infinity). | `properLengthDensity_one_integrableOn` | FORMALIZED |



## DOC-0007 active claim inventory — curve-generated Gaussian hyperbolic taper

DOC-0007 is the active geometric construction. It embeds the original curve as the central meridian of a hypersurface in flat Minkowski space of dimension n+2. The transverse Milne-hyperbolic directions are contracted by a Gaussian taper:

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2}.
```

The positive-branch finite-to-infinite volume classification is Lean-verified for every finite real dimension n ≥ 1: TAPER-016 proves finite strict positivity at a = 1, and TAPER-018 proves +∞ for every a > 1. TAPER-019 formalizes a separate Z-reflected copy, preserving its density but not smoothly joining it to the positive sheet; TAPER-021 proves the precise lower-boundary obstruction to that particular reflection. The original curve is even in its generating coordinate x, so its negative-x branch is a different object: TAPER-022 formalizes it as the past-cone time-reversal copy (T,X,Z) ↦ (−T,X,Z), with the same nonnegative height. The positive- and negative-x components have open parameter domains, disjoint images, equal induced radial metrics and densities, and doubled finite-positive critical volume / infinite supercritical volume. TAPER-023 proves the one-sided finite-to-infinite jump for their sum under a strictly increasing parameter history a(t) with a(t₀) = 1, on the same fixed chart u > 1, r > 0. DOC-0007 remains PARTIAL: the full higher-dimensional smooth-centre/embedding argument, curvature, and global spacetime foliation remain open.

| Claim ID | Claim | Lean declaration / evidence | Status |
|---|---|---|---|
| TAPER-001 | The embedded height recovers the original profile at hyperbolic radius zero. | `surfaceHeight_center` | FORMALIZED |
| TAPER-002 | The radial Gram determinant has the exact Gaussian-taper factorization. | `radialGramDeterminant_factorization` | FORMALIZED |
| TAPER-003 | The displayed formulas for the profile, profile gap, Gaussian taper, and both partial derivatives of the immersion height are the actual derivatives. | `curveProfile_hasDerivAt`, `profileGap_hasDerivAt`, `taperWeight_hasDerivAt_u`, `taperWeight_hasDerivAt_r`, `surfaceHeight_hasDerivAt_u`, `surfaceHeight_hasDerivAt_r` | FORMALIZED |
| TAPER-004 | The induced two-coordinate radial metric block is positive definite for every a ≥ 1 and every interior point. | `radialGramDeterminantFactored_pos`, `radialGramDeterminant_pos`, `radialBlockQuadraticForm_pos` | FORMALIZED |
| TAPER-005 | At a = 1, the radial part of the induced-volume integral is finite and strictly positive on the currently formalized positive meridian/transverse quadrant for every n ≥ 1. | `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_pos`; full pinned main workflow #198 | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-006 | For every a > 1, the radial part of the induced-volume integral is infinite on the currently formalized positive meridian/transverse quadrant for every n ≥ 1. | `supercriticalVolumeDensity_ge_const`, `supercriticalTotalVolumeENN_eq_top`; full pinned workflow #66 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83` | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-007 | The 2+1-dimensional future- and past-cone signed-rapidity charts are smooth on their interior domains, injective, mutually disjoint, and have the same strictly spacelike radial metric. The full higher-dimensional angular-centre extension and any connected global completion remain open. | `surfaceHeight_contDiff_rapidity`, `positiveRapidImmersion_injective`, `negativeXRapidImmersion_contDiffAt`, `negativeXRapidImmersion_injective`, `positiveAndNegativeXRapidImmersions_disjoint`, `negativeXRapidMetricUU`, `negativeXRapidMetricEtaEta`, `negativeXRapidMetricUEta`; full pinned PR workflow #493127 | PARTIAL: 2+1-dimensional components formalized; n ≥ 2 centre extension OPEN |
| TAPER-008 | Curvature invariants, geodesic completeness, and any global spacetime foliation have been fully classified. | Not yet developed | OPEN |
| TAPER-009 | The profile gap is positive, has an exact rationalized expression and inverse-cubic bound, and the profile slope excess is positive; the profile derivative agrees with the original curve derivative. | `profileGap_pos`, `profileGap_rationalized`, `profileGap_le_inverse_asymptoticProduct`, `slopeExcess_pos`, `profileDerivative_eq_curveDerivative` | FORMALIZED |
| TAPER-010 | At the critical parameter, the profile slope excess and its square root are integrable over the full open branch, each dominated by the original proper-length density. | `slopeExcess_one_le_properLengthDensity`, `sqrt_slopeExcess_one_le_properLengthDensity`, `slopeExcess_one_integrableOn`, `sqrt_slopeExcess_one_integrableOn` | FORMALIZED |
| TAPER-011 | The separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n ≥ 1. | `criticalVolumeMajorant_integrableOn`; full pinned PR workflow #165 on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f` | FORMALIZED on main |
| TAPER-012 | The exact transformed critical induced-volume density is pointwise bounded by that majorant for u > 1, w ≥ 0, and n ≥ 1. | `criticalTransformedVolumeDensity_le_majorant` | FORMALIZED on main (#181; originally #165) |
| TAPER-013 | The exact transformed critical induced-volume density is integrable over the full parameter quadrant for every n ≥ 1. | `criticalTransformedVolumeDensity_integrableOn`; full pinned main workflow #181 (original PR workflow #171, source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`) | FORMALIZED on main |
| TAPER-014 | The original critical density at r = w/u equals u times the transformed density, recording the exact pointwise density/Jacobian relation. | `criticalOriginalVolumeDensity_transformed`; full pinned main workflow #183 | FORMALIZED on main |
| TAPER-015 | For each fixed u > 1, the original and transformed radial slice integrals agree under w = u r. | `criticalOriginalRadialSliceIntegral_eq`; full pinned main workflow #191 | FORMALIZED on main |
| TAPER-016 | The original-coordinate critical density is integrable on the full positive quadrant; its full product-measure integral equals the transformed critical integral and is strictly positive. | `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_eq_transformed`, `criticalOriginalTotalVolume_pos`; full pinned main workflow #198 | FORMALIZED on main |
| TAPER-017 | For a > 1, the factorized radial Gram determinant obeys the uniform lower bound u²(a−1) on the interior domain. | `radialGramDeterminantFactored_ge_supercritical`; full pinned main workflow #198 | FORMALIZED on main |
| TAPER-018 | For every a > 1 and n ≥ 1, the extended-real integral of the supercritical radial volume density over the full positive meridian/transverse quadrant is +∞. | `supercriticalVolumeDensity_ge_const`, `supercriticalTotalVolumeENN_eq_top`; full pinned workflow #66 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83` | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-019 | Reflection of the final ambient coordinate Z ↦ −Z preserves the radial determinant and local volume density. The reflected critical and supercritical branch integrals equal the positive-branch integrals, so the branch-labelled sum is exactly twice the one-branch value (finite-positive at a = 1, infinite for a > 1). | `reflectedRadialGramDeterminant_eq`, `reflectedVolumeDensity_eq_supercritical`, `reflectedCriticalTotalVolume_eq`, `twoBranchCriticalTotalVolume_eq_two`, `reflectedSupercriticalTotalVolumeENN_eq`, `twoBranchSupercriticalTotalVolumeENN_eq_top`; full pinned workflow #286 | FORMALIZED as two reflected copies; not a smooth-gluing theorem |
| TAPER-020 | If a : ℝ → ℝ is strictly increasing and a(t₀) = 1, then the critical three-dimensional density agrees with the critical density, the two-branch critical radial volume is strictly positive and finite, and every later slice t > t₀ has +∞ two-branch radial volume on the same fixed chart u > 1, r > 0. | `timeDependentCriticalToSupercriticalVolumeJump`, `timeDependentTwoBranchSpatialVolumeENN_after_critical_epoch`; full pinned workflow #286 | CONDITIONAL on the stated parameter-history hypotheses; Lean-verified |
| TAPER-021 | At u₀ = 1/√a, the positive height is exactly 1 − exp(−r²/a); for r > 0 it is strictly positive, while the reflected height is strictly negative. Thus the two Z-reflected sheets do not meet along the full lower meridian boundary. | `surfaceHeight_at_natural_meridian_endpoint`, `reflectedBranches_boundary_heights_ne`; full pinned workflow #287 | FORMALIZED boundary obstruction; smooth gluing remains OPEN |

| TAPER-022 | The original curve is even in x; its negative-x branch is the past-cone copy with T < 0 and the same Z-height. The negative-x parameter chart is open; the past-cone immersion is smooth at every interior point, injective, disjoint from the future-cone image, and has exactly the same radial metric/density. Its critical volume equals the positive branch's finite-positive volume, and its supercritical extended-real volume equals the positive branch's +∞ volume; the two x-sign branches therefore contribute exactly twice the positive-branch volume. | `originalCurve_even`, `negativeXParameterDomain_isOpen`, `surfaceHeight_contDiffAt_of_domain`, `negativeXRapidImmersion_contDiffAt`, `negativeXRapidImmersion_center`, `negativeXRapidImmersion_injective`, `positiveAndNegativeXRapidImmersions_disjoint`, `negativeXRapidMetricUU`, `negativeXRapidMetricEtaEta`, `negativeXRapidMetricUEta`, `negativeXRapidRadialGramDeterminant_eq`, `negativeXSupercriticalVolumeDensity_eq`, `negativeXCriticalTotalVolume_eq`, `negativeXCriticalTotalVolume_pos`, `negativeXSupercriticalTotalVolumeENN_eq`, `negativeXSupercriticalTotalVolumeENN_eq_top`, `bothXBranchesCriticalTotalVolume_eq`, `bothXBranchesSupercriticalTotalVolumeENN_eq`; full pinned PR workflow #493118 | FORMALIZED as a disjoint past-cone component; higher-dimensional centre regularity remains PARTIAL |
| TAPER-023 | If a : ℝ → ℝ is strictly increasing and a(t₀) = 1, then every later t > t₀ has infinite combined positive-x / negative-x volume on the same fixed chart u > 1, r > 0. The negative-x branch density agrees pointwise with the positive-x density, so the two-branch common-chart measure is exactly twice the positive-branch measure. | `negativeXSupercriticalCommonDomainTotalVolumeENN_eq`, `bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq`, `bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq_top`, `timeDependentBothXBranchesSpatialVolumeENN_after_critical_epoch`; full pinned PR workflow #493127 | CONDITIONAL on strict monotonicity and a(t₀)=1; Lean-verified |
T>u_0`$ on the future branch and # Lean formalization status

## Acceptance standard

A PDF result is marked **FORMALIZED** only when:

1. Its exact mathematical statements, definitions, and hypotheses are represented in Lean.
2. The complete proof is checked, including differentiability, domain restrictions, endpoint behavior, and every limit argument used by the document.
3. Physical interpretation is kept separate from mathematical theorems. A claimed spacetime solution additionally requires verification of the metric, curvature, Einstein tensor, stress-energy tensor, conservation laws, and relevant energy conditions.
4. The Lean modules contain no `sorry`, `admit`, or user-defined axioms.
5. The full pinned project passes `lake build` and the CI placeholder scan.

A successful build proves only declarations imported by the project. It does not certify a PDF merely because related lemmas compile.

## Status vocabulary

- **NOT FORMALIZED** — no complete Lean derivation.
- **PARTIAL** — some relevant statements are formalized, but at least one established claim remains outside Lean.
- **CONDITIONAL** — the complete implication is proved under explicit theorem hypotheses; this does not prove those hypotheses.
- **NUMERICAL** — supported by reproducible computation, not a general proof.
- **OPEN** — an unresolved target, conjecture, or physical interpretation.
- **FORMALIZED** — every established mathematical claim in the document meets the acceptance standard.
- **SUPERSEDED** — retained as a historical record, but no longer part of the active model.
- **WORKING / UNVERIFIED** — a proof declaration is present on a development branch, but no successful complete pinned Lean build has verified that source commit.

## Document inventory

| Document ID | Source PDF | TeX/source | Lean modules | Overall status |
|---|---|---|---|---|
| DOC-0001 | [0001-proposed-spacelike-curve.pdf](../docs/0001-proposed-spacelike-curve.pdf) | [0001-proposed-spacelike-curve.tex](../docs/0001-proposed-spacelike-curve.tex) | `CosmologicalModel/Curve.lean` | FORMALIZED |
| DOC-0002 | [0002-divergence-of-proper-length-tail.pdf](../docs/0002-divergence-of-proper-length-tail.pdf) | [0002-divergence-of-proper-length-tail.tex](../docs/0002-divergence-of-proper-length-tail.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0003 | [0003-finite-proper-length-at-a-one.pdf](../docs/0003-finite-proper-length-at-a-one.pdf) | [0003-finite-proper-length-at-a-one.tex](../docs/0003-finite-proper-length-at-a-one.tex) | `CosmologicalModel/Curve.lean`, `CosmologicalModel/Length.lean` | FORMALIZED |
| DOC-0007 | [0007-curve-generated-hyperbolic-taper.pdf](../docs/0007-curve-generated-hyperbolic-taper.pdf) | [0007-curve-generated-hyperbolic-taper.tex](../docs/0007-curve-generated-hyperbolic-taper.tex) | `CosmologicalModel/CurveGeneratedHyperbolic.lean` | PARTIAL |

## DOC-0001 claim inventory

DOC-0001 is deliberately limited to the positive-branch curve and its local differential geometry. It does not claim a formal classification of the full improper-length integral, a three-dimensional spatial volume, or a solution of Einstein's equations.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| CURVE-001 | The manuscript's positive interior domain implies positive x and dimensionless variable u greater than one; at the boundary, u equals one. | `interior_domain_conditions`, `u_at_boundary` | FORMALIZED |
| CURVE-002 | The radicand is positive whenever the dimensionless variable u is greater than one. | `radicand_pos` | FORMALIZED |
| CURVE-003 | The radicand vanishes when the dimensionless variable u equals one. | `radicand_at_boundary` | FORMALIZED |
| CURVE-004 | Away from zero, the radicand derivative is one plus the reciprocal of u squared. | `radicand_hasDerivAt` | FORMALIZED |
| CURVE-005 | The original curve has the chain-rule derivative on the interior domain. | `curve_hasDerivAt` | FORMALIZED |
| CURVE-006 | The defining square-root expression equals the square root of u squared minus one, divided by the square root of u. | `curve_eq_sqrt_ratio` | FORMALIZED |
| CURVE-007 | On the positive branch, the derivative equals the square root of a times u squared plus one, divided by u times the square root of u squared minus one. | `curveDerivative_simplified` | FORMALIZED |
| CURVE-008 | The squared derivative equals a times the square of u squared plus one, divided by u squared times u squared minus one. | `curveDerivative_sq` | FORMALIZED |
| CURVE-009 | The exact identity for squared slope minus one holds. | `slopeSq_sub_one` | FORMALIZED |
| CURVE-010 | The curve is spacelike when a is at least one and u is greater than one. | `slopeSq_gt_one`, `curve_spacelike` | FORMALIZED |

## Separate analytic length development

The length module is part of the imported Lean project, but its results are not needed to certify DOC-0001. It is the next stage of the research.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| LENGTH-001 | The induced proper-length density is defined from the curve derivative. | `properLengthDensity` | FORMALIZED |
| LENGTH-002 | For a greater than one and u greater than one, the squared-slope excess is strictly greater than a minus one. | `slopeSq_sub_one_gt_a_sub_one` | FORMALIZED |
| LENGTH-003 | For a greater than one, the proper-length density is everywhere greater than the square root of a minus one on the interior domain. | `properLengthDensity_gt_const` | FORMALIZED |
| LENGTH-004 | For every a greater than one and every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. This proves divergence of the full nonnegative curve length. | `properLength_integral_tendsto_atTop` | FORMALIZED |
| LENGTH-005 | At a equals one, the proper-length density is integrable over the entire open positive branch (1, infinity), so the total one-dimensional proper length is finite. | `properLengthDensity_one_integrableOn` | FORMALIZED |
| LENGTH-006 | The endpoint and tail comparison estimates establish integrable majorants near x = 1 and as x tends to infinity. | `properLengthDensity_one_le_endpoint_majorant`, `properLengthDensity_one_le_tail_majorant` | FORMALIZED |

The pointwise lower bound in LENGTH-003 is not, by itself, the theorem that the improper integral diverges. LENGTH-004 supplies the measure/integration argument for a greater than one: every interior tail has truncated integrals tending to positive infinity. For a = 1, LENGTH-005 proves integrability on the full open branch (1, infinity). Its proof uses the endpoint majorant in LENGTH-006 near x = 1 and the inverse-square majorant for x at least 2. Thus the one-dimensional finite/infinite proper-length classification is now fully formalized. This remains a one-dimensional curve result, not a three-dimensional spatial-volume or Einstein-equation result.


## DOC-0002 claim inventory

DOC-0002 is limited to the divergence of the proper-length contribution on every unbounded interior tail when the parameter is greater than one. Its graph is illustrative and is not used as proof. It makes no claim about the finite-length case a = 1 or about three-dimensional spatial volume.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| TAIL-001 | The induced proper-length density is defined from the derivative of the curve. | `properLengthDensity`, `curveDerivative_sq` | FORMALIZED |
| TAIL-002 | For a greater than one, the density is strictly greater than the positive constant sqrt(a minus one) throughout the interior domain. | `slopeSq_sub_one_gt_a_sub_one`, `properLengthDensity_gt_const` | FORMALIZED |
| TAIL-003 | The density is continuous on every closed interval contained in the interior domain. | `properLengthDensity_continuousOn` | FORMALIZED |
| TAIL-004 | On each such compact interval, the proper-length integral is bounded below by the constant-density integral. | `properLength_integral_lower_bound` | FORMALIZED |
| TAIL-005 | From every positive interior starting point, the truncated proper-length integral tends to positive infinity as its upper endpoint tends to infinity. | `properLength_integral_tendsto_atTop` | FORMALIZED |



## DOC-0003 claim inventory

DOC-0003 establishes the finite proper length of the critical curve at a = 1. Its statement is an integrability result for the induced one-dimensional density over the full open branch (1, infinity). The graph illustrates the endpoint and tail majorants; the proof uses the corresponding Lean inequalities and integrability theorem.

| Claim ID | Claim | Lean declaration | Status |
|---|---|---|---|
| FINITE-001 | At a = 1, the squared density is the rational expression with numerator three times x to the fourth power plus one and denominator x to the fourth power times x to the fourth power minus one, on the positive branch. | `properLengthDensity_one_sq` | FORMALIZED |
| FINITE-002 | Near x = 1, the density is bounded above by the inverse square root of x - 1. | `properLengthDensity_one_le_endpoint_majorant` | FORMALIZED |
| FINITE-003 | For x at least two, the density is bounded above by three divided by x squared. | `properLengthDensity_one_le_tail_majorant` | FORMALIZED |
| FINITE-004 | The density is integrable over the entire open branch (1, infinity). | `properLengthDensity_one_integrableOn` | FORMALIZED |



## DOC-0007 active claim inventory — curve-generated Gaussian hyperbolic taper

DOC-0007 is the active geometric construction. It embeds the original curve as the central meridian of a hypersurface in flat Minkowski space of dimension n+2. The transverse Milne-hyperbolic directions are contracted by a Gaussian taper:

```math
F_a(u,r)=\sqrt a\,u-\left(\sqrt a\,u-f_a(u)\right)e^{-(ur)^2}.
```

The positive-branch finite-to-infinite volume classification is Lean-verified for every finite real dimension n ≥ 1: TAPER-016 proves finite strict positivity at a = 1, and TAPER-018 proves +∞ for every a > 1. TAPER-019 formalizes a separate Z-reflected copy, preserving its density but not smoothly joining it to the positive sheet; TAPER-021 proves the precise lower-boundary obstruction to that particular reflection. The original curve is even in its generating coordinate x, so its negative-x branch is a different object: TAPER-022 formalizes it as the past-cone time-reversal copy (T,X,Z) ↦ (−T,X,Z), with the same nonnegative height. The positive- and negative-x components have open parameter domains, disjoint images, equal induced radial metrics and densities, and doubled finite-positive critical volume / infinite supercritical volume. TAPER-023 proves the one-sided finite-to-infinite jump for their sum under a strictly increasing parameter history a(t) with a(t₀) = 1, on the same fixed chart u > 1, r > 0. DOC-0007 remains PARTIAL: the full higher-dimensional smooth-centre/embedding argument, curvature, and global spacetime foliation remain open.

| Claim ID | Claim | Lean declaration / evidence | Status |
|---|---|---|---|
| TAPER-001 | The embedded height recovers the original profile at hyperbolic radius zero. | `surfaceHeight_center` | FORMALIZED |
| TAPER-002 | The radial Gram determinant has the exact Gaussian-taper factorization. | `radialGramDeterminant_factorization` | FORMALIZED |
| TAPER-003 | The displayed formulas for the profile, profile gap, Gaussian taper, and both partial derivatives of the immersion height are the actual derivatives. | `curveProfile_hasDerivAt`, `profileGap_hasDerivAt`, `taperWeight_hasDerivAt_u`, `taperWeight_hasDerivAt_r`, `surfaceHeight_hasDerivAt_u`, `surfaceHeight_hasDerivAt_r` | FORMALIZED |
| TAPER-004 | The induced two-coordinate radial metric block is positive definite for every a ≥ 1 and every interior point. | `radialGramDeterminantFactored_pos`, `radialGramDeterminant_pos`, `radialBlockQuadraticForm_pos` | FORMALIZED |
| TAPER-005 | At a = 1, the radial part of the induced-volume integral is finite and strictly positive on the currently formalized positive meridian/transverse quadrant for every n ≥ 1. | `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_pos`; full pinned main workflow #198 | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-006 | For every a > 1, the radial part of the induced-volume integral is infinite on the currently formalized positive meridian/transverse quadrant for every n ≥ 1. | `supercriticalVolumeDensity_ge_const`, `supercriticalTotalVolumeENN_eq_top`; full pinned workflow #66 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83` | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-007 | The 2+1-dimensional future- and past-cone signed-rapidity charts are smooth on their interior domains, injective, mutually disjoint, and have the same strictly spacelike radial metric. The full higher-dimensional angular-centre extension and any connected global completion remain open. | `surfaceHeight_contDiff_rapidity`, `positiveRapidImmersion_injective`, `negativeXRapidImmersion_contDiffAt`, `negativeXRapidImmersion_injective`, `positiveAndNegativeXRapidImmersions_disjoint`, `negativeXRapidMetricUU`, `negativeXRapidMetricEtaEta`, `negativeXRapidMetricUEta`; full pinned PR workflow #493127 | PARTIAL: 2+1-dimensional components formalized; n ≥ 2 centre extension OPEN |
| TAPER-008 | Curvature invariants, geodesic completeness, and any global spacetime foliation have been fully classified. | Not yet developed | OPEN |
| TAPER-009 | The profile gap is positive, has an exact rationalized expression and inverse-cubic bound, and the profile slope excess is positive; the profile derivative agrees with the original curve derivative. | `profileGap_pos`, `profileGap_rationalized`, `profileGap_le_inverse_asymptoticProduct`, `slopeExcess_pos`, `profileDerivative_eq_curveDerivative` | FORMALIZED |
| TAPER-010 | At the critical parameter, the profile slope excess and its square root are integrable over the full open branch, each dominated by the original proper-length density. | `slopeExcess_one_le_properLengthDensity`, `sqrt_slopeExcess_one_le_properLengthDensity`, `slopeExcess_one_integrableOn`, `sqrt_slopeExcess_one_integrableOn` | FORMALIZED |
| TAPER-011 | The separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n ≥ 1. | `criticalVolumeMajorant_integrableOn`; full pinned PR workflow #165 on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f` | FORMALIZED on main |
| TAPER-012 | The exact transformed critical induced-volume density is pointwise bounded by that majorant for u > 1, w ≥ 0, and n ≥ 1. | `criticalTransformedVolumeDensity_le_majorant` | FORMALIZED on main (#181; originally #165) |
| TAPER-013 | The exact transformed critical induced-volume density is integrable over the full parameter quadrant for every n ≥ 1. | `criticalTransformedVolumeDensity_integrableOn`; full pinned main workflow #181 (original PR workflow #171, source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`) | FORMALIZED on main |
| TAPER-014 | The original critical density at r = w/u equals u times the transformed density, recording the exact pointwise density/Jacobian relation. | `criticalOriginalVolumeDensity_transformed`; full pinned main workflow #183 | FORMALIZED on main |
| TAPER-015 | For each fixed u > 1, the original and transformed radial slice integrals agree under w = u r. | `criticalOriginalRadialSliceIntegral_eq`; full pinned main workflow #191 | FORMALIZED on main |
| TAPER-016 | The original-coordinate critical density is integrable on the full positive quadrant; its full product-measure integral equals the transformed critical integral and is strictly positive. | `criticalOriginalVolumeDensity_integrableOn`, `criticalOriginalTotalVolume_eq_transformed`, `criticalOriginalTotalVolume_pos`; full pinned main workflow #198 | FORMALIZED on main |
| TAPER-017 | For a > 1, the factorized radial Gram determinant obeys the uniform lower bound u²(a−1) on the interior domain. | `radialGramDeterminantFactored_ge_supercritical`; full pinned main workflow #198 | FORMALIZED on main |
| TAPER-018 | For every a > 1 and n ≥ 1, the extended-real integral of the supercritical radial volume density over the full positive meridian/transverse quadrant is +∞. | `supercriticalVolumeDensity_ge_const`, `supercriticalTotalVolumeENN_eq_top`; full pinned workflow #66 on source commit `81a54dd7fa76a2836b389eb80fe2ad7d41e18f83` | FORMALIZED on positive branch; full DOC-0007 remains PARTIAL |
| TAPER-019 | Reflection of the final ambient coordinate Z ↦ −Z preserves the radial determinant and local volume density. The reflected critical and supercritical branch integrals equal the positive-branch integrals, so the branch-labelled sum is exactly twice the one-branch value (finite-positive at a = 1, infinite for a > 1). | `reflectedRadialGramDeterminant_eq`, `reflectedVolumeDensity_eq_supercritical`, `reflectedCriticalTotalVolume_eq`, `twoBranchCriticalTotalVolume_eq_two`, `reflectedSupercriticalTotalVolumeENN_eq`, `twoBranchSupercriticalTotalVolumeENN_eq_top`; full pinned workflow #286 | FORMALIZED as two reflected copies; not a smooth-gluing theorem |
| TAPER-020 | If a : ℝ → ℝ is strictly increasing and a(t₀) = 1, then the critical three-dimensional density agrees with the critical density, the two-branch critical radial volume is strictly positive and finite, and every later slice t > t₀ has +∞ two-branch radial volume on the same fixed chart u > 1, r > 0. | `timeDependentCriticalToSupercriticalVolumeJump`, `timeDependentTwoBranchSpatialVolumeENN_after_critical_epoch`; full pinned workflow #286 | CONDITIONAL on the stated parameter-history hypotheses; Lean-verified |
| TAPER-021 | At u₀ = 1/√a, the positive height is exactly 1 − exp(−r²/a); for r > 0 it is strictly positive, while the reflected height is strictly negative. Thus the two Z-reflected sheets do not meet along the full lower meridian boundary. | `surfaceHeight_at_natural_meridian_endpoint`, `reflectedBranches_boundary_heights_ne`; full pinned workflow #287 | FORMALIZED boundary obstruction; smooth gluing remains OPEN |

| TAPER-022 | The original curve is even in x; its negative-x branch is the past-cone copy with T < 0 and the same Z-height. The negative-x parameter chart is open; the past-cone immersion is smooth at every interior point, injective, disjoint from the future-cone image, and has exactly the same radial metric/density. Its critical volume equals the positive branch's finite-positive volume, and its supercritical extended-real volume equals the positive branch's +∞ volume; the two x-sign branches therefore contribute exactly twice the positive-branch volume. | `originalCurve_even`, `negativeXParameterDomain_isOpen`, `surfaceHeight_contDiffAt_of_domain`, `negativeXRapidImmersion_contDiffAt`, `negativeXRapidImmersion_center`, `negativeXRapidImmersion_injective`, `positiveAndNegativeXRapidImmersions_disjoint`, `negativeXRapidMetricUU`, `negativeXRapidMetricEtaEta`, `negativeXRapidMetricUEta`, `negativeXRapidRadialGramDeterminant_eq`, `negativeXSupercriticalVolumeDensity_eq`, `negativeXCriticalTotalVolume_eq`, `negativeXCriticalTotalVolume_pos`, `negativeXSupercriticalTotalVolumeENN_eq`, `negativeXSupercriticalTotalVolumeENN_eq_top`, `bothXBranchesCriticalTotalVolume_eq`, `bothXBranchesSupercriticalTotalVolumeENN_eq`; full pinned PR workflow #493118 | FORMALIZED as a disjoint past-cone component; higher-dimensional centre regularity remains PARTIAL |
| TAPER-023 | If a : ℝ → ℝ is strictly increasing and a(t₀) = 1, then every later t > t₀ has infinite combined positive-x / negative-x volume on the same fixed chart u > 1, r > 0. The negative-x branch density agrees pointwise with the positive-x density, so the two-branch common-chart measure is exactly twice the positive-branch measure. | `negativeXSupercriticalCommonDomainTotalVolumeENN_eq`, `bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq`, `bothXBranchesSupercriticalCommonDomainTotalVolumeENN_eq_top`, `timeDependentBothXBranchesSpatialVolumeENN_after_critical_epoch`; full pinned PR workflow #493127 | CONDITIONAL on strict monotonicity and a(t₀)=1; Lean-verified |
T<-u_0`$ on the past branch. Thus adding the negative-x component doubles the measure but does not glue the two finite ends or produce a connected edge-free hypersurface. | `surfaceHeight_continuousAt_natural_meridian_endpoint`, `negativeXRapidImmersion_boundary_value`, `negativeXRapidImmersion_tendsto_boundary`, `positiveXRapidTime_gt_endpoint`, `negativeXRapidTime_lt_endpoint`; full pinned PR workflow #312 | FORMALIZED boundary-limit and separation result; connected edge-free completion remains OPEN |

The Lean radial densities omit the angular unit-sphere area factor. For every finite integer n ≥ 1 this factor is finite and strictly positive, so including it does not change the finite-positive or infinite classification of the full angularly integrated volume.

The Gaussian tail decays faster than the exponential growth of every fixed finite-dimensional hyperbolic section. This removes the dimension cutoff present in the earlier squared-sech taper experiment. TAPER-011–013 establish the Gaussian majorant and transformed-density integrability; TAPER-014–016 transfer the critical density to the original coordinates and prove that its positive-branch total volume is finite and strictly positive; TAPER-017 provides the supercritical determinant lower bound; and TAPER-018 completes the positive-branch supercritical divergence argument. TAPER-019 adds a separate Z-reflected copy and proves equality of the two reflected densities and integrals. TAPER-021 shows that this Z-reflection does not glue along its lower boundary; it is not the negative-x branch. TAPER-022 instead formalizes the actual negative-x branch of the even original generating curve as the past-cone time-reversal image. This branch is a disjoint component with an open chart and the same induced metric and volume density as the positive-x branch. The combined critical volume is twice the positive-branch finite-positive volume, and the combined supercritical volume is infinite. TAPER-023 proves the corresponding one-sided temporal jump on the same fixed common chart under strict monotonicity of a(t). TAPER-024 proves that the two x-sign components have finite limiting boundary points and stay separated in time; their union is not a connected edge-free completion. DOC-0007 remains PARTIAL because connected boundary completion, the full higher-dimensional smooth-centre/embedding argument, curvature, and a global spacetime foliation remain open. The critical meridian still has finite intrinsic length and escapes to ambient infinity, so the induced metric has a finite-distance asymptotic end; this is not an artificial transverse truncation. No curvature singularity or global spacetime foliation is asserted.
## DOC-0007 verified proof frontier

- Latest verified development-branch Lean source for PR #26: `f2d6faafee53fa1a10fcada59f4a4e1a5fbd4b51` (TAPER-024); full pinned Lean workflow [#312](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49319941097) passed the forbidden-placeholder/user-axiom scan and complete `lake build`.
- Earlier development-branch workflow [#493127](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49312766284) verified TAPER-022 and TAPER-023 on source commit `0e916db059acd9dbd72e555c2521c9241fb395ce`.
- Earlier verified main-branch source [#287](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49286793086) and [#288](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49288112577) remain the evidence for TAPER-021 and the prior moving-embedding declarations.
- Mathematical-notes/PDF workflows [#146](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49285270993) and [#147](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49286793071) succeeded for the earlier manuscript revision; the revised TeX/PDF still requires a fresh build.
- Pull-request Lean run: [#111 — successful full pinned Lean build](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49042952031).
- The run passed the forbidden-placeholder/user-axiom scan and `lake build` from `./lean/` (18,260 build jobs). It includes the DOC-0007 derivative, radial determinant, radial-block positive-definiteness, profile-bound, and critical slope-integrability declarations listed above.
- Main-branch verification: [#112 — successful full pinned Lean build](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49043152825) on `00ddcccfa65185e92b06155289f9711ab5d582ee`.
- Run #112 passed the forbidden-placeholder/user-axiom scan and `lake build` from `./lean/` (18,260 build jobs), verifying the listed DOC-0007 helper results on the merged main branch.

The positive-branch finite-to-infinite classification is Lean-verified by TAPER-016 and TAPER-018. TAPER-019 proves the same classification for the branch-labelled sum of the positive and Z-reflected copies; TAPER-020 proves the one-sided time-slice jump under its explicit strict-monotonicity hypothesis. TAPER-021 shows that simple Z reflection does not glue the lower boundary for r > 0. DOC-0007 as a complete geometric construction remains **PARTIAL**. TAPER-022–023 formalize the separate negative-x past-cone component and its volume contribution; TAPER-024 proves that it approaches a finite boundary and remains time-separated from the positive-x component. The branch union is therefore not a connected edge-free hypersurface. A connected completion across the finite ends, smooth higher-dimensional centre extension, global injectivity/regularity, global foliation, and curvature classification remain open.

### TAPER-011–013 verification history

Full pinned Lean [workflow #165](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49114273828) succeeded on source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f`, passing the forbidden-placeholder/user-axiom scan and the complete `lake build`. It verifies TAPER-011 and TAPER-012.

Full pinned Lean [workflow #171](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49115810628) succeeded on source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab`, again passing the placeholder scan and the complete `lake build`. It verifies TAPER-013, the integrability of the exact transformed critical density over the full parameter quadrant.

These three results were merged into `main` by PR #25. The main-branch full pinned Lean workflow [#181](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49122028556) succeeded on merge commit `7ba0f3537d973a9c52bfc08cf13a95b3c696015d`, including the forbidden-placeholder/user-axiom scan and complete `lake build`. At that stage, higher-dimensional total-volume transfer and positivity were still open; subsequent verified results TAPER-014–018 close the positive-branch finite-to-infinite classification.

## DOC-0007 critical-volume proof attempt — 13 December 2026

This section records the TAPER-011–013 milestones first developed in [PR #25](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/pull/25) and now merged into the accepted `main` baseline.

| Claim ID | Intermediate claim | Lean declaration | Status |
|---|---|---|---|
| TAPER-011 | The separated four-term Gaussian majorant is integrable on the meridian/transverse parameter quadrant for every real n ≥ 1. | `criticalVolumeMajorant_integrableOn` | FORMALIZED on main (#181; originally #165) |
| TAPER-012 | The exact transformed critical induced-volume density is pointwise bounded by that majorant for u > 1, w ≥ 0, and n ≥ 1. | `criticalTransformedVolumeDensity_le_majorant` | FORMALIZED on PR #25 (#165) |
| TAPER-013 | The exact transformed critical induced-volume density is integrable over the full parameter quadrant for every n ≥ 1. | `criticalTransformedVolumeDensity_integrableOn` | FORMALIZED on main (#181; originally #171) |
| TAPER-014 | Under `w = u r`, the original critical density at `r = w/u` equals `u` times the transformed critical density; this is the pointwise density/Jacobian identity, not yet the integral substitution theorem. | `criticalOriginalVolumeDensity_transformed` | FORMALIZED on main (#183) |

This paragraph records the state of the investigation before the subsequent integral-transfer and divergence proofs. Its open obligations were later closed on the positive branch by TAPER-015–018: radial-slice substitution, full product-measure transfer and critical positivity, the uniform supercritical determinant estimate, and the infinite-tail integral theorem. The compact-meridian asymptotic argument described here is retained as historical analysis; TAPER-018 uses the simpler uniform lower bound on the unbounded strip u > 2, r > 1.

### Build history for PR #25

- Earlier accepted helper baseline: main source commit `00ddcccfa65185e92b06155289f9711ab5d582ee`, with successful full pinned Lean builds in [PR workflow #111](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49042952031) and [main workflow #112](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49043152825). These runs verify TAPER-001–004 and TAPER-009–010 only.
- PR #25 source commit `8181032f1a5beaef640e31cea8fed2f3d0bdb766`: [workflow #158](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49109864293) failed during `lake build`. The forbidden-placeholder/user-axiom scan passed. The compiler reported a non-definitional function equality, a duplicated exponential rewrite, and a heartbeat timeout in the last density comparison.
- Follow-up source commit `5291dc5d17efbc602d4fdf61d9fe2dd8e8581a9e` repaired the non-definitional function equality and duplicate exponential rewrite. Full pinned workflow [#160](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49112932750), on documentation/source commit `9f1fc97039b892a3b56138fa0b0efe43c4e23384`, passed the placeholder scan but failed at the final density-to-majorant equality.
- Source commit `62ebdd8323d52d23beedc62883dfc5ff063c629f`: full pinned [workflow #165](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49114273828) succeeded and verified TAPER-011 and TAPER-012.
- TAPER-013 measurability proof attempts #167 and #169 failed after the placeholder scan; #168 was cancelled. Workflow #170 passed the placeholder scan but hit deterministic heartbeat timeouts during measurability elaboration.
- Source commit `568a6a9140c10c7466b4b525a88b7b42ea6c68ab` split the measurability proof into smaller helper facts. Full pinned [workflow #171](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49115810628) succeeded, verifying TAPER-013.

The complete DOC-0007 construction remains **PARTIAL**. The positive and negative x-sign branches are now both represented: the negative-x branch is a disjoint past-cone component, not the negative-Z reflection. Their radial metrics and induced densities agree, the critical volume is finite and strictly positive on both components, and the supercritical volume is infinite. The conditional immediate temporal jump is formalized on the fixed common chart. TAPER-021 still records why a simple Z-reflection does not provide a smooth join; full higher-dimensional centre regularity, curvature, and global spacetime foliation remain open. See [the dated verification log](../docs/0007-verification-log.pdf) and its [editable source](../docs/0007-verification-log.md).

## PDF acceptance gate

The mathematical-notes workflow first runs the pinned Lean toolchain, the forbidden-placeholder scan, and the complete `lake build`. It then builds only documents whose overall ledger status is **FORMALIZED**. A PDF build succeeding is not itself a proof. DOC-0007 remains a provisional draft until every mathematical claim in its current revision has corresponding Lean declarations and the full pinned build passes.

## Verification record

TAPER-011 through TAPER-013 passed complete pinned Lean builds during PR #25 development and are now included in the successful main-branch full pinned build #181. TAPER-014 through TAPER-018 passed the full pinned workflows #183, #191, #198, and #66 as recorded above. The previous main-branch full pinned workflows #286–#288 verified TAPER-019–TAPER-021 and the moving time-dependent setup. The current development branch PR #26 adds TAPER-022–TAPER-023; full pinned Lean workflow [#493127](https://github.com/ifaac/From-0-to-Infinity-A-new-Cosmological-Model/actions/runs/49312766284) checked out source commit `0e916db059acd9dbd72e555c2521c9241fb395ce`, passed the placeholder/user-axiom scan, and completed `lake build`. The updated manuscript and verification PDF must still be rebuilt from this source before the PR is merged.

## Exact verification rule

A claim is called **Lean-verified** only when its exact theorem, hypotheses, and dependencies are included in the imported project, the forbidden-placeholder scan passes, and the full pinned project builds successfully. A failed or pending run never counts as verification.
