import CosmologicalModel.SphericalEmbedding

/-!
# Flat spherical foliation: the radial spacetime block

A time-dependent family of spherical meridians in 3+1-dimensional Minkowski
space is described in the radial plane by a map (t,x) ↦ (T(t,x), R(t,x)).
This module formalizes the exact pullback metric on the (t,x) block.

The determinant identity isolates the decisive condition for a regular
Lorentzian foliation: the radial Jacobian must be nonzero. This module does
not yet prove that the particular dimensionless curve-generated family has
a globally nonzero Jacobian or that its slices form a global foliation.
-/

namespace CosmologicalModel.FlatSphericalFoliation

open CosmologicalModel.Curve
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


/-!
## A fixed-domain reparameterization by u = a*x^2

The original curve has a moving lower x-endpoint. The dimensionless variable
u = a*x^2 puts every slice on the common domain u > 1. In this coordinate,
the original curve is
  x_a(u) = sqrt(u/a),   y(u) = sqrt(u - 1/u).
Its meridian proper-length density per du is the square root of
(y'(u)^2 - x_a'(u)^2), recorded below in a positive decomposition.
-/

/-- The square of the original meridian proper-length density after u = a*x^2. -/
noncomputable def meridianDensitySq (a u : ℝ) : ℝ :=
  (1 - 1 / a) / (4 * u) +
    (3 * u ^ 2 + 1) / (4 * u ^ 3 * (u ^ 2 - 1))

/-- The ambient Minkowski-time speed in the dimensionless radial coordinate. -/
noncomputable def foliationTimeSpeed (u : ℝ) : ℝ := 1 / u

/-- The ambient Minkowski-radius speed chosen to preserve the meridian length. -/
noncomputable def foliationRadiusSpeed (a u : ℝ) : ℝ :=
  Real.sqrt (meridianDensitySq a u + foliationTimeSpeed u ^ 2)

/-- The Minkowski-time coordinate; it is strictly increasing on u > 0. -/
noncomputable def foliationTimeCoordinate (u : ℝ) : ℝ := Real.log u

/-- The spherical radius primitive, normalized to vanish at the common apex u = 1. -/
noncomputable def foliationRadiusPrimitive (a u : ℝ) : ℝ :=
  ∫ z in (1 : ℝ)..u, foliationRadiusSpeed a z

/-- The reparameterized meridian density is strictly positive for a ≥ 1 and u > 1. -/
theorem meridianDensitySq_pos {a u : ℝ}
    (ha : 1 ≤ a) (hu : 1 < u) :
    0 < meridianDensitySq a u := by
  have ha0 : 0 < a := by linarith
  have hu0 : 0 < u := by linarith
  have hfirst : 0 ≤ (1 - 1 / a) / (4 * u) := by
    apply div_nonneg
    · have hle : 1 / a ≤ 1 :=
        (div_le_iff₀ ha0).2 (by linarith)
      linarith
    · positivity
  have hu2 : 0 < u ^ 2 - 1 := by nlinarith
  have hsecond : 0 <
      (3 * u ^ 2 + 1) / (4 * u ^ 3 * (u ^ 2 - 1)) := by
    apply div_pos
    · positivity
    · positivity
  unfold meridianDensitySq
  exact add_pos_of_nonneg_of_pos hfirst hsecond

/--
The dimensionless meridian density is exactly the original curve's
proper-length density after the coordinate change u = a*x^2:
  lambda(a,u)^2 = sigma_a(x)^2 / (4*a*u).
