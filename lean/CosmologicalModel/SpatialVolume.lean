import CosmologicalModel.Length

/-!
# Candidate three-dimensional spatial-volume density

This module starts a deliberately limited geometric extension of the curve.
It takes the curve's proper-length direction and pairs it with a flat
two-torus whose squared scale is a - 1. The resulting diagonal spatial
metric has formal volume density (a - 1) times the curve's proper-length
density (up to the constant coordinate area of the torus).

At a = 1 the torus directions collapse and this candidate metric is
degenerate; its determinant density vanishes. For a > 1 the density has a
strict positive lower bound on the common branch x > 1. The full
three-dimensional manifold/metric construction and the improper volume
integral are separate theorems and are not claimed in this initial module.

This ansatz is a spatial-geometric construction only. It is not asserted to
extend to a regular Lorentzian spacetime or to satisfy Einstein's equations.
-/

namespace CosmologicalModel.SpatialVolume

open CosmologicalModel.Curve
open CosmologicalModel.Length

/-- The candidate spatial volume density, omitting the fixed torus coordinate
area factor (4*pi^2). -/
noncomputable def spatialVolumeDensity (a x : ℝ) : ℝ :=
  (a - 1) * properLengthDensity a x

/-- At the initial parameter, the candidate volume density vanishes. -/
theorem spatialVolumeDensity_one_eq_zero (x : ℝ) :
    spatialVolumeDensity 1 x = 0 := by
  simp [spatialVolumeDensity]

/--
For a > 1, the candidate spatial density is bounded below by the positive
constant (a - 1)^(3/2) on the common branch x > 1/sqrt(a).
-/
theorem spatialVolumeDensity_gt_const {a x : ℝ}
    (ha : 1 < a) (hu : 1 < u a x) :
    (a - 1) * Real.sqrt (a - 1) < spatialVolumeDensity a x := by
  rw [spatialVolumeDensity]
  exact mul_lt_mul_of_pos_left
    (properLengthDensity_gt_const ha hu) (by linarith)

/--
The candidate density is continuous on every compact interval contained
strictly inside the curve's domain.
-/
theorem spatialVolumeDensity_continuousOn {a x₀ R : ℝ}
    (hdom : ∀ x ∈ Set.Icc x₀ R, 1 < u a x) :
    ContinuousOn (spatialVolumeDensity a) (Set.Icc x₀ R) := by
  change ContinuousOn
    (fun x : ℝ => (a - 1) * properLengthDensity a x) (Set.Icc x₀ R)
  exact continuousOn_const.mul (properLengthDensity_continuousOn hdom)

end CosmologicalModel.SpatialVolume
