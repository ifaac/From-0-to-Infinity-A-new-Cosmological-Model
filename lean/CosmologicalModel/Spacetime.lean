import CosmologicalModel.SpatialVolume

/-!
# LEGACY: Superseded torus-based four-dimensional coordinate metric

This legacy module records a torus-based synchronous-time extension and is not imported by the active model aggregate. It is retained for historical comparison only. The active spatial construction is the spherical Minkowski embedding. It formalizes only the local coordinate matrix, its
determinant, and its diagonal Lorentzian sign pattern for positive time.
It does not calculate the connection, curvature, Einstein tensor, or a
stress-energy tensor.
-/

namespace CosmologicalModel.Spacetime

open CosmologicalModel.Curve
open CosmologicalModel.Length
open CosmologicalModel.SpatialVolume

/-- The diagonal coefficients of the candidate spacetime metric. -/
noncomputable def spacetimeMetricDiagonal (t x : ℝ) : Fin 4 → ℝ :=
  fun i =>
    if i = 0 then -1
    else if i = 1 then properLengthDensity (parameterAtTime t) x ^ 2
    else t

/-- The candidate spacetime metric matrix in time, radial, and two angular coordinates. -/
noncomputable def spacetimeMetricMatrix (t x : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal (spacetimeMetricDiagonal t x)

/-- The determinant of the diagonal spacetime metric. -/
theorem spacetimeMetricMatrix_det (t x : ℝ) :
    (spacetimeMetricMatrix t x).det =
      -(properLengthDensity (parameterAtTime t) x ^ 2 * t ^ 2) := by
  unfold spacetimeMetricMatrix
  rw [Matrix.det_diagonal, Fin.prod_univ_succ]
  simp [spacetimeMetricDiagonal, Fin.prod_univ_three]
  <;> ring

/--
For positive time on the common branch, the diagonal contains exactly one
negative entry (the time direction) and three positive entries (the spatial
directions). This is the coordinate sign pattern of Lorentzian signature.
-/
theorem spacetimeMetricMatrix_sign_pattern {t x : ℝ}
    (ht : 0 < t) (hx : 1 < x) :
    spacetimeMetricDiagonal t x 0 < 0 ∧
      ∀ i : Fin 4, i ≠ 0 → 0 < spacetimeMetricDiagonal t x i := by
  constructor
  · simp [spacetimeMetricDiagonal]
  · intro i hi
    fin_cases i
    · contradiction
    · simp [spacetimeMetricDiagonal]
      have ha : 1 < parameterAtTime t := by
        simp [parameterAtTime]
        linarith
      have hx2 : 1 < x ^ 2 := by nlinarith [sq_nonneg (x - 1)]
      have hu : 1 < u (parameterAtTime t) x := by
        change 1 < (1 + t) * x ^ 2
        nlinarith [ht, hx2]
      have hbase : 0 < Real.sqrt (parameterAtTime t - 1) := by
        apply Real.sqrt_pos.2
        simp [parameterAtTime]
        linarith
      have hσ : 0 < properLengthDensity (parameterAtTime t) x :=
        lt_trans hbase (properLengthDensity_gt_const ha hu)
      exact sq_pos_of_pos hσ
    · simp [spacetimeMetricDiagonal]
      exact ht
    · simp [spacetimeMetricDiagonal]
      exact ht

/-- The candidate spacetime matrix is nondegenerate at every positive time on x > 1. -/
theorem spacetimeMetricMatrix_det_ne_zero {t x : ℝ}
    (ht : 0 < t) (hx : 1 < x) :
    (spacetimeMetricMatrix t x).det ≠ 0 := by
  rw [spacetimeMetricMatrix_det]
  have hsign := spacetimeMetricMatrix_sign_pattern ht hx
  have hrad : 0 < properLengthDensity (parameterAtTime t) x ^ 2 := by
    have h := hsign.2 1 (by decide)
    simpa [spacetimeMetricDiagonal] using h
  have htime : 0 < t ^ 2 := sq_pos_of_pos ht
  have hprod :
      0 < properLengthDensity (parameterAtTime t) x ^ 2 * t ^ 2 :=
    mul_pos hrad htime
  intro hzero
  linarith

/-- At time zero, the candidate spacetime matrix is degenerate. -/
theorem spacetimeMetricMatrix_zero_det_eq_zero (x : ℝ) :
    (spacetimeMetricMatrix 0 x).det = 0 := by
  rw [spacetimeMetricMatrix_det]
  simp [parameterAtTime]

/-- At positive time the matrix is symmetric, as every diagonal matrix is. -/
theorem spacetimeMetricMatrix_isSymm (t x : ℝ) :
    (spacetimeMetricMatrix t x).IsSymm := by
  simp [spacetimeMetricMatrix, Matrix.IsSymm]

end CosmologicalModel.Spacetime