-/
theorem meridianDensitySq_eq_original
    {a x : ℝ} (ha : 1 ≤ a) (hu : 1 < u a x) :
    meridianDensitySq a (u a x) =
      properLengthDensity a x ^ 2 / (4 * a * (u a x)) := by
  have ha0 : 0 < a := by linarith
  have hz0 : 0 < u a x := by linarith
  have hz2 : 0 < (u a x) ^ 2 - 1 := by nlinarith
  have hden : 0 < (u a x) ^ 2 * ((u a x) ^ 2 - 1) := by positivity
  have hrad : 0 < curveDerivative a x ^ 2 - 1 := by
    rw [curveDerivative_sq ha0 hu]
    exact sub_pos.mpr (slopeSq_gt_one ha hu)
  have hproper :
      properLengthDensity a x ^ 2 = slopeSq a (u a x) - 1 := by
    unfold properLengthDensity
    rw [Real.sq_sqrt (le_of_lt hrad)]
    rw [curveDerivative_sq ha0 hu]
  have hslope := slopeSq_sub_one a (u a x) (ne_of_gt hden)
  rw [meridianDensitySq_eq_expanded a (u a x) ha0 hu]
  rw [hproper, hslope]
  field_simp [ne_of_gt ha0, ne_of_gt hz0, ne_of_gt hz2]
  unfold slopeNumerator
  <;> ring
where
  meridianDensitySq_eq_expanded (a : ℝ) (u : ℝ)
      (ha : 0 < a) (hu : 1 < u) :
      meridianDensitySq a u =
        ((a - 1) * u ^ 4 + (2 * a + 1) * u ^ 2 + a) /
          (4 * a * u ^ 3 * (u ^ 2 - 1)) := by
    have hu0 : 0 < u := by linarith
    have hu2 : 0 < u ^ 2 - 1 := by nlinarith
    unfold meridianDensitySq
    field_simp [ne_of_gt ha, ne_of_gt hu0, ne_of_gt hu2]
    <;> ring

/-- The reparameterized meridian density squared increases strictly with a. -/
theorem meridianDensitySq_strictMono_parameter
    {a₁ a₂ u : ℝ} (ha₁ : 1 ≤ a₁) (ha₂ : a₁ < a₂) (hu : 1 < u) :
    meridianDensitySq a₁ u < meridianDensitySq a₂ u := by
  have ha₁0 : 0 < a₁ := by linarith
  have ha₂0 : 0 < a₂ := by linarith
  have hu0 : 0 < u := by linarith
  have hd₁ : 0 < 4 * u := by positivity
  have hd₂ : 0 < 4 * u := by positivity
  have hinv : 1 / a₂ < 1 / a₁ := by
    apply (div_lt_div_iff₀ ha₂0 ha₁0).2
    nlinarith
  have hfirst :
      (1 - 1 / a₁) / (4 * u) <
        (1 - 1 / a₂) / (4 * u) := by
    apply (div_lt_div_iff₀ hd₁ hd₂).2
    nlinarith
  unfold meridianDensitySq
  nlinarith [hfirst]

/-- The chosen Minkowski-time speed is positive on the common radial domain. -/
theorem foliationTimeSpeed_pos {u : ℝ} (hu : 1 < u) :
    0 < foliationTimeSpeed u := by
  unfold foliationTimeSpeed
  positivity

/-- The chosen Minkowski-radius speed is positive for a ≥ 1 and u > 1. -/
theorem foliationRadiusSpeed_pos {a u : ℝ}
    (ha : 1 ≤ a) (hu : 1 < u) :
    0 < foliationRadiusSpeed a u := by
  unfold foliationRadiusSpeed
  apply Real.sqrt_pos.2
  have hm := meridianDensitySq_pos ha hu
  have hq : 0 ≤ foliationTimeSpeed u ^ 2 := sq_nonneg _
  exact add_pos_of_pos_of_nonneg hm hq

/--
The induced radial coefficient of each spherical slice is exactly the
reparameterized original proper-length density.
-/
theorem foliationSlice_radial_identity {a u : ℝ}
    (ha : 1 ≤ a) (hu : 1 < u) :
    foliationRadiusSpeed a u ^ 2 -
      foliationTimeSpeed u ^ 2 = meridianDensitySq a u := by
  unfold foliationRadiusSpeed
  have hrad :
      0 ≤ meridianDensitySq a u + foliationTimeSpeed u ^ 2 :=
    le_of_lt (add_pos_of_pos_of_nonneg
      (meridianDensitySq_pos ha hu) (sq_nonneg _))
  rw [Real.sq_sqrt hrad]
  ring

