import CosmologicalModel.CurveGeneratedHyperbolic

/-!
# DOC-0007: a connecting cap for the reflected meridian sheets

The positive and negative Z sheets have lower boundary values
  z = ±(1 - exp(-r^2/a)).
This module records a C1 cap between them as a graph u = U_a(r,z).
Its boundary value is u = 1/sqrt(a), and both first graph slopes vanish
there, which is the tangent-plane matching condition for the two sheets.

The cap is deliberately almost null at large hyperbolic radius. The
piecewise profile below has |q_s| = 1 on its middle interval, while its
smoothing intervals shrink with r. The resulting volume estimate is
Gaussian in r and is compatible with the already established critical
finite / supercritical infinite classification.

This module first records the cap and its exact boundary data. The global
spacelike and cap-integrability estimates are kept as explicit next proof
targets; no new result about the total volume is claimed by this file alone.
-/

namespace CosmologicalModel.JoinedSurface

set_option maxHeartbeats 0

open CosmologicalModel.CurveGeneratedHyperbolic
open scoped Topology

/-- The common boundary height of the positive and reflected sheets. -/
noncomputable def capBoundary (a r : ℝ) : ℝ :=
  1 - Real.exp (-(r ^ 2 / a))

/-- The defect from the lightlike cap slope. -/
noncomputable def capTaperDefect (a r : ℝ) : ℝ :=
  Real.exp (-(r ^ 2 / a) / 4)

/-- The scale of the cap slope. -/
noncomputable def capSlopeScale (a r : ℝ) : ℝ :=
  1 - capTaperDefect a r

/-- The shrinking central smoothing width of the cap profile. -/
noncomputable def capCornerWidth (a r : ℝ) : ℝ :=
  (1 / 20 : ℝ) * Real.exp (-(r ^ 2 / a) / 4)

/-- Positivity of the common boundary height away from the centre. -/
theorem capBoundary_pos {a r : ℝ} (ha : 0 < a) (hr : 0 < r) :
    0 < capBoundary a r := by
  have hratio : 0 < r ^ 2 / a := div_pos (sq_pos_of_pos hr) ha
  have harg : -(r ^ 2 / a) < 0 := neg_neg_of_pos hratio
  unfold capBoundary
  have hexp : Real.exp (-(r ^ 2 / a)) < 1 :=
    Real.exp_lt_one_iff.mpr harg
  linarith

