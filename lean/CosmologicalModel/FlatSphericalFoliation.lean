import CosmologicalModel.SphericalEmbedding

/-!
# Flat spherical foliation: the radial spacetime block

A time-dependent family of spherical meridians in 3+1-dimensional Minkowski
space is described in the radial plane by a map (t,x) ↦ (T(t,x), R(t,x)).
This module formalizes the exact pullback metric on the (t,x) block.

The determinant identity isolates the decisive condition for a regular
Lorentzian foliation: the radial Jacobian must be nonzero. This module does
not yet prove that the particular DOC-0006 family has a globally nonzero
Jacobian or that its slices form a global foliation.
-/

namespace CosmologicalModel.FlatSphericalFoliation

open CosmologicalModel.Length
open CosmologicalModel.SphericalEmbedding

/-- The Jacobian of the radial map (t,x) ↦ (T(t,x), R(t,x)). -/
def radialJacobian (Tt Tx Rt Rx : ℝ) : ℝ :=
  Tt * Rx - Tx * Rt

/-- The time-radial block of the Minkowski metric pulled back by (T,R). -/
def radialSpacetimeMetricMatrix
    (Tt Tx Rt Rx : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![ -Tt ^ 2 + Rt ^ 2, -Tt * Tx + Rt * Rx;
      -Tt * Tx + Rt * Rx, -Tx ^ 2 + Rx ^ 2 ]

/--
The determinant of the pulled-back time-radial metric is minus the square
of the Jacobian of the coordinate map.
-/
theorem radialSpacetimeMetricMatrix_det
    (Tt Tx Rt Rx : ℝ) :
    (radialSpacetimeMetricMatrix Tt Tx Rt Rx).det =
      -(radialJacobian Tt Tx Rt Rx) ^ 2 := by
  rw [Matrix.det_fin_two]
  simp [radialSpacetimeMetricMatrix, radialJacobian]
  ring

/--
The radial block is nondegenerate exactly when the radial coordinate
Jacobian is nonzero.
-/
theorem radialSpacetimeMetricMatrix_det_ne_zero_iff
    (Tt Tx Rt Rx : ℝ) :
    (radialSpacetimeMetricMatrix Tt Tx Rt Rx).det ≠ 0 ↔
      radialJacobian Tt Tx Rt Rx ≠ 0 := by
  rw [radialSpacetimeMetricMatrix_det]
  constructor
  · intro h hz
    apply h
    simp [hz]
  · intro h hz
    apply h
    nlinarith

/--
For the chosen spherical meridian speeds, the radial spatial coefficient
is exactly the original curve's squared proper-length density.
-/
theorem chosen_slice_radial_coefficient
    (a x : ℝ) :
    sphericalRadiusSpeed a x ^ 2 -
      sphericalTimeSpeed a x ^ 2 =
        properLengthDensity a x ^ 2 :=
  sphericalEmbedding_inducedRadialMetric a x

/--
If the coordinate Jacobian is nonzero, the pulled-back radial block has
negative determinant and therefore one positive and one negative direction.
-/
theorem radialSpacetimeMetricMatrix_det_neg
    {Tt Tx Rt Rx : ℝ}
    (hJ : radialJacobian Tt Tx Rt Rx ≠ 0) :
    (radialSpacetimeMetricMatrix Tt Tx Rt Rx).det < 0 := by
  rw [radialSpacetimeMetricMatrix_det]
  have hsq : 0 < (radialJacobian Tt Tx Rt Rx) ^ 2 :=
    sq_pos_of_ne_zero hJ
  linarith

end CosmologicalModel.FlatSphericalFoliation