/-- The ambient Minkowski-time coordinate has the prescribed derivative. -/
theorem foliationTimeCoordinate_hasDerivAt {u : ℝ} (hu : 0 < u) :
    HasDerivAt foliationTimeCoordinate (1 / u) u := by
  unfold foliationTimeCoordinate
  simpa [one_div] using Real.hasDerivAt_log hu.ne'

/-- The radius-speed profile is strictly increasing with the slice parameter. -/
theorem foliationRadiusSpeed_strictMono_parameter
    {a₁ a₂ u : ℝ} (ha₁ : 1 ≤ a₁) (ha₂ : a₁ < a₂) (hu : 1 < u) :
    foliationRadiusSpeed a₁ u < foliationRadiusSpeed a₂ u := by
  unfold foliationRadiusSpeed
  apply Real.sqrt_lt_sqrt
  · exact le_of_lt (add_pos_of_pos_of_nonneg
      (meridianDensitySq_pos ha₁ hu) (sq_nonneg _))
  · have h := meridianDensitySq_strictMono_parameter ha₁ ha₂ hu
    linarith



/-!
## Smooth radial coordinate at the spherical centre

Use w = sqrt(a*x^2 - 1), so u = 1 + w^2 and
x = sqrt((1+w^2)/a). Unlike u itself, w resolves the lower endpoint:
the original meridian density per dw has a finite positive limit at w = 0.

The following density is the continuous extension to w = 0 of
sigma_a(x(w))^2 * (dx/dw)^2.
-/

/-- The square of the original meridian proper-length density in the w-coordinate. -/
noncomputable def sphericalMeridianDensitySq (a w : ℝ) : ℝ :=
  ((a - 1) * w ^ 2) / (a * (1 + w ^ 2)) +
    (3 * (1 + w ^ 2) ^ 2 + 1) /
      ((1 + w ^ 2) ^ 3 * (2 + w ^ 2))

/-- The smooth meridian density squared is strictly positive for a ≥ 1. -/
theorem sphericalMeridianDensitySq_pos {a w : ℝ}
    (ha : 1 ≤ a) :
    0 < sphericalMeridianDensitySq a w := by
  have ha0 : 0 < a := by linarith
  have hden1 : 0 < a * (1 + w ^ 2) := by positivity
  have hden2 : 0 < (1 + w ^ 2) ^ 3 * (2 + w ^ 2) := by positivity
  have hnum2 : 0 < 3 * (1 + w ^ 2) ^ 2 + 1 := by positivity
  have hfirst : 0 ≤ ((a - 1) * w ^ 2) / (a * (1 + w ^ 2)) :=
    div_nonneg (mul_nonneg (by linarith) (sq_nonneg _)) hden1.le
  have hsecond :
      0 < (3 * (1 + w ^ 2) ^ 2 + 1) /
        ((1 + w ^ 2) ^ 3 * (2 + w ^ 2)) :=
    div_pos hnum2 hden2
  unfold sphericalMeridianDensitySq
  exact add_pos_of_nonneg_of_pos hfirst hsecond

/-- The ambient Minkowski time is the curve parameter shifted by one. -/
noncomputable def sphericalFoliationTime (a : ℝ) : ℝ := a - 1

/-- The spherical radial speed is the original meridian proper-length density in w. -/
noncomputable def sphericalFoliationRadiusSpeed (a w : ℝ) : ℝ :=
  Real.sqrt (sphericalMeridianDensitySq a w)

/-- The radius primitive, normalized to vanish at the common centre w = 0. -/
noncomputable def sphericalFoliationRadius (a w : ℝ) : ℝ :=
  ∫ z in (0 : ℝ)..w, sphericalFoliationRadiusSpeed a z

/-- The spherical radius speed is strictly positive for every a ≥ 1. -/
theorem sphericalFoliationRadiusSpeed_pos {a w : ℝ}
    (ha : 1 ≤ a) :
    0 < sphericalFoliationRadiusSpeed a w := by
  unfold sphericalFoliationRadiusSpeed
  exact Real.sqrt_pos.2 (sphericalMeridianDensitySq_pos (a := a) (w := w) ha)