/-- The corner width is positive and uniformly smaller than one half. -/
theorem capCornerWidth_bounds {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    0 < capCornerWidth a r ∧ capCornerWidth a r < 1 / 2 := by
  have hratio : 0 < (r ^ 2 / a) / 4 := by positivity
  have harg : -(r ^ 2 / a) / 4 < 0 := by
    rw [neg_div]
    exact neg_neg_of_pos hratio
  have hexpPos : 0 < Real.exp (-(r ^ 2 / a) / 4) :=
    Real.exp_pos _
  have hexpLt : Real.exp (-(r ^ 2 / a) / 4) < 1 :=
    Real.exp_lt_one_iff.mpr harg
  have hcoef : (0 : ℝ) < 1 / 20 := by norm_num
  constructor
  · unfold capCornerWidth
    exact mul_pos hcoef hexpPos
  · unfold capCornerWidth
    calc
      (1 / 20 : ℝ) * Real.exp (-(r ^ 2 / a) / 4) <
          (1 / 20 : ℝ) * 1 :=
        mul_lt_mul_of_pos_left hexpLt hcoef
      _ = 1 / 20 := by ring
      _ < 1 / 2 := by norm_num

/-- The lightlike slope scale lies strictly between zero and one. -/
theorem capSlopeScale_bounds {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    0 < capSlopeScale a r ∧ capSlopeScale a r < 1 := by
  have hratio : 0 < (r ^ 2 / a) / 4 := by positivity
  have harg : -(r ^ 2 / a) / 4 < 0 := by
    rw [neg_div]
    exact neg_neg_of_pos hratio
  have hexpPos : 0 < Real.exp (-(r ^ 2 / a) / 4) :=
    Real.exp_pos _
  have hexpLt : Real.exp (-(r ^ 2 / a) / 4) < 1 :=
    Real.exp_lt_one_iff.mpr harg
  have hepsPos : 0 < capTaperDefect a r := by
    simpa [capTaperDefect] using hexpPos
  have hepsLt : capTaperDefect a r < 1 := by
    simpa [capTaperDefect] using hexpLt
  constructor <;> unfold capSlopeScale <;> linarith

/--
A C1 profile on [-1,1]. It is quadratic near the centre, linear on the
long middle interval, and quadratic near either endpoint. Its value and
first derivative vanish at s = ±1.
-/
noncomputable def capProfile (η s : ℝ) : ℝ :=
  if |s| ≤ η then
    1 - η - s ^ 2 / (2 * η)
  else if |s| ≤ 1 - η then
    1 - |s| - η / 2
  else
    (1 - |s|) ^ 2 / (2 * η)

/-- The piecewise first derivative of the cap profile in its position variable. -/
noncomputable def capProfileSlope (η s : ℝ) : ℝ :=
  if |s| ≤ η then
    -s / η
  else if |s| ≤ 1 - η then
    if s < 0 then 1 else -1
  else
    (if s < 0 then 1 else -1) * (1 - |s|) / η

/-- The piecewise first derivative of the cap profile in its width parameter. -/
noncomputable def capProfileWidthSlope (η s : ℝ) : ℝ :=
  if |s| ≤ η then
    -1 + s ^ 2 / (2 * η ^ 2)
  else if |s| ≤ 1 - η then
    -(1 / 2 : ℝ)
  else
    -(1 - |s|) ^ 2 / (2 * η ^ 2)

/-- The cap profile vanishes at its positive endpoint. -/
theorem capProfile_at_one {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfile η 1 = 0 := by
  unfold capProfile
  have habs : |(1 : ℝ)| = 1 := abs_of_pos (by norm_num)
  rw [habs]
  have hηlt1 : η < 1 := lt_trans hηsmall (by norm_num)
  have hcentre : ¬ 1 ≤ η := not_le_of_gt hηlt1
  have hmiddle : ¬ 1 ≤ 1 - η := by linarith
  simp [hcentre, hmiddle]

/-- The cap profile vanishes at its negative endpoint. -/
theorem capProfile_at_neg_one {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfile η (-1) = 0 := by
  unfold capProfile
  have habs : |(-1 : ℝ)| = 1 := abs_of_neg (by norm_num)
  rw [habs]
  have hηlt1 : η < 1 := lt_trans hηsmall (by norm_num)
  have hcentre : ¬ 1 ≤ η := not_le_of_gt hηlt1
  have hmiddle : ¬ 1 ≤ 1 - η := by linarith
  simp [hcentre, hmiddle]

/-- The cap profile has zero position slope at its positive endpoint. -/
theorem capProfileSlope_at_one {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileSlope η 1 = 0 := by
  unfold capProfileSlope
  have habs : |(1 : ℝ)| = 1 := abs_of_pos (by norm_num)
  rw [habs]
  have hηlt1 : η < 1 := lt_trans hηsmall (by norm_num)
  have hcentre : ¬ 1 ≤ η := not_le_of_gt hηlt1
  have hmiddle : ¬ 1 ≤ 1 - η := by linarith
  simp [hcentre, hmiddle]

/-- The cap profile has zero position slope at its negative endpoint. -/
theorem capProfileSlope_at_neg_one {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileSlope η (-1) = 0 := by
  unfold capProfileSlope
  have habs : |(-1 : ℝ)| = 1 := abs_of_neg (by norm_num)
  rw [habs]
  have hηlt1 : η < 1 := lt_trans hηsmall (by norm_num)
  have hcentre : ¬ 1 ≤ η := not_le_of_gt hηlt1
  have hmiddle : ¬ 1 ≤ 1 - η := by linarith
  simp [hcentre, hmiddle]

/-- The width slope also vanishes at the two cap endpoints. -/
theorem capProfileWidthSlope_at_one {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileWidthSlope η 1 = 0 := by
  unfold capProfileWidthSlope
  have habs : |(1 : ℝ)| = 1 := abs_of_pos (by norm_num)
  rw [habs]
  have hηlt1 : η < 1 := lt_trans hηsmall (by norm_num)
  have hcentre : ¬ 1 ≤ η := not_le_of_gt hηlt1
  have hmiddle : ¬ 1 ≤ 1 - η := by linarith
  simp [hcentre, hmiddle]

/-- The width slope also vanishes at the negative cap endpoint. -/
theorem capProfileWidthSlope_at_neg_one {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileWidthSlope η (-1) = 0 := by
  unfold capProfileWidthSlope
  have habs : |(-1 : ℝ)| = 1 := abs_of_neg (by norm_num)
  rw [habs]
  have hηlt1 : η < 1 := lt_trans hηsmall (by norm_num)
  have hcentre : ¬ 1 ≤ η := not_le_of_gt hηlt1
  have hmiddle : ¬ 1 ≤ 1 - η := by linarith
  simp [hcentre, hmiddle]

/-- The cap height, written as a graph u = U_a(r,z). -/
noncomputable def capHeight (a r z : ℝ) : ℝ :=
  1 / Real.sqrt a +
    capBoundary a r * capSlopeScale a r *
      capProfile (capCornerWidth a r) (z / capBoundary a r)

/-- The vertical graph slope prescribed by the cap profile. -/
noncomputable def capHeightZSlope (a r z : ℝ) : ℝ :=
  capSlopeScale a r *
    capProfileSlope (capCornerWidth a r) (z / capBoundary a r)

/--
The radial graph slope at fixed ambient height z. This is the chain-rule
expression, including the derivative of z/B(r).
-/
noncomputable def capHeightRSlope (a r z : ℝ) : ℝ :=
  (2 * r / a) * Real.exp (-(r ^ 2 / a)) *
      capSlopeScale a r *
        (capProfile (capCornerWidth a r) (z / capBoundary a r) -
          (z / capBoundary a r) *
            capProfileSlope (capCornerWidth a r) (z / capBoundary a r))
    + capBoundary a r * (r / (2 * a)) * capTaperDefect a r *
        capProfile (capCornerWidth a r) (z / capBoundary a r)
    - capBoundary a r * capSlopeScale a r * (r / (2 * a)) *
        capCornerWidth a r *
          capProfileWidthSlope (capCornerWidth a r)
            (z / capBoundary a r)

/-- The radial two-coordinate cap determinant in coordinates (z,r). -/
noncomputable def capMetricDeterminant (a r z : ℝ) : ℝ :=
  capHeight a r z ^ 2 * (1 - capHeightZSlope a r z ^ 2) -
    capHeightRSlope a r z ^ 2

/-- The local two-dimensional area density of the cap in its (r,z) parameters. -/
noncomputable def capMetricDensity (a r z : ℝ) : ℝ :=
  Real.sqrt (capMetricDeterminant a r z)

/-- The cap meets the positive sheet along its full lower boundary. -/
theorem capHeight_at_positive_boundary {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    capHeight a r (capBoundary a r) = 1 / Real.sqrt a := by
  have hB : 0 < capBoundary a r := capBoundary_pos ha hr
  have hη := capCornerWidth_bounds ha hr
  have hratio : capBoundary a r / capBoundary a r = 1 :=
    div_self (ne_of_gt hB)
  simp [capHeight, hratio, capProfile_at_one hη.1 hη.2]

/-- The cap meets the reflected sheet along its full lower boundary. -/
theorem capHeight_at_negative_boundary {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    capHeight a r (-capBoundary a r) = 1 / Real.sqrt a := by
  have hB : 0 < capBoundary a r := capBoundary_pos ha hr
  have hη := capCornerWidth_bounds ha hr
  have hratio : -capBoundary a r / capBoundary a r = -1 := by
    field_simp [ne_of_gt hB]
  simp [capHeight, hratio, capProfile_at_neg_one hη.1 hη.2]

/-- The cap has zero vertical graph slope at the positive boundary. -/
theorem capHeightZSlope_at_positive_boundary {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    capHeightZSlope a r (capBoundary a r) = 0 := by
  have hB : 0 < capBoundary a r := capBoundary_pos ha hr
  have hη := capCornerWidth_bounds ha hr
  have hratio : capBoundary a r / capBoundary a r = 1 :=
    div_self (ne_of_gt hB)
  simp [capHeightZSlope, hratio, capProfileSlope_at_one hη.1 hη.2]

/-- The cap has zero vertical graph slope at the negative boundary. -/
theorem capHeightZSlope_at_negative_boundary {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    capHeightZSlope a r (-capBoundary a r) = 0 := by
  have hB : 0 < capBoundary a r := capBoundary_pos ha hr
  have hη := capCornerWidth_bounds ha hr
  have hratio : -capBoundary a r / capBoundary a r = -1 := by
    field_simp [ne_of_gt hB]
  simp [capHeightZSlope, hratio,
    capProfileSlope_at_neg_one hη.1 hη.2]

/-- The radial graph slope vanishes at the positive boundary. -/
theorem capHeightRSlope_at_positive_boundary {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    capHeightRSlope a r (capBoundary a r) = 0 := by
  have hB : 0 < capBoundary a r := capBoundary_pos ha hr
  have hη := capCornerWidth_bounds ha hr
  have hratio : capBoundary a r / capBoundary a r = 1 :=
    div_self (ne_of_gt hB)
  simp [capHeightRSlope, hratio,
    capProfile_at_one hη.1 hη.2,
    capProfileSlope_at_one hη.1 hη.2,
    capProfileWidthSlope_at_one hη.1 hη.2]

/-- The radial graph slope vanishes at the negative boundary. -/
theorem capHeightRSlope_at_negative_boundary {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    capHeightRSlope a r (-capBoundary a r) = 0 := by
  have hB : 0 < capBoundary a r := capBoundary_pos ha hr
  have hη := capCornerWidth_bounds ha hr
  have hratio : -capBoundary a r / capBoundary a r = -1 := by
    field_simp [ne_of_gt hB]
  simp [capHeightRSlope, hratio,
    capProfile_at_neg_one hη.1 hη.2,
    capProfileSlope_at_neg_one hη.1 hη.2,
    capProfileWidthSlope_at_neg_one hη.1 hη.2]

/--
At either gluing boundary, the cap's first fundamental form in the (z,r)
graph coordinates has determinant u0^2. In particular it is strictly
spacelike there.
-/
theorem capMetricDeterminant_at_positive_boundary {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    capMetricDeterminant a r (capBoundary a r) =
      (1 / Real.sqrt a) ^ 2 := by
  rw [capMetricDeterminant,
    capHeight_at_positive_boundary ha hr,
    capHeightZSlope_at_positive_boundary ha hr,
    capHeightRSlope_at_positive_boundary ha hr]
  ring

/-- The same positive boundary determinant identity holds on the reflected side. -/
theorem capMetricDeterminant_at_negative_boundary {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    capMetricDeterminant a r (-capBoundary a r) =
      (1 / Real.sqrt a) ^ 2 := by
  rw [capMetricDeterminant,
    capHeight_at_negative_boundary ha hr,
    capHeightZSlope_at_negative_boundary ha hr,
    capHeightRSlope_at_negative_boundary ha hr]
  ring

/-- The two gluing boundary determinants are strictly positive. -/
theorem capMetricDeterminant_boundary_pos {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    0 < capMetricDeterminant a r (capBoundary a r) ∧
      0 < capMetricDeterminant a r (-capBoundary a r) := by
  have hs : 0 < Real.sqrt a := Real.sqrt_pos.2 ha
  rw [capMetricDeterminant_at_positive_boundary ha hr,
    capMetricDeterminant_at_negative_boundary ha hr]
  constructor <;> positivity


/-- The cap boundary height is exactly the original positive-sheet boundary. -/
theorem capBoundary_eq_positive_sheet_boundary {a r : ℝ} (ha : 0 < a) :
    capBoundary a r = surfaceHeight a (1 / Real.sqrt a) r := by
  rw [surfaceHeight_at_natural_meridian_endpoint ha]
  rfl

/-- The negative cap boundary is exactly the reflected-sheet boundary. -/
theorem capNegativeBoundary_eq_reflected_sheet_boundary
    {a r : ℝ} (ha : 0 < a) :
    -capBoundary a r = reflectedSurfaceHeight a (1 / Real.sqrt a) r := by
  calc
    -capBoundary a r =
        -surfaceHeight a (1 / Real.sqrt a) r := by
          rw [capBoundary_eq_positive_sheet_boundary ha]
    _ = reflectedSurfaceHeight a (1 / Real.sqrt a) r := rfl

/-- The cap immersion in the original 2+1-dimensional ambient coordinates. -/
noncomputable def capRapidImmersion (a r z : ℝ) : ℝ × (ℝ × ℝ) :=
  (capHeight a r z * Real.cosh r,
    (capHeight a r z * Real.sinh r, z))

/-- The positive cap edge is pointwise identical to the positive sheet edge. -/
theorem capRapidImmersion_at_positive_boundary {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    capRapidImmersion a r (capBoundary a r) =
      positiveRapidImmersion a (1 / Real.sqrt a) r := by
  unfold capRapidImmersion positiveRapidImmersion
  rw [capHeight_at_positive_boundary ha hr,
    capBoundary_eq_positive_sheet_boundary ha]

/-- The negative cap edge is pointwise identical to the reflected sheet edge. -/
theorem capRapidImmersion_at_negative_boundary {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    capRapidImmersion a r (-capBoundary a r) =
      negativeRapidImmersion a (1 / Real.sqrt a) r := by
  unfold capRapidImmersion negativeRapidImmersion
  rw [capHeight_at_negative_boundary ha hr,
    capNegativeBoundary_eq_reflected_sheet_boundary ha]

/-- The cap collapses to the shared central meridian endpoint. -/
theorem capHeight_at_centre {a : ℝ} :
    capHeight a 0 0 = 1 / Real.sqrt a := by
  simp [capHeight, capBoundary, capSlopeScale, capTaperDefect,
    capCornerWidth, capProfile]


/-- The cap profile is nonnegative throughout its normalized domain. -/
theorem capProfile_nonneg {η s : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) (hs : |s| ≤ 1) :
    0 ≤ capProfile η s := by
  by_cases hcenter : |s| ≤ η
  · have hlow : -η ≤ s := (abs_le.mp hcenter).1
    have hupp : s ≤ η := (abs_le.mp hcenter).2
    have hsum : 0 ≤ η + s := by linarith
    have hdiff : 0 ≤ η - s := by linarith
    have hs2 : s ^ 2 ≤ η ^ 2 := by
      nlinarith [mul_nonneg hsum hdiff]
    have hden : 0 < 2 * η := by positivity
    have hfrac : s ^ 2 / (2 * η) ≤ η / 2 := by
      apply (div_le_iff₀ hden).2
      nlinarith
    have hq : 0 ≤ 1 - η - s ^ 2 / (2 * η) := by
      linarith
    simpa [capProfile, hcenter] using hq
  · by_cases hmiddle : |s| ≤ 1 - η
    · have hlower : η ≤ 1 - |s| := by linarith
      have hq : 0 ≤ 1 - |s| - η / 2 := by linarith
      simpa [capProfile, hcenter, hmiddle] using hq
    · have hden : 0 < 2 * η := by positivity
      have hq : 0 ≤ (1 - |s|) ^ 2 / (2 * η) :=
        div_nonneg (sq_nonneg _) (le_of_lt hden)
      simpa [capProfile, hcenter, hmiddle] using hq

/-- The cap profile's position derivative is bounded in absolute value by one. -/
theorem capProfileSlope_abs_le_one {η s : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) (hs : |s| ≤ 1) :
    |capProfileSlope η s| ≤ 1 := by
  by_cases hcenter : |s| ≤ η
  · have hfrac : |s| / η ≤ 1 := (div_le_iff₀ hη).2 (by simpa using hcenter)
    simpa [capProfileSlope, hcenter, abs_div, abs_neg, abs_of_pos hη] using hfrac
  · by_cases hmiddle : |s| ≤ 1 - η
    · by_cases hsneg : s < 0 <;>
        simp [capProfileSlope, hcenter, hmiddle, hsneg]
    · have hlow : 0 ≤ 1 - |s| := by linarith
      have hupp : 1 - |s| ≤ η := by
        have hlt : 1 - η < |s| := lt_of_not_ge hmiddle
        linarith
      have hfactor :
          |(if s < 0 then (1 : ℝ) else -1)| = 1 := by
        by_cases hsneg : s < 0 <;> simp [hsneg]
      unfold capProfileSlope
      rw [if_neg hcenter, if_neg hmiddle]
      rw [abs_div, abs_mul, hfactor, abs_of_nonneg hlow, abs_of_pos hη]
      exact (div_le_iff₀ hη).2 (by simpa using hupp)

 /-- On the long middle interval, the cap profile has unit-magnitude position slope. -/
theorem capProfileSlope_abs_eq_one {η s : ℝ}
    (hcenter : ¬ |s| ≤ η) (hmiddle : |s| ≤ 1 - η) :
    |capProfileSlope η s| = 1 := by
  unfold capProfileSlope
  rw [if_neg hcenter, if_pos hmiddle]
  by_cases hsneg : s < 0 <;> simp [hsneg]

/-- The cap profile's width derivative is bounded in absolute value by one. -/
theorem capProfileWidthSlope_abs_le_one {η s : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) (hs : |s| ≤ 1) :
    |capProfileWidthSlope η s| ≤ 1 := by
  by_cases hcenter : |s| ≤ η
  · have hlow : -η ≤ s := (abs_le.mp hcenter).1
    have hupp : s ≤ η := (abs_le.mp hcenter).2
    have hsum : 0 ≤ η + s := by linarith
    have hdiff : 0 ≤ η - s := by linarith
    have hs2 : s ^ 2 ≤ η ^ 2 := by
      nlinarith [mul_nonneg hsum hdiff]
    have hden : 0 < 2 * η ^ 2 := by positivity
    have hfrac : s ^ 2 / (2 * η ^ 2) ≤ 1 / 2 := by
      apply (div_le_iff₀ hden).2
      nlinarith
    have hfrac_nonneg : 0 ≤ s ^ 2 / (2 * η ^ 2) :=
      div_nonneg (sq_nonneg _) (le_of_lt hden)
    have hval : |(-1 + s ^ 2 / (2 * η ^ 2))| ≤ 1 := by
      apply abs_le.mpr
      constructor <;> linarith
    simpa [capProfileWidthSlope, hcenter] using hval
  · by_cases hmiddle : |s| ≤ 1 - η
    · simpa [capProfileWidthSlope, hcenter, hmiddle] using
        (show |(-(1 / 2 : ℝ))| ≤ 1 by norm_num)
    · have hlow : 0 ≤ 1 - |s| := by linarith
      have hupp : 1 - |s| ≤ η := by
        have hlt : 1 - η < |s| := lt_of_not_ge hmiddle
        linarith
      have hsum : 0 ≤ η + (1 - |s|) := by linarith
      have hdiff : 0 ≤ η - (1 - |s|) := by linarith
      have hsq : (1 - |s|) ^ 2 ≤ η ^ 2 := by
        nlinarith [mul_nonneg hsum hdiff]
      have hden : 0 < 2 * η ^ 2 := by positivity
      have hfrac :
          (1 - |s|) ^ 2 / (2 * η ^ 2) ≤ 1 / 2 := by
        apply (div_le_iff₀ hden).2
        nlinarith
      have hnonneg :
          0 ≤ (1 - |s|) ^ 2 / (2 * η ^ 2) :=
        div_nonneg (sq_nonneg _) (le_of_lt hden)
      have hval :
          |(-((1 - |s|) ^ 2) / (2 * η ^ 2))| ≤ 1 := by
        rw [abs_div, abs_neg, abs_of_nonneg (sq_nonneg (1 - |s|)),
          abs_of_pos hden]
        exact le_trans hfrac (by norm_num)
      unfold capProfileWidthSlope
      rw [if_neg hcenter, if_neg hmiddle]
      exact hval


/-- The normalized cap profile is bounded above by one. -/
theorem capProfile_le_one {η s : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) (hs : |s| ≤ 1) :
    capProfile η s ≤ 1 := by
  by_cases hcenter : |s| ≤ η
  · rw [capProfile, if_pos hcenter]
    have hden : 0 < 2 * η := by positivity
    have hq : 0 ≤ s ^ 2 / (2 * η) :=
      div_nonneg (sq_nonneg _) hden.le
    linarith
  · by_cases hmiddle : |s| ≤ 1 - η
    · rw [capProfile, if_neg hcenter, if_pos hmiddle]
      have hnonneg : 0 ≤ |s| := abs_nonneg s
      linarith
    · have hlow : 0 ≤ 1 - |s| := by linarith
      have hupp : 1 - |s| < η := by
        have hlt : 1 - η < |s| := lt_of_not_ge hmiddle
        linarith
      have hsq : (1 - |s|) ^ 2 ≤ η ^ 2 := by
        nlinarith [mul_nonneg (by linarith : 0 ≤ η + (1 - |s|))
          (by linarith : 0 ≤ η - (1 - |s|))]
      have hden : 0 < 2 * η := by positivity
      have hfrac : (1 - |s|) ^ 2 / (2 * η) ≤ η / 2 := by
        apply (div_le_iff₀ hden).2
        nlinarith
      rw [capProfile, if_neg hcenter, if_neg hmiddle]
      have hηquarter : η / 2 < 1 := by linarith
      linarith


/-- The radial taper parameter in the dimensionless coordinate x = r / sqrt(a). -/
noncomputable def capDimensionlessTaper (x : ℝ) : ℝ :=
  Real.exp (-(x ^ 2 / 4))

/--
A scalar majorant for the dimensionless radial graph slope. It is the
profile-independent envelope obtained from 0 ≤ q ≤ 1 and
|q_s|, |q_η| ≤ 1.
-/
noncomputable def capRadialSlopeEnvelope (x : ℝ) : ℝ :=
  x * capDimensionlessTaper x *
    (4 * capDimensionlessTaper x ^ 3 * (1 - capDimensionlessTaper x) +
      (1 - capDimensionlessTaper x ^ 4) / 2 +
      (1 - capDimensionlessTaper x ^ 4) *
        (1 - capDimensionlessTaper x) / 40)

/--
The scalar envelope is strictly smaller than the available light-cone
margin. This is the one-variable estimate used in the cap determinant
argument.
-/
theorem capRadialSlopeEnvelope_sq_lt {x : ℝ} (hx : 0 < x) :
    (capRadialSlopeEnvelope x) ^ 2 <
      capDimensionlessTaper x * (2 - capDimensionlessTaper x) := by
  let δ : ℝ := capDimensionlessTaper x
  let C : ℝ :=
    4 * δ ^ 3 * (1 - δ) +
      (1 - δ ^ 4) / 2 + (1 - δ ^ 4) * (1 - δ) / 40
  have hx2 : 0 < x ^ 2 / 4 := by positivity
  have harg : -(x ^ 2 / 4) < 0 := neg_neg_of_pos hx2
  have hδpos : 0 < δ := by
    dsimp [δ, capDimensionlessTaper]
    exact Real.exp_pos _
  have hδlt : δ < 1 := by
    dsimp [δ, capDimensionlessTaper]
    exact Real.exp_lt_one_iff.mpr harg
  have hδle : δ ≤ 1 := hδlt.le
  have hA :
      4 * δ ^ 3 * (1 - δ) + (1 - δ ^ 4) / 2 ≤ 43 / 54 := by
    have hpoly :
        0 ≤ (3 * δ - 2) ^ 2 * (27 * δ ^ 2 + 12 * δ + 4) :=
      mul_nonneg (sq_nonneg _) (by positivity)
    nlinarith [hpoly]
  have hδ2prod : 0 ≤ δ ^ 2 * (1 - δ ^ 2) :=
    mul_nonneg (sq_nonneg δ) (by nlinarith)
  have hδ4le : δ ^ 4 ≤ 1 := by nlinarith [hδ2prod]
  have hδ4nonneg : 0 ≤ δ ^ 4 := by positivity
  have hprod :
      0 ≤ (1 - δ ^ 4) * (1 - δ) :=
    mul_nonneg (by linarith) (by linarith)
  have hprod_le :
      (1 - δ ^ 4) * (1 - δ) ≤ 1 := by
    calc
      (1 - δ ^ 4) * (1 - δ) ≤ 1 * (1 - δ) :=
        mul_le_mul_of_nonneg_right (by linarith) (by linarith)
      _ ≤ 1 := by linarith
  have hC : C ≤ 887 / 1080 := by
    dsimp [C]
    nlinarith [hA, hprod_le]
  have hCpos : 0 ≤ C := by
    dsimp [C]
    positivity
  have ht : 0 ≤ x ^ 2 / 4 := by positivity
  have hexpBound :=
    Real.mul_exp_neg_le_exp_neg_one (x ^ 2 / 4)
  have hδeq : δ = Real.exp (-(x ^ 2 / 4)) := by
    rfl
  have hxd : x ^ 2 * δ ≤ 4 * Real.exp (-1) := by
    rw [hδeq]
    calc
      x ^ 2 * Real.exp (-(x ^ 2 / 4)) =
          4 * ((x ^ 2 / 4) * Real.exp (-(x ^ 2 / 4))) := by ring
      _ ≤ 4 * Real.exp (-1) := by nlinarith [hexpBound]
  have hconst : 4 * (887 / 1080 : ℝ) ^ 2 * Real.exp (-1) < 1 := by
    have he : 4 * (887 / 1080 : ℝ) ^ 2 < Real.exp 1 := by
      nlinarith [Real.exp_one_gt_d9]
    calc
      4 * (887 / 1080 : ℝ) ^ 2 * Real.exp (-1) =
          (4 * (887 / 1080 : ℝ) ^ 2) / Real.exp 1 := by
            rw [Real.exp_neg]
            ring
      _ < 1 := (div_lt_one (Real.exp_pos 1)).2 he
  have hsmall : x ^ 2 * δ * C ^ 2 < 1 := by
    calc
      x ^ 2 * δ * C ^ 2 ≤
          4 * Real.exp (-1) * (887 / 1080 : ℝ) ^ 2 := by
        gcongr
      _ < 1 := by nlinarith [hconst]
  have henv :
      (capRadialSlopeEnvelope x) ^ 2 = δ * (x ^ 2 * δ * C ^ 2) := by
    simp [capRadialSlopeEnvelope, capDimensionlessTaper, δ, C]
    ring
  have hsq : (capRadialSlopeEnvelope x) ^ 2 < δ := by
    rw [henv]
    simpa using (mul_lt_mul_of_pos_left hsmall hδpos)
  calc
    (capRadialSlopeEnvelope x) ^ 2 < δ := hsq
    _ < δ * (2 - δ) := by
      simpa using mul_lt_mul_of_pos_left
        (by linarith : 1 < 2 - δ) hδpos
    _ = capDimensionlessTaper x * (2 - capDimensionlessTaper x) := by
      rfl


/--
The normalized radial derivative of the cap is controlled by the scalar
Gaussian envelope. The hypothesis on z places the graph point inside the
cap strip.
-/
theorem capHeightRSlope_normalized_sq_lt_taper {a r z : ℝ}
    (ha : 0 < a) (hr : 0 < r)
    (hz : |z| ≤ capBoundary a r) :
    (Real.sqrt a * capHeightRSlope a r z) ^ 2 <
      capDimensionlessTaper (r / Real.sqrt a) *
        (2 - capDimensionlessTaper (r / Real.sqrt a)) := by
  let B : ℝ := capBoundary a r
  let δ : ℝ := capTaperDefect a r
  let c : ℝ := capSlopeScale a r
  let η : ℝ := capCornerWidth a r
  let s : ℝ := z / B
  let q : ℝ := capProfile η s
  let qs : ℝ := capProfileSlope η s
  let qη : ℝ := capProfileWidthSlope η s
  let E : ℝ := Real.exp (-(r ^ 2 / a))
  let x : ℝ := r / Real.sqrt a
  let k₁ : ℝ := (2 * r / a) * E * c
  let k₂ : ℝ := B * (r / (2 * a)) * δ
  let k₃ : ℝ := B * c * (r / (2 * a)) * η
  let t₁ : ℝ := k₁ * (q - s * qs)
  let t₂ : ℝ := k₂ * q
  let t₃ : ℝ := k₃ * qη
  let C : ℝ :=
    4 * δ ^ 3 * (1 - δ) +
      (1 - δ ^ 4) / 2 + (1 - δ ^ 4) * (1 - δ) / 40
  have hB : 0 < B := by
    dsimp [B]
    exact capBoundary_pos ha hr
  have hBlt : B < 1 := by
    dsimp [B, capBoundary]
    have hpos : 0 < Real.exp (-(r ^ 2 / a)) := Real.exp_pos _
    linarith
  have hδpos : 0 < δ := by
    dsimp [δ, capTaperDefect]
    exact Real.exp_pos _
  have hδlt : δ < 1 := by
    dsimp [δ, capTaperDefect]
    have hratio' : 0 < r ^ 2 / a := div_pos (sq_pos_of_pos hr) ha
    have harg : -(r ^ 2 / a) / 4 < 0 := by
      exact div_neg_of_neg_of_pos (neg_neg_of_pos hratio') (by norm_num)
    exact Real.exp_lt_one_iff.mpr harg
  have hc : 0 < c ∧ c < 1 := by
    dsimp [c]
    exact capSlopeScale_bounds ha hr
  have hη : 0 < η ∧ η < 1 / 2 := by
    dsimp [η]
    exact capCornerWidth_bounds ha hr
  have hs : |s| ≤ 1 := by
    dsimp [s]
    rw [abs_div, abs_of_pos hB]
    exact (div_le_iff₀ hB).2 (by simpa [B] using hz)
  have hq0 : 0 ≤ q := by
    dsimp [q]
    exact capProfile_nonneg hη.1 hη.2 hs
  have hq1 : q ≤ 1 := by
    dsimp [q]
    exact capProfile_le_one hη.1 hη.2 hs
  have hqs : |qs| ≤ 1 := by
    dsimp [qs]
    exact capProfileSlope_abs_le_one hη.1 hη.2 hs
  have hqη : |qη| ≤ 1 := by
    dsimp [qη]
    exact capProfileWidthSlope_abs_le_one hη.1 hη.2 hs
  have hqabs : |q| ≤ 1 := abs_le.mpr ⟨by linarith, hq1⟩
  have hQ : |q - s * qs| ≤ 2 := by
    calc
      |q - s * qs| ≤ |q| + |s * qs| := by
        simpa using abs_sub_le q 0 (s * qs)
      _ = |q| + |s| * |qs| := by rw [abs_mul]
      _ ≤ 1 + 1 * 1 := by
        apply add_le_add hqabs
        calc
          |s| * |qs| ≤ |s| * 1 :=
            mul_le_mul_of_nonneg_left hqs (abs_nonneg s)
          _ ≤ 1 * 1 := mul_le_mul_of_nonneg_right hs (by norm_num)
      _ = 2 := by norm_num
  have hEpos : 0 < E := Real.exp_pos _
  have hk₁ : 0 < k₁ := by
    dsimp [k₁]
    exact mul_pos (mul_pos (div_pos (mul_pos (by norm_num) hr) ha) hEpos) hc.1
  have hratioPos : 0 < r / (2 * a) :=
    div_pos hr (mul_pos (by norm_num) ha)
  have hk₂ : 0 < k₂ := by
    dsimp [k₂]
    exact mul_pos (mul_pos hB hratioPos) hδpos
  have hk₃ : 0 < k₃ := by
    dsimp [k₃]
    exact mul_pos (mul_pos (mul_pos hB hc.1) hratioPos) hη.1
  have ht₁ : |t₁| ≤ (4 * r / a) * E * c := by
    calc
      |t₁| = k₁ * |q - s * qs| := by
        dsimp [t₁]
        rw [abs_mul, abs_of_pos hk₁]
      _ ≤ k₁ * 2 := mul_le_mul_of_nonneg_left hQ hk₁.le
      _ = (4 * r / a) * E * c := by dsimp [k₁]; ring
  have ht₂ : |t₂| ≤ B * (r / (2 * a)) * δ := by
    calc
      |t₂| = k₂ * |q| := by
        dsimp [t₂]
        rw [abs_mul, abs_of_pos hk₂]
      _ ≤ k₂ := by nlinarith [hqabs, hk₂]
      _ = B * (r / (2 * a)) * δ := by rfl
  have ht₃ : |t₃| ≤ B * c * (r / (2 * a)) * η := by
    calc
      |t₃| = k₃ * |qη| := by
        dsimp [t₃]
        rw [abs_mul, abs_of_pos hk₃]
      _ ≤ k₃ := by nlinarith [hqη, hk₃]
      _ = B * c * (r / (2 * a)) * η := by rfl
  have hR : capHeightRSlope a r z = t₁ + t₂ - t₃ := by
    dsimp [capHeightRSlope, t₁, t₂, t₃, k₁, k₂, k₃,
      B, δ, c, η, s, q, qs, qη, E]
  have hRabs :
      |capHeightRSlope a r z| ≤
        (4 * r / a) * E * c +
          B * (r / (2 * a)) * δ +
          B * c * (r / (2 * a)) * η := by
    rw [hR]
    calc
      |(t₁ + t₂) - t₃| ≤ |t₁ + t₂| + |t₃| := by
        simpa using abs_sub_le (t₁ + t₂) 0 t₃
      _ ≤ |t₁| + |t₂| + |t₃| := by
        gcongr
        exact abs_add_le t₁ t₂
      _ ≤ (4 * r / a) * E * c +
            B * (r / (2 * a)) * δ +
            B * c * (r / (2 * a)) * η := by
        linarith [ht₁, ht₂, ht₃]
  have hsqrt : 0 < Real.sqrt a := Real.sqrt_pos.2 ha
  have hsqrtsq : (Real.sqrt a) ^ 2 = a := Real.sq_sqrt (le_of_lt ha)
  have hscale : Real.sqrt a * (r / a) = x := by
    dsimp [x]
    field_simp [ne_of_gt ha, ne_of_gt hsqrt]
    nlinarith [hsqrtsq]
  have hscaleHalf : Real.sqrt a * (r / (2 * a)) = x / 2 := by
    dsimp [x]
    field_simp [ne_of_gt ha, ne_of_gt hsqrt]
    nlinarith [hsqrtsq]
  have hEδ : E = δ ^ 4 := by
    dsimp [E, δ, capTaperDefect]
    have harg :
        -(r ^ 2 / a) =
          (-(r ^ 2 / a) / 4) + (-(r ^ 2 / a) / 4) +
            (-(r ^ 2 / a) / 4) + (-(r ^ 2 / a) / 4) := by ring
    calc
      Real.exp (-(r ^ 2 / a)) =
          Real.exp ((-(r ^ 2 / a) / 4) + (-(r ^ 2 / a) / 4) +
            (-(r ^ 2 / a) / 4) + (-(r ^ 2 / a) / 4)) := by
          congr 1 <;> ring
      _ = Real.exp (-(r ^ 2 / a) / 4) ^ 4 := by
          simp only [Real.exp_add] <;> ring
  have hBδ : B = 1 - δ ^ 4 := by
    change 1 - E = 1 - δ ^ 4
    rw [hEδ]
  have hcδ : c = 1 - δ := by
    rfl
  have hηδ : η = δ / 20 := by
    dsimp [η, δ, capCornerWidth, capTaperDefect]
    ring
  have htaper : capDimensionlessTaper x = δ := by
    change Real.exp (-(x ^ 2 / 4)) =
      Real.exp (-(r ^ 2 / a) / 4)
    congr 1
    dsimp [x]
    rw [div_pow, Real.sq_sqrt (le_of_lt ha)]
    ring
  have hEnvelope :
      capRadialSlopeEnvelope x = x * δ * C := by
    dsimp [capRadialSlopeEnvelope]
    rw [htaper]
  have hnorm :
      |Real.sqrt a * capHeightRSlope a r z| ≤
        capRadialSlopeEnvelope x := by
    rw [abs_mul, abs_of_pos hsqrt]
    calc
      Real.sqrt a * |capHeightRSlope a r z| ≤
          Real.sqrt a *
            ((4 * r / a) * E * c +
              B * (r / (2 * a)) * δ +
              B * c * (r / (2 * a)) * η) :=
        mul_le_mul_of_nonneg_left hRabs hsqrt.le
      _ = 4 * (Real.sqrt a * (r / a)) * E * c +
            B * (Real.sqrt a * (r / (2 * a))) * δ +
            B * c * (Real.sqrt a * (r / (2 * a))) * η := by ring
      _ = 4 * x * δ ^ 4 * (1 - δ) +
            (1 - δ ^ 4) * (x / 2) * δ +
            (1 - δ ^ 4) * (1 - δ) * (x / 2) * (δ / 20) := by
        rw [hscale, hscaleHalf, hEδ, hBδ, hcδ, hηδ]
      _ = x * δ * C := by dsimp [C]; ring
      _ = capRadialSlopeEnvelope x := hEnvelope.symm
  have hδsqle : δ ^ 2 ≤ 1 := by
    have hprod : 0 ≤ (1 - δ) * (1 + δ) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith [hprod]
  have hδ4le : δ ^ 4 ≤ 1 := by
    calc
      δ ^ 4 = δ ^ 2 * δ ^ 2 := by ring
      _ ≤ δ ^ 2 * 1 := mul_le_mul_of_nonneg_left hδsqle (sq_nonneg δ)
      _ = δ ^ 2 := by ring
      _ ≤ 1 := hδsqle
  have hCnonneg : 0 ≤ C := by
    dsimp [C]
    positivity
  have henvpos : 0 ≤ capRadialSlopeEnvelope x := by
    rw [hEnvelope]
    exact mul_nonneg
      (mul_nonneg (le_of_lt (div_pos hr hsqrt)) (le_of_lt hδpos))
      hCnonneg
  have hsqle :
      (Real.sqrt a * capHeightRSlope a r z) ^ 2 ≤
        (capRadialSlopeEnvelope x) ^ 2 := by
    have hmul :
        0 ≤
          (capRadialSlopeEnvelope x -
              |Real.sqrt a * capHeightRSlope a r z|) *
            (capRadialSlopeEnvelope x +
              |Real.sqrt a * capHeightRSlope a r z|) :=
      mul_nonneg (sub_nonneg.mpr hnorm)
        (add_nonneg henvpos (abs_nonneg _))
    rw [← sq_abs]
    nlinarith [hmul]
  calc
    (Real.sqrt a * capHeightRSlope a r z) ^ 2 ≤
        (capRadialSlopeEnvelope x) ^ 2 := hsqle
    _ < capDimensionlessTaper x *
        (2 - capDimensionlessTaper x) :=
      capRadialSlopeEnvelope_sq_lt (div_pos hr hsqrt)


/-- Throughout the cap strip, its height is at least the glued-sheet value. -/
theorem capHeight_ge_base {a r z : ℝ}
    (ha : 0 < a) (hr : 0 < r)
    (hz : |z| ≤ capBoundary a r) :
    1 / Real.sqrt a ≤ capHeight a r z := by
  have hB : 0 < capBoundary a r := capBoundary_pos ha hr
  have hη := capCornerWidth_bounds ha hr
  have hc := capSlopeScale_bounds ha hr
  have hs : |z / capBoundary a r| ≤ 1 := by
    rw [abs_div, abs_of_pos hB]
    exact (div_le_iff₀ hB).2 (by simpa using hz)
  have hq :
      0 ≤ capProfile (capCornerWidth a r) (z / capBoundary a r) :=
    capProfile_nonneg hη.1 hη.2 hs
  have hmul :
      0 ≤ capBoundary a r * capSlopeScale a r *
        capProfile (capCornerWidth a r) (z / capBoundary a r) :=
    mul_nonneg (mul_nonneg hB.le hc.1.le) hq
  unfold capHeight
  exact le_add_of_nonneg_right hmul

/-- The vertical graph slope is bounded by the taper scale on the cap strip. -/
theorem capHeightZSlope_abs_le_scale {a r z : ℝ}
    (ha : 0 < a) (hr : 0 < r)
    (hz : |z| ≤ capBoundary a r) :
    |capHeightZSlope a r z| ≤ capSlopeScale a r := by
  have hB : 0 < capBoundary a r := capBoundary_pos ha hr
  have hη := capCornerWidth_bounds ha hr
  have hc := capSlopeScale_bounds ha hr
  have hs : |z / capBoundary a r| ≤ 1 := by
    rw [abs_div, abs_of_pos hB]
    exact (div_le_iff₀ hB).2 (by simpa using hz)
  have hq :
      |capProfileSlope (capCornerWidth a r) (z / capBoundary a r)| ≤ 1 :=
    capProfileSlope_abs_le_one hη.1 hη.2 hs
  unfold capHeightZSlope
  rw [abs_mul, abs_of_pos hc.1]
  calc
    capSlopeScale a r *
        |capProfileSlope (capCornerWidth a r) (z / capBoundary a r)| ≤
        capSlopeScale a r * 1 :=
      mul_le_mul_of_nonneg_left hq hc.1.le
    _ = capSlopeScale a r := by ring

/--
The entire connecting cap is spacelike in its (z,r) graph coordinates:
the determinant of the induced two-dimensional metric is strictly
positive at every point of the normalized strip.
-/
theorem capMetricDeterminant_pos {a r z : ℝ}
    (ha : 0 < a) (hr : 0 < r)
    (hz : |z| ≤ capBoundary a r) :
    0 < capMetricDeterminant a r z := by
  have hδpos : 0 < capTaperDefect a r := by
    dsimp [capTaperDefect]
    exact Real.exp_pos _
  have hδlt : capTaperDefect a r < 1 := by
    dsimp [capTaperDefect]
    have hratio : 0 < r ^ 2 / a := div_pos (sq_pos_of_pos hr) ha
    have harg : -(r ^ 2 / a) / 4 < 0 := by
      exact div_neg_of_neg_of_pos (neg_neg_of_pos hratio) (by norm_num)
    exact Real.exp_lt_one_iff.mpr harg
  have hc_eq : capSlopeScale a r = 1 - capTaperDefect a r := rfl
  have hmargin :
      0 < capTaperDefect a r * (2 - capTaperDefect a r) :=
    mul_pos hδpos (by linarith)
  have hZbound :=
    capHeightZSlope_abs_le_scale ha hr hz
  have hZsq :
      capHeightZSlope a r z ^ 2 ≤ capSlopeScale a r ^ 2 := by
    have hprod :
        0 ≤
          (capSlopeScale a r - |capHeightZSlope a r z|) *
            (capSlopeScale a r + |capHeightZSlope a r z|) :=
      mul_nonneg (sub_nonneg.mpr hZbound)
        (add_nonneg (le_of_lt (capSlopeScale_bounds ha hr).1)
          (abs_nonneg _))
    rw [← sq_abs]
    nlinarith [hprod]
  have hvertical :
      capTaperDefect a r * (2 - capTaperDefect a r) ≤
        1 - capHeightZSlope a r z ^ 2 := by
    rw [hc_eq] at hZsq
    nlinarith [hZsq]
  have hheight : 1 / Real.sqrt a ≤ capHeight a r z :=
    capHeight_ge_base ha hr hz
  have hrootpos : 0 < Real.sqrt a := Real.sqrt_pos.2 ha
  have hbasepos : 0 < 1 / Real.sqrt a := one_div_pos.mpr hrootpos
  have hheightpos : 0 < capHeight a r z := lt_of_lt_of_le hbasepos hheight
  have hbaseSq :
      (1 / Real.sqrt a) ^ 2 = 1 / a := by
    rw [div_pow, Real.sq_sqrt (le_of_lt ha)]
    norm_num
  have hheightSq :
      1 / a ≤ capHeight a r z ^ 2 := by
    have hprod :
        0 ≤
          (capHeight a r z - 1 / Real.sqrt a) *
            (capHeight a r z + 1 / Real.sqrt a) :=
      mul_nonneg (sub_nonneg.mpr hheight)
        (add_nonneg hheightpos.le hbasepos.le)
    rw [← hbaseSq]
    nlinarith [hprod]
  have hradial :=
    capHeightRSlope_normalized_sq_lt_taper ha hr hz
  have hradialSq :
      capHeightRSlope a r z ^ 2 <
        (capTaperDefect a r * (2 - capTaperDefect a r)) / a := by
    have htaper :
        capDimensionlessTaper (r / Real.sqrt a) = capTaperDefect a r := by
      change Real.exp (-((r / Real.sqrt a) ^ 2 / 4)) =
        Real.exp (-(r ^ 2 / a) / 4)
      congr 1
      rw [div_pow, Real.sq_sqrt (le_of_lt ha)]
      ring
    have hmul :
        a * capHeightRSlope a r z ^ 2 <
          capTaperDefect a r * (2 - capTaperDefect a r) := by
      have hradial' := hradial
      rw [htaper] at hradial'
      calc
        a * capHeightRSlope a r z ^ 2 =
            (Real.sqrt a * capHeightRSlope a r z) ^ 2 := by
          rw [mul_pow, Real.sq_sqrt (le_of_lt ha)]
        _ < capTaperDefect a r * (2 - capTaperDefect a r) := hradial'
    exact (lt_div_iff₀ ha).2 (by simpa [mul_comm] using hmul)
  have hmetricFactor :
      (1 / a) * (capTaperDefect a r * (2 - capTaperDefect a r)) ≤
        capHeight a r z ^ 2 *
          (1 - capHeightZSlope a r z ^ 2) := by
    calc
      (1 / a) * (capTaperDefect a r * (2 - capTaperDefect a r)) ≤
          capHeight a r z ^ 2 *
            (capTaperDefect a r * (2 - capTaperDefect a r)) :=
        mul_le_mul_of_nonneg_right hheightSq hmargin.le
      _ ≤ capHeight a r z ^ 2 *
            (1 - capHeightZSlope a r z ^ 2) :=
        mul_le_mul_of_nonneg_left hvertical (sq_nonneg _)
  have hR :=
    lt_of_lt_of_le (by
      have hradial' := hradialSq
      calc
        capHeightRSlope a r z ^ 2 <
            (capTaperDefect a r * (2 - capTaperDefect a r)) / a :=
          hradial'
        _ = (1 / a) *
            (capTaperDefect a r * (2 - capTaperDefect a r)) := by ring)
      hmetricFactor
  rw [capMetricDeterminant]
  exact sub_pos.mpr hR

/--
The cap's local area density is bounded by the height times the square root
of its vertical light-cone margin. The radial slope only decreases the
induced determinant.
-/
theorem capMetricDensity_le_height_mul_vertical_sqrt {a r z : ℝ}
    (ha : 0 < a) (hr : 0 < r)
    (hz : |z| ≤ capBoundary a r) :
    capMetricDensity a r z ≤
      capHeight a r z * Real.sqrt (1 - capHeightZSlope a r z ^ 2) := by
  let H : ℝ := capHeight a r z
  let Z : ℝ := capHeightZSlope a r z
  let V : ℝ := 1 - Z ^ 2
  let c : ℝ := capSlopeScale a r
  have hHpos : 0 < H := by
    dsimp [H]
    exact lt_of_lt_of_le
      (one_div_pos.mpr (Real.sqrt_pos.2 ha))
      (capHeight_ge_base ha hr hz)
  have hc := capSlopeScale_bounds ha hr
  have hZbound : |Z| ≤ c := by
    dsimp [Z, c]
    exact capHeightZSlope_abs_le_scale ha hr hz
  have hZbounds : -c ≤ Z ∧ Z ≤ c := abs_le.mp hZbound
  have hcsq : c ^ 2 ≤ 1 := by
    have hprod :
        0 ≤ (1 - c) * (1 + c) :=
      mul_nonneg (by linarith [hc.2]) (by linarith [hc.1])
    nlinarith [hprod]
  have hZsq : Z ^ 2 ≤ c ^ 2 := by
    have hprod :
        0 ≤ (c - Z) * (c + Z) :=
      mul_nonneg (by linarith [hZbounds.2]) (by linarith [hZbounds.1])
    nlinarith [hprod]
  have hV : 0 ≤ V := by
    dsimp [V, Z]
    nlinarith [hZsq, hcsq]
  have hdet :
      capMetricDeterminant a r z ≤ H ^ 2 * V := by
    dsimp [H, V, Z]
    unfold capMetricDeterminant
    nlinarith [sq_nonneg (capHeightRSlope a r z)]
  have hrightNonneg : 0 ≤ H * Real.sqrt V :=
    mul_nonneg hHpos.le (Real.sqrt_nonneg _)
  have hrightSq : (H * Real.sqrt V) ^ 2 = H ^ 2 * V := by
    rw [mul_pow, Real.sq_sqrt hV]
  change Real.sqrt (capMetricDeterminant a r z) ≤ H * Real.sqrt V
  exact (Real.sqrt_le_iff).2
    ⟨hrightNonneg, by
      calc
        capMetricDeterminant a r z ≤ H ^ 2 * V := hdet
        _ = (H * Real.sqrt V) ^ 2 := hrightSq.symm⟩

/-- The cap height is uniformly bounded by its shared meridian height plus one. -/
theorem capHeight_le_base_add_one {a r z : ℝ}
    (ha : 0 < a) (hr : 0 < r)
    (hz : |z| ≤ capBoundary a r) :
    capHeight a r z ≤ 1 / Real.sqrt a + 1 := by
  let B : ℝ := capBoundary a r
  let c : ℝ := capSlopeScale a r
  let η : ℝ := capCornerWidth a r
  let s : ℝ := z / B
  let q : ℝ := capProfile η s
  have hBpos : 0 < B := by
    dsimp [B]
    exact capBoundary_pos ha hr
  have hBlt : B < 1 := by
    dsimp [B, capBoundary]
    have hE : 0 < Real.exp (-(r ^ 2 / a)) := Real.exp_pos _
    linarith
  have hc := capSlopeScale_bounds ha hr
  have hη := capCornerWidth_bounds ha hr
  have hs : |s| ≤ 1 := by
    dsimp [s]
    rw [abs_div, abs_of_pos hBpos]
    exact (div_le_iff₀ hBpos).2 (by simpa [B] using hz)
  have hq0 : 0 ≤ q := by
    dsimp [q, η, s]
    exact capProfile_nonneg hη.1 hη.2 hs
  have hq1 : q ≤ 1 := by
    dsimp [q, η, s]
    exact capProfile_le_one hη.1 hη.2 hs
  have hBc : B * c ≤ 1 := by
    calc
      B * c ≤ 1 * c :=
        mul_le_mul_of_nonneg_right hBlt.le hc.1.le
      _ ≤ 1 * 1 := mul_le_mul_of_nonneg_left hc.2.le (by norm_num)
      _ = 1 := by ring
  have hBcpos : 0 ≤ B * c := mul_nonneg hBpos.le hc.1.le
  have hBcq : B * c * q ≤ 1 := by
    calc
      B * c * q ≤ B * c * 1 :=
        mul_le_mul_of_nonneg_left hq1 hBcpos
      _ = B * c := by ring
      _ ≤ 1 := hBc
  change 1 / Real.sqrt a + B * c * q ≤ 1 / Real.sqrt a + 1
  linarith [hBcq]

/-- A uniform pointwise bound for the cap area density. -/
theorem capMetricDensity_le_base_add_one {a r z : ℝ}
    (ha : 0 < a) (hr : 0 < r)
    (hz : |z| ≤ capBoundary a r) :
    capMetricDensity a r z ≤ 1 / Real.sqrt a + 1 := by
  let H : ℝ := capHeight a r z
  let V : ℝ := 1 - capHeightZSlope a r z ^ 2
  have hHpos : 0 < H := by
    dsimp [H]
    exact lt_of_lt_of_le
      (one_div_pos.mpr (Real.sqrt_pos.2 ha))
      (capHeight_ge_base ha hr hz)
  have hV : 0 ≤ V := by
    dsimp [V]
    have hscale := capHeightZSlope_abs_le_scale ha hr hz
    have hc := capSlopeScale_bounds ha hr
    have hZsq : capHeightZSlope a r z ^ 2 ≤ capSlopeScale a r ^ 2 := by
      have hbounds := abs_le.mp hscale
      have hprod :
          0 ≤ (capSlopeScale a r - capHeightZSlope a r z) *
            (capSlopeScale a r + capHeightZSlope a r z) :=
        mul_nonneg (by linarith [hbounds.2]) (by linarith [hbounds.1])
      nlinarith [hprod]
    have hcsq : capSlopeScale a r ^ 2 ≤ 1 := by
      have hprod :
          0 ≤ (1 - capSlopeScale a r) * (1 + capSlopeScale a r) :=
        mul_nonneg (by linarith [hc.2]) (by linarith [hc.1])
      nlinarith [hprod]
    nlinarith [hZsq, hcsq]
  have hroot : Real.sqrt V ≤ 1 := by
    apply (Real.sqrt_le_iff).2
    constructor
    · norm_num
    · dsimp [V]
      nlinarith [sq_nonneg (capHeightZSlope a r z)]
  have hvertical :=
    capMetricDensity_le_height_mul_vertical_sqrt ha hr hz
  have hheight := capHeight_le_base_add_one ha hr hz
  calc
    capMetricDensity a r z ≤ H * Real.sqrt V := by
      simpa [H, V] using hvertical
    _ ≤ H * 1 := mul_le_mul_of_nonneg_left hroot hHpos.le
    _ = H := by ring
    _ ≤ 1 / Real.sqrt a + 1 := hheight

/--
Inside the long middle band of the normalized strip, the vertical graph
slope has magnitude exactly the taper scale. Consequently the area density
has a Gaussian pointwise majorant.
-/
theorem capMetricDensity_middle_le_gaussian {a r s : ℝ}
    (ha : 0 < a) (hr : 0 < r)
    (hs : |s| ≤ 1)
    (hcenter : ¬ |s| ≤ capCornerWidth a r)
    (hmiddle : |s| ≤ 1 - capCornerWidth a r) :
    capMetricDensity a r (capBoundary a r * s) ≤
      (1 / Real.sqrt a + 1) *
        Real.sqrt (2 * capTaperDefect a r) := by
  let B : ℝ := capBoundary a r
  let c : ℝ := capSlopeScale a r
  let δ : ℝ := capTaperDefect a r
  let η : ℝ := capCornerWidth a r
  have hB : 0 < B := by
    dsimp [B]
    exact capBoundary_pos ha hr
  have hstrip : |B * s| ≤ B := by
    rw [abs_mul, abs_of_pos hB]
    calc
      B * |s| ≤ B * 1 := mul_le_mul_of_nonneg_left hs hB.le
      _ = B := by ring
  have hc := capSlopeScale_bounds ha hr
  have hδ : 0 < δ ∧ δ < 1 := by
    dsimp [δ]
    constructor
    · exact Real.exp_pos _
    · have hratio : 0 < r ^ 2 / a := div_pos (sq_pos_of_pos hr) ha
      have harg : -(r ^ 2 / a) / 4 < 0 := by
        exact div_neg_of_neg_of_pos (neg_neg_of_pos hratio) (by norm_num)
      exact Real.exp_lt_one_iff.mpr harg
  have hη : η = capCornerWidth a r := rfl
  have hratio : (B * s) / B = s := by
    dsimp [B]
    field_simp [ne_of_gt (capBoundary_pos ha hr)]
  have hprofile :
      |capProfileSlope (capCornerWidth a r) s| = 1 := by
    have hcenter' : ¬ |(B * s) / B| ≤ η := by
      simpa [hratio, hη] using hcenter
    have hmiddle' : |(B * s) / B| ≤ 1 - η := by
      simpa [hratio, hη] using hmiddle
    have hprofile0 :
        |capProfileSlope η ((B * s) / B)| = 1 :=
      capProfileSlope_abs_eq_one hcenter' hmiddle'
    rw [hratio, hη] at hprofile0
    exact hprofile0
  have hZabs :
      |capHeightZSlope a r (B * s)| = c := by
    unfold capHeightZSlope
    rw [hratio]
    change |capSlopeScale a r *
      capProfileSlope (capCornerWidth a r) s| = capSlopeScale a r
    rw [abs_mul, abs_of_pos (capSlopeScale_bounds ha hr).1, hprofile]
    ring
  have hZsq :
      capHeightZSlope a r (B * s) ^ 2 = c ^ 2 := by
    calc
      capHeightZSlope a r (B * s) ^ 2 =
          |capHeightZSlope a r (B * s)| ^ 2 := by rw [← sq_abs]
      _ = c ^ 2 := by rw [hZabs]
  have hcEq : c = 1 - δ := rfl
  have hmargin :
      1 - capHeightZSlope a r (B * s) ^ 2 = δ * (2 - δ) := by
    rw [hZsq, hcEq]
    ring
  have hVle :
      1 - capHeightZSlope a r (B * s) ^ 2 ≤ 2 * δ := by
    rw [hmargin]
    nlinarith [hδ.1]
  have hroot :
      Real.sqrt (1 - capHeightZSlope a r (B * s) ^ 2) ≤
        Real.sqrt (2 * δ) :=
    Real.sqrt_le_sqrt hVle
  have hstrip' : |capBoundary a r * s| ≤ capBoundary a r := by
    change |B * s| ≤ B
    exact hstrip
  have hHpos : 0 < capHeight a r (B * s) :=
    lt_of_lt_of_le
      (one_div_pos.mpr (Real.sqrt_pos.2 ha))
      (capHeight_ge_base ha hr hstrip')
  have hdensity :=
    capMetricDensity_le_height_mul_vertical_sqrt ha hr hstrip'
  have hheight :=
    capHeight_le_base_add_one ha hr hstrip'
  calc
    capMetricDensity a r (B * s) ≤
        capHeight a r (B * s) *
          Real.sqrt (1 - capHeightZSlope a r (B * s) ^ 2) := hdensity
    _ ≤ capHeight a r (B * s) * Real.sqrt (2 * δ) :=
      mul_le_mul_of_nonneg_left hroot hHpos.le
    _ ≤ (1 / Real.sqrt a + 1) * Real.sqrt (2 * δ) :=
      mul_le_mul_of_nonneg_right hheight (Real.sqrt_nonneg _)


/--
A pointwise envelope for the whole normalized strip. The Gaussian term
controls the long middle band; the extra indicator contribution is only
active in the shrinking central and endpoint smoothing bands.
-/
theorem capNormalizedDensity_le_gaussian_plus_smoothing {a r s : ℝ}
    (ha : 0 < a) (hr : 0 < r) (hs : |s| ≤ 1) :
    capMetricDensity a r (capBoundary a r * s) ≤
      (1 / Real.sqrt a + 1) *
        (Real.sqrt (2 * capTaperDefect a r) +
          if |s| ≤ capCornerWidth a r ∨
              1 - capCornerWidth a r < |s| then 1 else 0) := by
  let K : ℝ := 1 / Real.sqrt a + 1
  let η : ℝ := capCornerWidth a r
  let δ : ℝ := capTaperDefect a r
  have hK : 0 ≤ K := by
    dsimp [K]
    positivity
  have hroot : 0 ≤ Real.sqrt (2 * δ) := Real.sqrt_nonneg _
  by_cases hS : |s| ≤ η ∨ 1 - η < |s|
  · have hB : 0 < capBoundary a r := capBoundary_pos ha hr
    have hstrip : |capBoundary a r * s| ≤ capBoundary a r := by
      rw [abs_mul, abs_of_pos hB]
      calc
        capBoundary a r * |s| ≤ capBoundary a r * 1 :=
          mul_le_mul_of_nonneg_left hs hB.le
        _ = capBoundary a r := by ring
    have hpoint :=
      capMetricDensity_le_base_add_one ha hr hstrip
    simp only [hS, if_pos]
    calc
      capMetricDensity a r (capBoundary a r * s) ≤ K := by
        simpa [K] using hpoint
      _ = K * 1 := by ring
      _ ≤ K * (Real.sqrt (2 * δ) + 1) :=
        mul_le_mul_of_nonneg_left (by linarith [hroot]) hK
  · have hcenter : ¬ |s| ≤ η := by
      intro h
      exact hS (Or.inl h)
    have houter : ¬ 1 - η < |s| := by
      intro h
      exact hS (Or.inr h)
    have hmiddle : |s| ≤ 1 - η := le_of_not_gt houter
    have hmiddleBound :=
      capMetricDensity_middle_le_gaussian ha hr hs hcenter hmiddle
    simpa [K, η, δ, hS] using hmiddleBound


/--
The square root of the taper defect is integrable in the radial coordinate.
Its decay is precisely Gaussian: sqrt(exp(-(r^2/a)/4)) = exp(-(r^2/a)/8).
-/
theorem capTaperSqrt_integrableOn {a : ℝ} (ha : 0 < a) :
    MeasureTheory.IntegrableOn
      (fun r : ℝ => Real.sqrt (2 * capTaperDefect a r))
      (Set.Ioi 0) MeasureTheory.volume := by
  let b : ℝ := 1 / (8 * a)
  have hb : 0 < b := by
    dsimp [b]
    positivity
  have hbase :
      MeasureTheory.IntegrableOn
        (fun r : ℝ => r ^ (0 : ℝ) *
          Real.exp (0 * r - b * r ^ 2))
        (Set.Ioi 0) MeasureTheory.volume :=
    weightedGaussianShift_integrableOn
      (m := 0) (s := 0) (b := b) (by norm_num) hb
  have hgaussian :
      MeasureTheory.IntegrableOn
        (fun r : ℝ => Real.exp (-(b * r ^ 2)))
        (Set.Ioi 0) MeasureTheory.volume := by
    refine hbase.congr_fun ?_ measurableSet_Ioi
    intro r hr
    simp [Real.rpow_zero]
  have hgaussian' :
      MeasureTheory.IntegrableOn
        (fun r : ℝ => Real.exp (-(r ^ 2 / (8 * a))))
        (Set.Ioi 0) MeasureTheory.volume := by
    refine hgaussian.congr_fun ?_ measurableSet_Ioi
    intro r hr
    congr 1
    dsimp [b]
    field_simp [ne_of_gt ha]
    <;> ring
  have hscaled := hgaussian'.const_mul (Real.sqrt 2)
  have hsqrtExp {r : ℝ} :
      Real.sqrt (Real.exp (-(r ^ 2 / a) / 4)) =
        Real.exp (-(r ^ 2 / a) / 8) := by
    apply (Real.sqrt_eq_iff_mul_self_eq
      (Real.exp_nonneg _) (Real.exp_nonneg _)).2
    rw [← Real.exp_add]
    congr 1
    ring
  refine hscaled.congr_fun ?_ measurableSet_Ioi
  intro r hr
  symm
  calc
    Real.sqrt (2 * capTaperDefect a r) =
        Real.sqrt 2 * Real.sqrt (Real.exp (-(r ^ 2 / a) / 4)) := by
      rw [capTaperDefect, Real.sqrt_mul (by norm_num)]
    _ = Real.sqrt 2 * Real.exp (-(r ^ 2 / a) / 8) := by rw [hsqrtExp]
    _ = Real.sqrt 2 * Real.exp (-(r ^ 2 / (8 * a))) := by
      congr 1
      congr 1
      field_simp [ne_of_gt ha]
      <;> ring


/--
For each fixed positive radius, the normalized cap cross-section has finite
area. This follows from measurability and the uniform pointwise height bound.
The radial tail estimate is separate and is supplied by the Gaussian bound.
-/
theorem capNormalizedDensity_integrableOn_Icc {a r : ℝ}
    (ha : 0 < a) (hr : 0 < r) :
    MeasureTheory.IntegrableOn
      (fun s : ℝ => capMetricDensity a r (capBoundary a r * s))
      (Set.Icc (-1) 1) MeasureTheory.volume := by
  let f : ℝ → ℝ := fun s => capMetricDensity a r (capBoundary a r * s)
  have hmeas : Measurable f := by
    fun_prop
  have hbound :
      ∀ᵐ s ∂MeasureTheory.volume.restrict (Set.Icc (-1) 1),
        ‖f s‖ ≤ 1 / Real.sqrt a + 1 := by
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Icc] with s hs
    have hsabs : |s| ≤ 1 :=
      abs_le.mpr ⟨by linarith [hs.1], by linarith [hs.2]⟩
    have hB : 0 < capBoundary a r := capBoundary_pos ha hr
    have hstrip : |capBoundary a r * s| ≤ capBoundary a r := by
      rw [abs_mul, abs_of_pos hB]
      calc
        capBoundary a r * |s| ≤ capBoundary a r * 1 :=
          mul_le_mul_of_nonneg_left hsabs hB.le
        _ = capBoundary a r := by ring
    have hpoint :=
      capMetricDensity_le_base_add_one ha hr hstrip
    have hnonneg : 0 ≤ f s := by
      dsimp [f, capMetricDensity]
      exact Real.sqrt_nonneg _
    simpa [f, Real.norm_eq_abs, abs_of_nonneg hnonneg] using hpoint
  exact MeasureTheory.IntegrableOn.of_bound
    (by finiteness)
    hmeas.aestronglyMeasurable
    (1 / Real.sqrt a + 1)
    hbound




/-! ## Exact matching at the four profile transition curves -/

/-- The profile value agrees at the inner positive transition. -/
theorem capProfile_at_inner_positive {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfile η η = 1 - (3 / 2 : ℝ) * η := by
  have habs : |η| = η := abs_of_pos hη
  rw [capProfile, if_pos (by rw [habs])]
  field_simp [ne_of_gt hη]
  <;> ring

/-- The profile value agrees at the inner negative transition. -/
theorem capProfile_at_inner_negative {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfile η (-η) = 1 - (3 / 2 : ℝ) * η := by
  have habs : |(-η : ℝ)| = η := by
    simpa using abs_of_neg (neg_neg_of_pos hη)
  rw [capProfile, if_pos (by rw [habs])]
  field_simp [ne_of_gt hη]
  <;> ring

/-- The position slope agrees at the inner positive transition. -/
theorem capProfileSlope_at_inner_positive {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileSlope η η = -1 := by
  have habs : |η| = η := abs_of_pos hη
  rw [capProfileSlope, if_pos (by rw [habs])]
  field_simp [ne_of_gt hη]

/-- The position slope agrees at the inner negative transition. -/
theorem capProfileSlope_at_inner_negative {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileSlope η (-η) = 1 := by
  have habs : |(-η : ℝ)| = η := by
    simpa using abs_of_neg (neg_neg_of_pos hη)
  rw [capProfileSlope, if_pos (by rw [habs])]
  field_simp [ne_of_gt hη]

/-- The width slope agrees at the inner positive transition. -/
theorem capProfileWidthSlope_at_inner_positive {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileWidthSlope η η = -(1 / 2 : ℝ) := by
  have habs : |η| = η := abs_of_pos hη
  rw [capProfileWidthSlope, if_pos (by rw [habs])]
  field_simp [ne_of_gt hη]
  <;> ring

/-- The width slope agrees at the inner negative transition. -/
theorem capProfileWidthSlope_at_inner_negative {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileWidthSlope η (-η) = -(1 / 2 : ℝ) := by
  have habs : |(-η : ℝ)| = η := by
    simpa using abs_of_neg (neg_neg_of_pos hη)
  rw [capProfileWidthSlope, if_pos (by rw [habs])]
  field_simp [ne_of_gt hη]
  <;> ring

/-- The profile value agrees at the outer positive transition. -/
theorem capProfile_at_outer_positive {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfile η (1 - η) = η / 2 := by
  have hpos : 0 < 1 - η := by linarith
  have habs : |1 - η| = 1 - η := abs_of_pos hpos
  have hcenter : ¬ |1 - η| ≤ η := by
    intro hle
    rw [habs] at hle
    linarith
  have hmiddle : |1 - η| ≤ 1 - η := by rw [abs_of_pos hpos]
  unfold capProfile
  rw [if_neg hcenter, if_pos hmiddle, habs]
  <;> ring

/-- The profile value agrees at the outer negative transition. -/
theorem capProfile_at_outer_negative {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfile η (-(1 - η)) = η / 2 := by
  have hpos : 0 < 1 - η := by linarith
  have habs : |(-(1 - η) : ℝ)| = 1 - η := by
    simpa using abs_of_neg (neg_neg_of_pos hpos)
  have hcenter : ¬ |-(1 - η)| ≤ η := by
    intro hle
    rw [habs] at hle
    linarith
  have hmiddle : |-(1 - η)| ≤ 1 - η := by rw [habs]
  unfold capProfile
  rw [if_neg hcenter, if_pos hmiddle, habs]
  <;> ring

/-- The position slope agrees at the outer positive transition. -/
theorem capProfileSlope_at_outer_positive {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileSlope η (1 - η) = -1 := by
  have hpos : 0 < 1 - η := by linarith
  have habs : |1 - η| = 1 - η := abs_of_pos hpos
  have hcenter : ¬ |1 - η| ≤ η := by
    intro hle
    rw [habs] at hle
    linarith
  have hmiddle : |1 - η| ≤ 1 - η := by rw [abs_of_pos hpos]
  have hnotneg : ¬ (1 - η : ℝ) < 0 := by linarith
  unfold capProfileSlope
  rw [if_neg hcenter, if_pos hmiddle]
  simp [hnotneg]

/-- The position slope agrees at the outer negative transition. -/
theorem capProfileSlope_at_outer_negative {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileSlope η (-(1 - η)) = 1 := by
  have hpos : 0 < 1 - η := by linarith
  have habs : |(-(1 - η) : ℝ)| = 1 - η := by
    simpa using abs_of_neg (neg_neg_of_pos hpos)
  have hcenter : ¬ |-(1 - η)| ≤ η := by
    intro hle
    rw [habs] at hle
    linarith
  have hmiddle : |-(1 - η)| ≤ 1 - η := by rw [habs]
  have hneg : (-(1 - η) : ℝ) < 0 := by linarith
  unfold capProfileSlope
  rw [if_neg hcenter, if_pos hmiddle, if_pos hneg]

/-- The width slope agrees at the outer positive transition. -/
theorem capProfileWidthSlope_at_outer_positive {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileWidthSlope η (1 - η) = -(1 / 2 : ℝ) := by
  have hpos : 0 < 1 - η := by linarith
  have habs : |1 - η| = 1 - η := abs_of_pos hpos
  have hcenter : ¬ |1 - η| ≤ η := by
    intro hle
    rw [habs] at hle
    linarith
  have hmiddle : |1 - η| ≤ 1 - η := by rw [abs_of_pos hpos]
  unfold capProfileWidthSlope
  rw [if_neg hcenter, if_pos hmiddle]

/-- The width slope agrees at the outer negative transition. -/
theorem capProfileWidthSlope_at_outer_negative {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    capProfileWidthSlope η (-(1 - η)) = -(1 / 2 : ℝ) := by
  have hpos : 0 < 1 - η := by linarith
  have habs : |(-(1 - η) : ℝ)| = 1 - η := by
    simpa using abs_of_neg (neg_neg_of_pos hpos)
  have hcenter : ¬ |-(1 - η)| ≤ η := by
    intro hle
    rw [habs] at hle
    linarith
  have hmiddle : |-(1 - η)| ≤ 1 - η := by rw [habs]
  unfold capProfileWidthSlope
  rw [if_neg hcenter, if_pos hmiddle]


/-! ## Actual differentiability at the cap profile transitions -/

/--
The displayed position-slope formula is the actual derivative of the
piecewise profile at the inner positive transition. The proof joins the
left and right one-sided derivatives.
-/
theorem capProfile_hasDerivAt_inner_positive {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    HasDerivAt (fun s : ℝ => capProfile η s) (-1) η := by
  let f : ℝ → ℝ := fun s => capProfile η s
  let centre : ℝ → ℝ :=
    (fun _ : ℝ => 1 - η) - (fun s : ℝ => s ^ 2 / (2 * η))
  let middle : ℝ → ℝ := (fun _ : ℝ => 1 - η / 2) - id
  have hpoly : HasDerivAt (fun s : ℝ => s ^ 2 / (2 * η)) 1 η := by
    convert (((hasDerivAt_id η).pow 2).div_const (2 * η)) using 1
    · funext s
      simp
    · dsimp [id]
      field_simp [ne_of_gt hη]
      <;> ring
  have hcentre : HasDerivAt centre (-1) η := by
    simpa [centre] using
      (hasDerivAt_const η (1 - η)).sub hpoly
  have hmiddle : HasDerivAt middle (-1) η := by
    simpa [middle] using
      (hasDerivAt_const η (1 - η / 2)).sub (hasDerivAt_id η)
  have hleftEq : f =ᶠ[𝓝[Set.Iio η] η] centre := by
    filter_upwards [eventually_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds
        (Ioi_mem_nhds (show -η < η by linarith))] with s hs hslower
    change s < η at hs
    change -η < s at hslower
    have habs : |s| ≤ η :=
      abs_le.mpr ⟨le_of_lt hslower, le_of_lt hs⟩
    simp [f, centre, capProfile, habs]
    <;> ring
  have hrightEq : f =ᶠ[𝓝[Set.Ioi η] η] middle := by
    filter_upwards [eventually_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds
        (Iio_mem_nhds (show η < 1 - η by linarith))] with s hs hsup
    change η < s at hs
    change s < 1 - η at hsup
    have hspos : 0 < s := lt_trans hη hs
    have habs : |s| = s := abs_of_pos hspos
    have hcentreBranch : ¬ |s| ≤ η := by
      rw [habs]
      exact not_le_of_gt hs
    have hmiddleBranch : |s| ≤ 1 - η := by
      rw [habs]
      exact le_of_lt hsup
    have hcentreBranch' : ¬ s ≤ η := by simpa [habs] using hcentreBranch
    have hmiddleBranch' : s ≤ 1 - η := by simpa [habs] using hmiddleBranch
    simp only [f, capProfile, habs, if_neg hcentreBranch', if_pos hmiddleBranch']
    dsimp [middle]
    <;> ring
  have hleftValue : f η = centre η := by
    change capProfile η η = 1 - η - η ^ 2 / (2 * η)
    rw [capProfile_at_inner_positive hη hηsmall]
    field_simp [ne_of_gt hη]
    <;> ring
  have hrightValue : f η = middle η := by
    change capProfile η η = (1 - η / 2) - η
    rw [capProfile_at_inner_positive hη hηsmall]
    <;> ring
  have hleftOpen : HasDerivWithinAt f (-1) (Set.Iio η) η :=
    hcentre.hasDerivWithinAt.congr_of_eventuallyEq hleftEq hleftValue
  have hrightOpen : HasDerivWithinAt f (-1) (Set.Ioi η) η :=
    hmiddle.hasDerivWithinAt.congr_of_eventuallyEq hrightEq hrightValue
  have hleftClosed : HasDerivWithinAt f (-1) (Set.Iic η) η :=
    hleftOpen.Iic_of_Iio
  have hrightClosed : HasDerivWithinAt f (-1) (Set.Ici η) η :=
    hrightOpen.Ici_of_Ioi
  have hcover : Set.Iic η ∪ Set.Ici η = Set.univ := by
    ext s
    simp only [Set.mem_union, Set.mem_Iic, Set.mem_Ici, Set.mem_univ]
    exact iff_true_intro (le_total s η)
  have hall : HasDerivWithinAt f (-1) Set.univ η := by
    simpa only [hcover] using hleftClosed.union hrightClosed
  simpa [f] using hall.hasDerivAt (by simp)


/--
The displayed position-slope formula is the actual derivative at the
outer positive transition. The middle and outer pieces are joined using
their one-sided derivatives.
-/
theorem capProfile_hasDerivAt_outer_positive {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    HasDerivAt (fun s : ℝ => capProfile η s) (-1) (1 - η) := by
  let s₀ : ℝ := 1 - η
  let f : ℝ → ℝ := fun s => capProfile η s
  let middle : ℝ → ℝ := (fun _ : ℝ => 1 - η / 2) - id
  let linear : ℝ → ℝ := (fun _ : ℝ => 1) - id
  let outer : ℝ → ℝ := fun s => (1 - s) ^ 2 / (2 * η)
  have hηs₀ : η < s₀ := by dsimp [s₀]; linarith
  have hs₀pos : 0 < s₀ := by dsimp [s₀]; linarith
  have hmiddle : HasDerivAt middle (-1) s₀ := by
    simpa [middle] using
      (hasDerivAt_const s₀ (1 - η / 2)).sub (hasDerivAt_id s₀)
  have hlinear : HasDerivAt linear (-1) s₀ := by
    simpa [linear] using (hasDerivAt_const s₀ 1).sub (hasDerivAt_id s₀)
  have houterBase :
      HasDerivAt (fun s : ℝ => (1 - s) ^ 2)
        (-2 * (1 - s₀)) s₀ := by
    convert (hlinear.pow 2) using 1
    · funext s
      simp [linear]
    · dsimp [linear]
      ring
  have houter : HasDerivAt outer (-1) s₀ := by
    have h := houterBase.div_const (2 * η)
    convert h using 1 <;> dsimp [outer, s₀] <;> field_simp [ne_of_gt hη] <;> ring
  have hleftEq : f =ᶠ[𝓝[Set.Iio s₀] s₀] middle := by
    filter_upwards [eventually_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds
        (Ioi_mem_nhds (show η < s₀ by exact hηs₀))] with s hs hslower
    change s < s₀ at hs
    change η < s at hslower
    have hspos : 0 < s := lt_trans hη hslower
    have habs : |s| = s := abs_of_pos hspos
    have hcenterBranch : ¬ |s| ≤ η := by
      rw [habs]
      exact not_le_of_gt hslower
    have hmiddleBranch : |s| ≤ 1 - η := by
      rw [habs]
      exact le_of_lt hs
    have hcenterBranch' : ¬ s ≤ η := by simpa [habs] using hcenterBranch
    have hmiddleBranch' : s ≤ 1 - η := by simpa [habs] using hmiddleBranch
    simp only [f, capProfile, habs, if_neg hcenterBranch', if_pos hmiddleBranch']
    dsimp [middle]
    <;> ring
  have hrightEq : f =ᶠ[𝓝[Set.Ioi s₀] s₀] outer := by
    filter_upwards [eventually_mem_nhdsWithin] with s hs
    change s₀ < s at hs
    have hspos : 0 < s := lt_trans hs₀pos hs
    have habs : |s| = s := abs_of_pos hspos
    have hcenterBranch : ¬ |s| ≤ η := by
      rw [habs]
      exact not_le_of_gt (lt_trans hηs₀ hs)
    have hmiddleBranch : ¬ |s| ≤ 1 - η := by
      rw [habs]
      exact not_le_of_gt (by simpa [s₀] using hs)
    have hcenterBranch' : ¬ s ≤ η := by simpa [habs] using hcenterBranch
    have hmiddleBranch' : ¬ s ≤ 1 - η := by simpa [habs] using hmiddleBranch
    simp [f, outer, capProfile, habs, hcenterBranch', hmiddleBranch']
    <;> ring
  have hleftValue : f s₀ = middle s₀ := by
    change capProfile η (1 - η) = (1 - η / 2) - (1 - η)
    rw [capProfile_at_outer_positive hη hηsmall]
    <;> ring
  have hrightValue : f s₀ = outer s₀ := by
    change capProfile η (1 - η) = (1 - (1 - η)) ^ 2 / (2 * η)
    rw [capProfile_at_outer_positive hη hηsmall]
    field_simp [ne_of_gt hη]
    <;> ring
  have hleftOpen : HasDerivWithinAt f (-1) (Set.Iio s₀) s₀ :=
    hmiddle.hasDerivWithinAt.congr_of_eventuallyEq hleftEq hleftValue
  have hrightOpen : HasDerivWithinAt f (-1) (Set.Ioi s₀) s₀ :=
    houter.hasDerivWithinAt.congr_of_eventuallyEq hrightEq hrightValue
  have hleftClosed : HasDerivWithinAt f (-1) (Set.Iic s₀) s₀ :=
    hleftOpen.Iic_of_Iio
  have hrightClosed : HasDerivWithinAt f (-1) (Set.Ici s₀) s₀ :=
    hrightOpen.Ici_of_Ioi
  have hcover : Set.Iic s₀ ∪ Set.Ici s₀ = Set.univ := by
    ext s
    simp only [Set.mem_union, Set.mem_Iic, Set.mem_Ici, Set.mem_univ]
    exact iff_true_intro (le_total s s₀)
  have hall : HasDerivWithinAt f (-1) Set.univ s₀ := by
    simpa only [hcover] using hleftClosed.union hrightClosed
  have hfinal := hall.hasDerivAt (by simp)
  simpa [f, s₀] using hfinal


/-- The cap profile is even in its position variable. -/
theorem capProfile_even {η s : ℝ} :
    capProfile η (-s) = capProfile η s := by
  simp [capProfile, abs_neg]

/--
Actual differentiability at the inner negative transition. This is obtained
from the positive transition by composing with the reflection s ↦ -s.
-/
theorem capProfile_hasDerivAt_inner_negative {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    HasDerivAt (fun s : ℝ => capProfile η s) 1 (-η) := by
  have hneg : HasDerivAt (fun s : ℝ => -s) (-1) (-η) := by
    simpa using (hasDerivAt_id (-η)).const_sub (0 : ℝ)
  have houterAt : HasDerivAt
      (fun s : ℝ => capProfile η s) (-1) (-(-η)) := by
    simpa using capProfile_hasDerivAt_inner_positive hη hηsmall
  have hcomp : HasDerivAt
      (fun s : ℝ => capProfile η (-s)) 1 (-η) := by
    simpa [Function.comp_def] using houterAt.comp (-η) hneg
  have heven :
      (fun s : ℝ => capProfile η (-s)) =
        (fun s : ℝ => capProfile η s) := by
    funext s
    exact capProfile_even
  rw [heven] at hcomp
  exact hcomp

/--
Actual differentiability at the outer negative transition, again obtained
by reflection from the positive-side result.
-/
theorem capProfile_hasDerivAt_outer_negative {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    HasDerivAt (fun s : ℝ => capProfile η s) 1 (-(1 - η)) := by
  have hneg : HasDerivAt
      (fun s : ℝ => -s) (-1) (-(1 - η)) := by
    simpa using (hasDerivAt_id (-(1 - η))).const_sub (0 : ℝ)
  have houterAt : HasDerivAt
      (fun s : ℝ => capProfile η s) (-1) (-(-(1 - η))) := by
    simpa using capProfile_hasDerivAt_outer_positive hη hηsmall
  have hcomp : HasDerivAt
      (fun s : ℝ => capProfile η (-s)) 1 (-(1 - η)) := by
    simpa [Function.comp_def] using houterAt.comp (-(1 - η)) hneg
  have heven :
      (fun s : ℝ => capProfile η (-s)) =
        (fun s : ℝ => capProfile η s) := by
    funext s
    exact capProfile_even
  rw [heven] at hcomp
  exact hcomp


/--
The rational width term arising from the quadratic pieces has derivative
-1/2 at its matching parameter.
-/
theorem capProfile_widthRationalTerm_hasDerivAt {η : ℝ}
    (hη : 0 < η) :
    HasDerivAt (fun t : ℝ => (η ^ 2 / 2) * t⁻¹) (-(1 / 2 : ℝ)) η := by
  have hinv := (hasDerivAt_id η).inv (ne_of_gt hη)
  have hscaled := HasDerivAt.const_mul (η ^ 2 / 2) hinv
  convert hscaled using 1 <;> dsimp [id] <;>
    field_simp [ne_of_gt hη] <;> ring

/--
The actual width derivative agrees with the prescribed width-slope expression
at the inner positive transition, with the position coordinate held fixed.
-/
theorem capProfile_hasDerivAt_width_inner_positive {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    HasDerivAt (fun t : ℝ => capProfile t η) (-(1 / 2 : ℝ)) η := by
  let f : ℝ → ℝ := fun t => capProfile t η
  let middle : ℝ → ℝ := (fun _ : ℝ => 1 - η) - fun t => t / 2
  let invTerm : ℝ → ℝ := fun t => (η ^ 2 / 2) * t⁻¹
  let centre : ℝ → ℝ := (fun _ : ℝ => 1) - id - invTerm
  have hhalf : HasDerivAt (fun t : ℝ => t / 2) (1 / 2 : ℝ) η := by
    simpa using (hasDerivAt_id η).div_const (2 : ℝ)
  have hmiddle : HasDerivAt middle (-(1 / 2 : ℝ)) η := by
    simpa [middle] using
      (hasDerivAt_const η (1 - η)).sub hhalf
  have hlinear : HasDerivAt ((fun _ : ℝ => 1) - id) (-1) η := by
    simpa using (hasDerivAt_const η 1).sub (hasDerivAt_id η)
  have hcentre : HasDerivAt centre (-(1 / 2 : ℝ)) η := by
    convert hlinear.sub (capProfile_widthRationalTerm_hasDerivAt hη) using 1
    ring
  have hleftEq : f =ᶠ[𝓝[Set.Iio η] η] middle := by
    filter_upwards [eventually_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds hη)] with t ht htpos
    change t < η at ht
    change 0 < t at htpos
    have habs : |η| = η := abs_of_pos hη
    have hcentreBranch : ¬ |η| ≤ t := by
      rw [habs]
      exact not_le_of_gt ht
    have hmiddleBranch : |η| ≤ 1 - t := by
      rw [habs]
      linarith
    have hcentreBranch' : ¬ η ≤ t := by simpa [habs] using hcentreBranch
    have hmiddleBranch' : η ≤ 1 - t := by simpa [habs] using hmiddleBranch
    simp [f, middle, capProfile, habs, hcentreBranch', hmiddleBranch']
  have hrightEq : f =ᶠ[𝓝[Set.Ioi η] η] centre := by
    filter_upwards [eventually_mem_nhdsWithin] with t ht
    change η < t at ht
    have habs : |η| = η := abs_of_pos hη
    have hcentreBranch : |η| ≤ t := by
      rw [habs]
      exact le_of_lt ht
    have hcentreBranch' : η ≤ t := by simpa [habs] using hcentreBranch
    have htpos : 0 < t := lt_trans hη ht
    simp only [f, capProfile, habs, if_pos hcentreBranch']
    dsimp [centre, invTerm, id]
    field_simp [ne_of_gt htpos]
    <;> ring
  have hleftValue : f η = middle η := by
    change capProfile η η = 1 - η - η / 2
    rw [capProfile_at_inner_positive hη hηsmall]
    <;> ring
  have hrightValue : f η = centre η := by
    change capProfile η η =
      1 - η - (η ^ 2 / 2) * η⁻¹
    rw [capProfile_at_inner_positive hη hηsmall]
    field_simp [ne_of_gt hη]
    <;> ring
  have hleftOpen : HasDerivWithinAt f (-(1 / 2 : ℝ)) (Set.Iio η) η :=
    hmiddle.hasDerivWithinAt.congr_of_eventuallyEq hleftEq hleftValue
  have hrightOpen : HasDerivWithinAt f (-(1 / 2 : ℝ)) (Set.Ioi η) η :=
    hcentre.hasDerivWithinAt.congr_of_eventuallyEq hrightEq hrightValue
  have hleftClosed : HasDerivWithinAt f (-(1 / 2 : ℝ)) (Set.Iic η) η :=
    hleftOpen.Iic_of_Iio
  have hrightClosed : HasDerivWithinAt f (-(1 / 2 : ℝ)) (Set.Ici η) η :=
    hrightOpen.Ici_of_Ioi
  have hcover : Set.Iic η ∪ Set.Ici η = Set.univ := by
    ext t
    simp only [Set.mem_union, Set.mem_Iic, Set.mem_Ici, Set.mem_univ]
    exact iff_true_intro (le_total t η)
  have hall : HasDerivWithinAt f (-(1 / 2 : ℝ)) Set.univ η := by
    simpa only [hcover] using hleftClosed.union hrightClosed
  simpa [f] using hall.hasDerivAt (by simp)

/--
The actual width derivative agrees with the prescribed width-slope expression
at the outer positive transition, with the position coordinate held fixed.
-/
theorem capProfile_hasDerivAt_width_outer_positive {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    HasDerivAt (fun t : ℝ => capProfile t (1 - η))
      (-(1 / 2 : ℝ)) η := by
  let s₀ : ℝ := 1 - η
  let f : ℝ → ℝ := fun t => capProfile t s₀
  let middle : ℝ → ℝ := (fun _ : ℝ => η) - fun t => t / 2
  let outer : ℝ → ℝ := fun t => (η ^ 2 / 2) * t⁻¹
  have hs₀pos : 0 < s₀ := by dsimp [s₀]; linarith
  have hηs₀ : η < s₀ := by dsimp [s₀]; linarith
  have hhalf : HasDerivAt (fun t : ℝ => t / 2) (1 / 2 : ℝ) η := by
    simpa using (hasDerivAt_id η).div_const (2 : ℝ)
  have hmiddle : HasDerivAt middle (-(1 / 2 : ℝ)) η := by
    simpa [middle] using
      (hasDerivAt_const η η).sub hhalf
  have houter : HasDerivAt outer (-(1 / 2 : ℝ)) η := by
    simpa [outer] using capProfile_widthRationalTerm_hasDerivAt hη
  have hleftEq : f =ᶠ[𝓝[Set.Iio η] η] middle := by
    filter_upwards [eventually_mem_nhdsWithin] with t ht
    change t < η at ht
    have habs : |s₀| = s₀ := abs_of_pos hs₀pos
    have hcentreBranch : ¬ |s₀| ≤ t := by
      rw [habs]
      exact not_le_of_gt (lt_trans ht hηs₀)
    have hmiddleBranch : |s₀| ≤ 1 - t := by
      rw [habs]
      dsimp [s₀]
      linarith
    have hcentreBranch' : ¬ s₀ ≤ t := by simpa [habs] using hcentreBranch
    have hmiddleBranch' : s₀ ≤ 1 - t := by simpa [habs] using hmiddleBranch
    change capProfile t (1 - η) = η - t / 2
    have habs' : |(1 - η : ℝ)| = 1 - η := abs_of_pos (by linarith)
    have hcenter' : ¬ (1 - η : ℝ) ≤ t := by linarith
    have hmiddle' : (1 - η : ℝ) ≤ 1 - t := by linarith
    simp [capProfile, habs', hcenter', hmiddle']
  have hrightEq : f =ᶠ[𝓝[Set.Ioi η] η] outer := by
    filter_upwards [eventually_mem_nhdsWithin,
      mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hηs₀)] with t ht htupper
    change η < t at ht
    change t < s₀ at htupper
    have habs : |s₀| = s₀ := abs_of_pos hs₀pos
    have hcentreBranch : ¬ |s₀| ≤ t := by
      rw [habs]
      exact not_le_of_gt htupper
    have hmiddleBranch : ¬ |s₀| ≤ 1 - t := by
      rw [habs]
      dsimp [s₀]
      linarith
    have hcentreBranch' : ¬ s₀ ≤ t := by simpa [habs] using hcentreBranch
    have hmiddleBranch' : ¬ s₀ ≤ 1 - t := by simpa [habs] using hmiddleBranch
    have htpos : 0 < t := lt_trans hη ht
    simp only [f, capProfile, habs, if_neg hcentreBranch', if_neg hmiddleBranch']
    dsimp [outer, s₀]
    field_simp [ne_of_gt htpos]
    <;> ring
  have hleftValue : f η = middle η := by
    change capProfile η (1 - η) = η - η / 2
    rw [capProfile_at_outer_positive hη hηsmall]
    <;> ring
  have hrightValue : f η = outer η := by
    change capProfile η (1 - η) = (η ^ 2 / 2) * η⁻¹
    rw [capProfile_at_outer_positive hη hηsmall]
    field_simp [ne_of_gt hη]
    <;> ring
  have hleftOpen : HasDerivWithinAt f (-(1 / 2 : ℝ)) (Set.Iio η) η :=
    hmiddle.hasDerivWithinAt.congr_of_eventuallyEq hleftEq hleftValue
  have hrightOpen : HasDerivWithinAt f (-(1 / 2 : ℝ)) (Set.Ioi η) η :=
    houter.hasDerivWithinAt.congr_of_eventuallyEq hrightEq hrightValue
  have hleftClosed : HasDerivWithinAt f (-(1 / 2 : ℝ)) (Set.Iic η) η :=
    hleftOpen.Iic_of_Iio
  have hrightClosed : HasDerivWithinAt f (-(1 / 2 : ℝ)) (Set.Ici η) η :=
    hrightOpen.Ici_of_Ioi
  have hcover : Set.Iic η ∪ Set.Ici η = Set.univ := by
    ext t
    simp only [Set.mem_union, Set.mem_Iic, Set.mem_Ici, Set.mem_univ]
    exact iff_true_intro (le_total t η)
  have hall : HasDerivWithinAt f (-(1 / 2 : ℝ)) Set.univ η := by
    simpa only [hcover] using hleftClosed.union hrightClosed
  have hfinal := hall.hasDerivAt (by simp)
  simpa [f, s₀] using hfinal

/-- The actual width derivative at the inner negative transition follows by evenness. -/
theorem capProfile_hasDerivAt_width_inner_negative {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    HasDerivAt (fun t : ℝ => capProfile t (-η))
      (-(1 / 2 : ℝ)) η := by
  have hpos := capProfile_hasDerivAt_width_inner_positive hη hηsmall
  have heven :
      (fun t : ℝ => capProfile t (-η)) =
        (fun t : ℝ => capProfile t η) := by
    funext t
    exact capProfile_even
  rw [← heven] at hpos
  exact hpos

/-- The actual width derivative at the outer negative transition follows by evenness. -/
theorem capProfile_hasDerivAt_width_outer_negative {η : ℝ}
    (hη : 0 < η) (hηsmall : η < 1 / 2) :
    HasDerivAt (fun t : ℝ => capProfile t (-(1 - η)))
      (-(1 / 2 : ℝ)) η := by
  have hpos := capProfile_hasDerivAt_width_outer_positive hη hηsmall
  have heven :
      (fun t : ℝ => capProfile t (-(1 - η))) =
        (fun t : ℝ => capProfile t (1 - η)) := by
    funext t
    exact capProfile_even
  rw [← heven] at hpos
  exact hpos


end CosmologicalModel.JoinedSurface
