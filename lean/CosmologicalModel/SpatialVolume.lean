import CosmologicalModel.Length

/-!
# LEGACY: Superseded torus-based spatial-volume candidate

This legacy module is retained only as a historical torus-based alternative and is not imported by the active model aggregate. The active model uses the spherical Minkowski embedding instead. The original torus module starts a deliberately limited geometric extension of the curve.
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


/-!
## Coordinate metric and determinant

On the product coordinate chart with one radial coordinate and two torus
coordinates, the candidate metric is diagonal:
  diag(σ_a(x)^2, a - 1, a - 1).
The following declarations formalize this matrix, its determinant, its
positive-definiteness for a > 1, and its degeneracy at a = 1. They do not yet
formalize the global manifold atlas or the associated measure on the torus.
-/

/-- Diagonal coefficients of the candidate spatial metric in product coordinates. -/
noncomputable def spatialMetricDiagonal (a x : ℝ) : Fin 3 → ℝ :=
  fun i => if i = 0 then properLengthDensity a x ^ 2 else a - 1

/-- Coordinate matrix of the candidate metric: radial direction plus two flat torus directions. -/
noncomputable def spatialMetricMatrix (a x : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.diagonal (spatialMetricDiagonal a x)

/-- The determinant of the coordinate metric is the radial coefficient times the two transverse coefficients. -/
theorem spatialMetricMatrix_det (a x : ℝ) :
    (spatialMetricMatrix a x).det =
      properLengthDensity a x ^ 2 * (a - 1) ^ 2 := by
  unfold spatialMetricMatrix
  rw [Matrix.det_diagonal, Fin.prod_univ_three]
  simp [spatialMetricDiagonal]
  <;> ring

/-- On the interior branch for a > 1, the candidate coordinate metric is positive definite. -/
theorem spatialMetricMatrix_posDef {a x : ℝ}
    (ha : 1 < a) (hu : 1 < u a x) :
    (spatialMetricMatrix a x).PosDef := by
  apply Matrix.PosDef.diagonal
  intro i
  by_cases hi : i = 0
  · simp [spatialMetricDiagonal, hi]
    have hσ : 0 < properLengthDensity a x :=
      lt_trans (Real.sqrt_pos.2 (by linarith)) (properLengthDensity_gt_const ha hu)
    exact sq_pos_of_pos hσ
  · simp [spatialMetricDiagonal, hi]
    linarith

/-- At a = 1 the candidate coordinate metric is positive semidefinite. -/
theorem spatialMetricMatrix_one_posSemidef (x : ℝ) :
    (spatialMetricMatrix 1 x).PosSemidef := by
  apply Matrix.PosSemidef.diagonal
  intro i
  by_cases hi : i = 0
  · simp [spatialMetricDiagonal, hi]
    exact sq_nonneg _
  · simp [spatialMetricDiagonal, hi]

/-- At a = 1 the coordinate metric has zero determinant, so it is degenerate. -/
theorem spatialMetricMatrix_one_det_eq_zero (x : ℝ) :
    (spatialMetricMatrix 1 x).det = 0 := by
  rw [spatialMetricMatrix_det]
  simp

/-- The determinant-derived volume density of the coordinate metric. -/
noncomputable def spatialMetricVolumeDensity (a x : ℝ) : ℝ :=
  Real.sqrt (spatialMetricMatrix a x).det

/-- For a ≥ 1, the determinant-derived density equals the candidate formula (a - 1) sigma_a(x). -/
theorem spatialMetricVolumeDensity_eq_spatialVolumeDensity {a x : ℝ}
    (ha : 1 ≤ a) :
    spatialMetricVolumeDensity a x = spatialVolumeDensity a x := by
  unfold spatialMetricVolumeDensity spatialVolumeDensity
  rw [spatialMetricMatrix_det]
  have hσ : 0 ≤ properLengthDensity a x := Real.sqrt_nonneg _
  have ha' : 0 ≤ a - 1 := by linarith
  have hsq :
      properLengthDensity a x ^ 2 * (a - 1) ^ 2 =
        ((a - 1) * properLengthDensity a x) ^ 2 := by ring
  rw [hsq, Real.sqrt_sq_eq_abs, abs_of_nonneg (mul_nonneg ha' hσ)]

/-!
## Improper spatial-volume integral on the common branch

We use the fixed radial branch x > 1 for every a ≥ 1. It is the entire
positive branch at a = 1 and is contained in the curve's interior domain
for every a > 1. The coordinate torus contributes only its fixed finite
area factor, so it is omitted from these one-dimensional integral statements.
-/

/-- Finite-cutoff spatial volume in the coordinate chart, without the constant torus area. -/
noncomputable def truncatedSpatialVolume (a R : ℝ) : ℝ :=
  ∫ x in (1 : ℝ)..R, spatialVolumeDensity a x

/-- Every finite-cutoff spatial volume vanishes at the initial parameter a = 1. -/
theorem truncatedSpatialVolume_one_eq_zero (R : ℝ) :
    truncatedSpatialVolume 1 R = 0 := by
  simp [truncatedSpatialVolume, spatialVolumeDensity]

/-- A finite-cutoff comparison with the positive constant spatial density. -/
theorem spatialVolume_integral_lower_bound {a R : ℝ}
    (ha : 1 < a) (h1R : 1 ≤ R)
    (hdom : ∀ x ∈ Set.Icc (1 : ℝ) R, 1 < u a x)
    (hInt : IntervalIntegrable (spatialVolumeDensity a) MeasureTheory.volume 1 R) :
    ((a - 1) * Real.sqrt (a - 1)) * (R - 1) ≤
      ∫ x in (1 : ℝ)..R, spatialVolumeDensity a x := by
  calc
    ((a - 1) * Real.sqrt (a - 1)) * (R - 1) =
        ∫ x in (1 : ℝ)..R, (a - 1) * Real.sqrt (a - 1) := by
          simp [mul_comm]
          ring
    _ ≤ ∫ x in (1 : ℝ)..R, spatialVolumeDensity a x :=
      intervalIntegral.integral_mono_on h1R intervalIntegrable_const hInt
        (fun x hx => le_of_lt (spatialVolumeDensity_gt_const ha (hdom x hx)))

/--
For every a > 1, the truncated spatial-volume integral over x > 1 tends
to positive infinity. The proof uses the pointwise lower bound and
continuity on every compact subinterval; it does not assume integrability
of the full improper integral.
-/
theorem truncatedSpatialVolume_tendsto_atTop {a : ℝ}
    (ha : 1 < a) :
    Filter.Tendsto (truncatedSpatialVolume a) Filter.atTop Filter.atTop := by
  let c : ℝ := (a - 1) * Real.sqrt (a - 1)
  have hc : 0 < c := by
    dsimp [c]
    exact mul_pos (by linarith) (Real.sqrt_pos.2 (by linarith))
  refine Filter.tendsto_atTop.2 ?_
  intro b
  refine Filter.eventually_atTop.2
    ⟨1 + (|b| + 1) / c, ?_⟩
  intro R hR
  have h1R : 1 ≤ R := by
    have hnonneg : 0 ≤ (|b| + 1) / c :=
      div_nonneg (by positivity) hc.le
    linarith
  have hdom : ∀ x ∈ Set.Icc (1 : ℝ) R, 1 < u a x := by
    intro x hx
    rcases hx with ⟨hx1, hxR⟩
    have hx2 : 1 ≤ x ^ 2 := by
      nlinarith [sq_nonneg (x - 1)]
    have ha0 : 0 < a := by linarith
    have hmul : a ≤ a * x ^ 2 := by
      nlinarith [mul_nonneg (le_of_lt ha0) (sub_nonneg.mpr hx2)]
    change 1 < a * x ^ 2
    exact lt_of_lt_of_le ha hmul
  have hcont := spatialVolumeDensity_continuousOn
    (a := a) (x₀ := 1) (R := R) hdom
  have hInt : IntervalIntegrable
      (spatialVolumeDensity a) MeasureTheory.volume 1 R :=
    ContinuousOn.intervalIntegrable_of_Icc h1R hcont
  have hcomp := spatialVolume_integral_lower_bound ha h1R hdom hInt
  have hcomp' :
      c * (R - 1) ≤ ∫ x in (1 : ℝ)..R, spatialVolumeDensity a x := by
    simpa [c] using hcomp
  have hquot : (|b| + 1) / c ≤ R - 1 := by
    linarith
  have hscale : b + 1 ≤ c * (R - 1) := by
    have hmul := (div_le_iff₀ hc).1 hquot
    calc
      b + 1 ≤ |b| + 1 := by linarith [le_abs_self b]
      _ ≤ (R - 1) * c := hmul
      _ = c * (R - 1) := by ring
  have hstrict : b <
      c * (R - 1) := by linarith
  have hcutoff := (le_of_lt hstrict).trans hcomp'
  simpa [truncatedSpatialVolume] using hcutoff


/-!
## A time parameter and the fixed torus area

Set a(t) = 1 + t. The two-torus has angular coordinates of period 2*pi,
so its coordinate area is 4*pi^2. The full coordinate volume on a finite
radial cutoff is this fixed area times the radial integral above.
-/

/-- The time-dependent curve parameter, with the critical value at t = 0. -/
def parameterAtTime (t : ℝ) : ℝ := 1 + t

/-- The spatial metric matrix at time t. -/
noncomputable def spatialMetricAtTime (t x : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  spatialMetricMatrix (parameterAtTime t) x

/-- For every positive time and every point x > 1, the spatial metric is positive definite. -/
theorem spatialMetricAtTime_posDef {t x : ℝ}
    (ht : 0 < t) (hx : 1 < x) :
    (spatialMetricAtTime t x).PosDef := by
  have ha : 1 < parameterAtTime t := by
    simp [parameterAtTime]
    linarith
  have hx2 : 1 < x ^ 2 := by nlinarith [sq_nonneg (x - 1)]
  have ha0 : 0 < parameterAtTime t := by linarith
  have hmul : parameterAtTime t ≤ parameterAtTime t * x ^ 2 := by
    nlinarith [mul_nonneg (le_of_lt ha0) (sub_nonneg.mpr hx2.le)]
  have hu : 1 < u (parameterAtTime t) x := by
    change 1 < parameterAtTime t * x ^ 2
    exact lt_of_lt_of_le ha hmul
  exact spatialMetricMatrix_posDef ha hu

/-- At time zero, the spatial metric is degenerate on every radial coordinate point. -/
theorem spatialMetricAtTime_zero_det_eq_zero (x : ℝ) :
    (spatialMetricAtTime 0 x).det = 0 := by
  simpa [spatialMetricAtTime, parameterAtTime] using
    spatialMetricMatrix_one_det_eq_zero x

/-- The coordinate area of the flat two-torus with both angles of period 2*pi. -/
noncomputable def torusCoordinateArea : ℝ := 4 * Real.pi ^ 2

/-- The torus coordinate area is finite and strictly positive. -/
theorem torusCoordinateArea_pos : 0 < torusCoordinateArea := by
  unfold torusCoordinateArea
  positivity

/-- Three-dimensional coordinate volume on a finite radial cutoff. -/
noncomputable def truncatedSpatialVolumeAtTime (t R : ℝ) : ℝ :=
  torusCoordinateArea * truncatedSpatialVolume (parameterAtTime t) R

/-- The finite-cutoff three-dimensional coordinate volume is zero at the initial time. -/
theorem truncatedSpatialVolumeAtTime_zero (R : ℝ) :
    truncatedSpatialVolumeAtTime 0 R = 0 := by
  simp [truncatedSpatialVolumeAtTime, parameterAtTime,
    truncatedSpatialVolume_one_eq_zero]

/--
For every positive time, the three-dimensional coordinate volumes on finite
radial cutoffs tend to positive infinity as the cutoff tends to infinity.
This is the precise improper-volume statement for the candidate spatial
metric; the global manifold and spacetime field equations remain separate.
-/
theorem truncatedSpatialVolumeAtTime_tendsto_atTop {t : ℝ}
    (ht : 0 < t) :
    Filter.Tendsto (truncatedSpatialVolumeAtTime t) Filter.atTop Filter.atTop := by
  unfold truncatedSpatialVolumeAtTime
  apply Filter.Tendsto.const_mul_atTop torusCoordinateArea_pos
  apply truncatedSpatialVolume_tendsto_atTop
  simp [parameterAtTime]
  linarith

end CosmologicalModel.SpatialVolume