/-- The squared radial speed is exactly the original curve's meridian density squared. -/
theorem sphericalFoliationSlice_radial_identity {a w : ℝ}
    (ha : 1 ≤ a) :
    sphericalFoliationRadiusSpeed a w ^ 2 =
      sphericalMeridianDensitySq a w := by
  unfold sphericalFoliationRadiusSpeed
  exact Real.sq_sqrt
    (le_of_lt (sphericalMeridianDensitySq_pos (a := a) (w := w) ha))

/-- The Minkowski time coordinate has unit derivative with respect to the slice label. -/
theorem sphericalFoliationTime_hasDerivAt (a : ℝ) :
    HasDerivAt sphericalFoliationTime 1 a := by
  unfold sphericalFoliationTime
  simpa using (hasDerivAt_id a).sub_const 1

/-- The radial speed is continuous as a function of w for each a ≥ 1. -/
theorem sphericalFoliationRadiusSpeed_continuous {a : ℝ}
    (ha : 1 ≤ a) :
    Continuous (sphericalFoliationRadiusSpeed a) := by
  have hbase : Continuous (fun w : ℝ => 1 + w ^ 2) :=
    continuous_const.add (continuous_id.pow 2)
  have htwo : Continuous (fun w : ℝ => 2 + w ^ 2) :=
    continuous_const.add (continuous_id.pow 2)
  have hden1 : ∀ w : ℝ, a * (1 + w ^ 2) ≠ 0 := by
    intro w
    have ha0 : 0 < a := by linarith
    positivity
  have hden2 : ∀ w : ℝ,
      (1 + w ^ 2) ^ 3 * (2 + w ^ 2) ≠ 0 := by
    intro w
    positivity
  have hterm1 : Continuous
      (fun w : ℝ => ((a - 1) * w ^ 2) / (a * (1 + w ^ 2))) := by
    exact (continuous_const.mul (continuous_id.pow 2)).div
      (continuous_const.mul hbase) hden1
  have hnum2 : Continuous (fun w : ℝ => 3 * (1 + w ^ 2) ^ 2 + 1) := by
    change Continuous (fun w : ℝ => 3 * (1 + w ^ 2) ^ 2 + 1)
    exact (continuous_const.mul (hbase.pow 2)).add continuous_const
  have hden2cont : Continuous
      (fun w : ℝ => (1 + w ^ 2) ^ 3 * (2 + w ^ 2)) := by
    change Continuous (fun w : ℝ => (1 + w ^ 2) ^ 3 * (2 + w ^ 2))
    exact (hbase.pow 3).mul htwo
  have hterm2 : Continuous
      (fun w : ℝ =>
        (3 * (1 + w ^ 2) ^ 2 + 1) /
          ((1 + w ^ 2) ^ 3 * (2 + w ^ 2))) := by
    exact hnum2.div hden2cont hden2
  have hsum : Continuous (sphericalMeridianDensitySq a) := by
    change Continuous (fun w : ℝ =>
      ((a - 1) * w ^ 2) / (a * (1 + w ^ 2)) +
        (3 * (1 + w ^ 2) ^ 2 + 1) /
          ((1 + w ^ 2) ^ 3 * (2 + w ^ 2)))
    exact hterm1.add hterm2
  unfold sphericalFoliationRadiusSpeed
  exact Real.continuous_sqrt.comp hsum

/-- The radius primitive differentiates to the meridian proper-length density. -/
theorem sphericalFoliationRadius_hasDerivAt {a w : ℝ}
    (ha : 1 ≤ a) :
    HasDerivAt (sphericalFoliationRadius a)
      (sphericalFoliationRadiusSpeed a w) w := by
  have hcont := sphericalFoliationRadiusSpeed_continuous (a := a) ha
  unfold sphericalFoliationRadius
  exact intervalIntegral.integral_hasDerivAt_right
    (hcont.intervalIntegrable (0 : ℝ) w)
    hcont.aestronglyMeasurable.stronglyMeasurableAtFilter
    hcont.continuousAt

