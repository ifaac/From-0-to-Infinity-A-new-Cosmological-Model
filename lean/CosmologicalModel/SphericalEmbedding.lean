import CosmologicalModel.Length

/-!
# Spherical Minkowski embedding induced by the curve's proper length

This module records the local coordinate-speed construction for a rotational
spacelike hypersurface in 3+1-dimensional Minkowski space. Its radial induced
metric is exactly the proper-length metric of the original curve. The global
primitive functions, endpoint integrability, weighted three-dimensional
volume classification, and global manifold questions are documented
analytically in DOC-0006 and remain separate formalization targets.
-/

namespace CosmologicalModel.SphericalEmbedding

open CosmologicalModel.Curve
open CosmologicalModel.Length

/-- The positive boost function used to keep the embedding inside the future light cone. -/
noncomputable def sphericalTimeSpeed (a x : ℝ) : ℝ := 1 / x + (a - 1) * x ^ 2

/-- Radial-coordinate speed of the spherical Minkowski embedding. -/
noncomputable def sphericalRadiusSpeed (a x : ℝ) : ℝ :=
  Real.sqrt (properLengthDensity a x ^ 2 + sphericalTimeSpeed a x ^ 2)

/-- The radial coefficient induced from Minkowski time and radius. -/
noncomputable def inducedRadialCoefficient (a x : ℝ) : ℝ :=
  sphericalRadiusSpeed a x ^ 2 - sphericalTimeSpeed a x ^ 2

/--
The Minkowski radial contribution of the embedding is exactly the square
of the original curve's proper-length density.
-/
theorem sphericalEmbedding_inducedRadialMetric (a x : ℝ) :
    inducedRadialCoefficient a x = properLengthDensity a x ^ 2 := by
  unfold inducedRadialCoefficient sphericalRadiusSpeed
  rw [Real.sq_sqrt (add_nonneg (sq_nonneg (properLengthDensity a x))
    (sq_nonneg (sphericalTimeSpeed a x)))]
  ring

/-- The chosen time-coordinate speed is positive on the common branch for a ≥ 1. -/
theorem sphericalTimeSpeed_pos {a x : ℝ}
    (ha : 1 ≤ a) (hx : 0 < x) :
    0 < sphericalTimeSpeed a x := by
  unfold sphericalTimeSpeed
  have hfirst : 0 < 1 / x := by positivity
  have hsecond : 0 ≤ (a - 1) * x ^ 2 :=
    mul_nonneg (by linarith) (sq_nonneg x)
  linarith

/-- The radial-coordinate speed is strictly positive on the common branch. -/
theorem sphericalRadiusSpeed_pos {a x : ℝ}
    (ha : 1 ≤ a) (hx : 0 < x) :
    0 < sphericalRadiusSpeed a x := by
  unfold sphericalRadiusSpeed
  apply Real.sqrt_pos.2
  have hq := sphericalTimeSpeed_pos ha hx
  nlinarith [sq_pos_of_pos hq]

end CosmologicalModel.SphericalEmbedding