/--
For the Minkowski map with T(a,w) = a-1 and radial coordinate R(a,w),
the radial coordinate Jacobian is just the positive meridian radius speed.
The time-coordinate derivative in the w direction is zero.
-/
theorem sphericalFoliationRadialJacobian_eq_radiusSpeed
    (Rt a w : ℝ) :
    radialJacobian 1 0 Rt (sphericalFoliationRadiusSpeed a w) =
      sphericalFoliationRadiusSpeed a w := by
  simp [radialJacobian]

/-- The radial coordinate Jacobian is strictly positive on every slice a ≥ 1. -/
theorem sphericalFoliationRadialJacobian_pos {a w : ℝ}
    (ha : 1 ≤ a) :
    0 < radialJacobian 1 0 0
      (sphericalFoliationRadiusSpeed a w) := by
  rw [sphericalFoliationRadialJacobian_eq_radiusSpeed]
  exact sphericalFoliationRadiusSpeed_pos ha

/-- The time-radial pullback block is nondegenerate and Lorentzian on every slice. -/
theorem sphericalFoliationRadialMetric_det_neg {a w Rt : ℝ}
    (ha : 1 ≤ a) :
    (radialSpacetimeMetricMatrix 1 0 Rt
      (sphericalFoliationRadiusSpeed a w)).det < 0 := by
  apply radialSpacetimeMetricMatrix_det_neg
  rw [radialJacobian]
  simpa using
    ne_of_gt (sphericalFoliationRadiusSpeed_pos (a := a) (w := w) ha)



/-!
## Global radial lower bound above the critical parameter

The first term in the meridian density supplies a uniform positive lower
bound for w ≥ 1. On 0 ≤ w ≤ 1, the second term is at least 1/2.
Together these estimates give a positive lower bound on the entire
half-line whenever a > 1.
-/

/-- For every positive-time parameter, the squared meridian density has a
uniform positive lower bound on the whole radial half-line. -/
theorem sphericalMeridianDensitySq_ge_parameter_bound
    {a w : ℝ} (ha : 1 < a) (hw : 0 ≤ w) :
    (a - 1) / (2 * a) ≤ sphericalMeridianDensitySq a w := by
  have ha0 : 0 < a := by linarith
  have hfirst_nonneg :
      0 ≤ ((a - 1) * w ^ 2) / (a * (1 + w ^ 2)) := by
    positivity
  have hsecond_nonneg :
      0 ≤ (3 * (1 + w ^ 2) ^ 2 + 1) /
        ((1 + w ^ 2) ^ 3 * (2 + w ^ 2)) := by
    positivity
  by_cases hw1 : 1 ≤ w
  · have hratio : (1 / 2 : ℝ) ≤ w ^ 2 / (1 + w ^ 2) := by
      apply (le_div_iff₀ (by positivity)).2
      nlinarith [sq_nonneg (w - 1)]
    have hfirst_eq :
        ((a - 1) * w ^ 2) / (a * (1 + w ^ 2)) =
          ((a - 1) / a) * (w ^ 2 / (1 + w ^ 2)) := by
      field_simp [ne_of_gt ha0]
      <;> ring
    have hconst_eq :
        (a - 1) / (2 * a) = ((a - 1) / a) * (1 / 2 : ℝ) := by
      field_simp [ne_of_gt ha0]
      <;> ring
    have hcoef : 0 ≤ (a - 1) / a :=
      div_nonneg (by linarith) ha0.le
    have hfirst :
        (a - 1) / (2 * a) ≤
          ((a - 1) * w ^ 2) / (a * (1 + w ^ 2)) := by
      rw [hconst_eq, hfirst_eq]
      exact mul_le_mul_of_nonneg_left hratio hcoef
    unfold sphericalMeridianDensitySq
    exact le_add_of_le_of_nonneg hfirst hsecond_nonneg
  · have hwlt : w < 1 := lt_of_not_ge hw1
    let v : ℝ := 1 + w ^ 2
    have hv1 : 1 ≤ v := by
      dsimp [v]
      nlinarith [sq_nonneg w]
    have hv2 : v ≤ 2 := by
      dsimp [v]
      nlinarith [sq_nonneg w, hw, hwlt]
    have hvpos : 0 < v := by linarith
    have hpow : v ^ 3 ≤ 2 * v ^ 2 := by
      calc
        v ^ 3 = v ^ 2 * v := by ring
        _ ≤ v ^ 2 * 2 :=
          mul_le_mul_of_nonneg_left hv2 (sq_nonneg v)
        _ = 2 * v ^ 2 := by ring
    have hvplus : v + 1 ≤ 3 := by linarith
    have hdenbound : v ^ 3 * (v + 1) ≤ 6 * v ^ 2 := by
      calc
        v ^ 3 * (v + 1) ≤ (2 * v ^ 2) * (v + 1) :=
          mul_le_mul_of_nonneg_right hpow (by positivity)
        _ ≤ (2 * v ^ 2) * 3 :=
          mul_le_mul_of_nonneg_left hvplus (by positivity)
        _ = 6 * v ^ 2 := by ring
    have hsecond :
        (1 / 2 : ℝ) ≤ (3 * v ^ 2 + 1) / (v ^ 3 * (v + 1)) := by
      apply (le_div_iff₀ (by positivity)).2
      nlinarith [hdenbound]
    have hconst : (a - 1) / (2 * a) ≤ (1 / 2 : ℝ) := by
      apply (div_le_div_iff₀ (by positivity) (by norm_num)).2
      nlinarith
    have hsecond' :
        (1 / 2 : ℝ) ≤
          (3 * (1 + w ^ 2) ^ 2 + 1) /
            ((1 + w ^ 2) ^ 3 * (2 + w ^ 2)) := by
      simpa [v] using hsecond
    unfold sphericalMeridianDensitySq
    exact le_trans hconst
      (le_add_of_le_of_nonneg hsecond' hfirst_nonneg)

/-- The meridian radius speed is bounded below by a positive constant
depending only on a, whenever a > 1. -/
theorem sphericalFoliationRadiusSpeed_ge_parameter_bound
    {a w : ℝ} (ha : 1 < a) (hw : 0 ≤ w) :
    Real.sqrt ((a - 1) / (2 * a)) ≤ sphericalFoliationRadiusSpeed a w := by
  unfold sphericalFoliationRadiusSpeed
  exact Real.sqrt_le_sqrt
    (sphericalMeridianDensitySq_ge_parameter_bound ha hw)

/-- The accumulated spherical radius grows at least linearly for every
positive-time slice. -/
theorem sphericalFoliationRadius_ge_linear
    {a w : ℝ} (ha : 1 < a) (hw : 0 ≤ w) :
    Real.sqrt ((a - 1) / (2 * a)) * w ≤ sphericalFoliationRadius a w := by
  have hc : 0 < Real.sqrt ((a - 1) / (2 * a)) := by
    apply Real.sqrt_pos.2
    positivity
  have hcont := sphericalFoliationRadiusSpeed_continuous
    (a := a) (by linarith)
  have hInt : IntervalIntegrable
      (sphericalFoliationRadiusSpeed a) MeasureTheory.volume 0 w :=
    hcont.intervalIntegrable 0 w
  have hmono :
      ∫ z in (0 : ℝ)..w, Real.sqrt ((a - 1) / (2 * a)) ≤
        ∫ z in (0 : ℝ)..w, sphericalFoliationRadiusSpeed a z :=
    intervalIntegral.integral_mono_on hw intervalIntegrable_const hInt
      (fun z hz => sphericalFoliationRadiusSpeed_ge_parameter_bound ha hz.1)
  calc
    Real.sqrt ((a - 1) / (2 * a)) * w =
        ∫ z in (0 : ℝ)..w, Real.sqrt ((a - 1) / (2 * a)) := by
          simp [mul_comm]
    _ ≤ ∫ z in (0 : ℝ)..w, sphericalFoliationRadiusSpeed a z := hmono
    _ = sphericalFoliationRadius a w := by
          rfl

end CosmologicalModel.FlatSphericalFoliation
