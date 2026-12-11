import Mathlib

/-!
# The proposed finite-to-infinite curve

This module begins the formalization of

    y(x) = sqrt(a*x^2 - 1/(a*x^2))

in 1+1-dimensional Minkowski space with signature (+,-).

The current theorems establish exact domain and algebraic facts only.
They do not yet formalize the derivative theorem, improper integral,
endpoint behavior, cosmological embedding, or Einstein equations.
-/

namespace CosmologicalModel.Curve

/-- Dimensionless variable u = a*x^2. -/
def u (a x : ℝ) : ℝ := a * x ^ 2

/-- The radicand defining the proposed curve, expressed through u. -/
noncomputable def radicand (u : ℝ) : ℝ := u - 1 / u


/-- The original curve, written using the dimensionless variable u = a*x^2. -/
noncomputable def curve (a x : ℝ) : ℝ := Real.sqrt (radicand (u a x))

/-- The simplified derivative expression on the interior of the domain. -/
noncomputable def curveDerivative (a x : ℝ) : ℝ :=
  a * x * ((u a x) ^ 2 + 1) /
    ((u a x) ^ 2 * Real.sqrt (radicand (u a x)))

/-- The radicand has derivative 1 + u^(-2) away from zero. -/
theorem radicand_hasDerivAt {z : ℝ} (hz : z ≠ 0) :
    HasDerivAt radicand (1 + z ^ (-2 : ℤ)) z := by
  have hinv : HasDerivAt (fun x : ℝ => x⁻¹) (-z ^ (-2 : ℤ)) z :=
    (hasDerivAt_id z).inv hz
  have h := (hasDerivAt_id z).sub hinv
  convert h using 1 <;> simp [radicand, one_div, zpow_neg] <;> ring

/-- The original curve is differentiable at every interior point u = a*x^2 > 1. -/
theorem curve_hasDerivAt {a x : ℝ} (ha : 0 < a) (hu : 1 < u a x) :
    HasDerivAt (curve a) (curveDerivative a x) x := by
  have hUpos : 0 < u a x := by
    unfold u
    positivity
  have hU : HasDerivAt (u a) (2 * a * x) x := by
    unfold u
    convert (hasDerivAt_pow 2 x).const_mul a using 1 <;> ring
  have hRad :
      HasDerivAt (fun z : ℝ => radicand (u a z))
        ((1 + (u a x) ^ (-2 : ℤ)) * (2 * a * x)) x :=
    (radicand_hasDerivAt hUpos.ne).comp x hU
  have hRadpos : 0 < radicand (u a x) := radicand_pos hu
  have hsqrt := HasDerivAt.sqrt hRad hRadpos
  change HasDerivAt (fun z : ℝ => Real.sqrt (radicand (u a z)))
    (curveDerivative a x) x
  convert hsqrt using 1
  unfold curveDerivative
  have hsqrtpos : 0 < Real.sqrt (radicand (u a x)) :=
    Real.sqrt_pos.2 hRadpos
  field_simp [hUpos.ne, hsqrtpos.ne]
  <;> ring

/-- Squaring the curve derivative gives the squared slope used in the length element. -/
theorem curveDerivative_sq {a x : ℝ} (ha : 0 < a) (hu : 1 < u a x) :
    curveDerivative a x ^ 2 = slopeSq a (u a x) := by
  have hUpos : 0 < u a x := by
    unfold u
    positivity
  have hRadpos : 0 < radicand (u a x) := radicand_pos hu
  have hRad : radicand (u a x) ≠ 0 := ne_of_gt hRadpos
  have hsqrt : Real.sqrt (radicand (u a x)) ≠ 0 :=
    (Real.sqrt_pos.2 hRadpos).ne'
  unfold curveDerivative slopeSq
  have hux : a * x ^ 2 = u a x := rfl
  rw [← hux]
  field_simp [hUpos.ne, hRad, hsqrt]
  <;> ring

/-- The squared derivative obtained by differentiating the curve on u > 1. -/
noncomputable def slopeSq (a u : ℝ) : ℝ :=
  a * (u ^ 2 + 1) ^ 2 / (u ^ 2 * (u ^ 2 - 1))

/-- The numerator in the exact identity slopeSq - 1. -/
def slopeNumerator (a u : ℝ) : ℝ :=
  (a - 1) * u ^ 4 + (2 * a + 1) * u ^ 2 + a

/-- For u > 1, the curve radicand is strictly positive. -/
theorem radicand_pos {u : ℝ} (hu : 1 < u) :
    0 < radicand u := by
  have hu0 : 0 < u := by linarith
  have hmul : 1 < u * u := by nlinarith [sq_nonneg (u - 1)]
  have hrecip : 1 / u < u := (div_lt_iff₀ hu0).2 hmul
  unfold radicand
  linarith

/-- At the boundary u = 1, the radicand is exactly zero. -/
theorem radicand_at_boundary : radicand 1 = 0 := by
  norm_num [radicand]

/--
The exact algebraic identity for the squared slope minus one.
The nonzero-denominator hypothesis is stated explicitly.
-/
theorem slopeSq_sub_one (a u : ℝ)
    (hden : u ^ 2 * (u ^ 2 - 1) ≠ 0) :
    slopeSq a u - 1 =
      slopeNumerator a u / (u ^ 2 * (u ^ 2 - 1)) := by
  apply (eq_div_iff hden).2
  unfold slopeSq slopeNumerator
  rw [sub_mul, div_mul_cancel₀ _ hden]
  ring

/--
For a >= 1 and u > 1, the squared slope is strictly greater than one.
Thus the graph is spacelike in the (+,-) convention ds^2 = dx^2 - dy^2,
provided the displayed slope is indeed the derivative of the curve.
-/
theorem slopeSq_gt_one {a u : ℝ}
    (ha : 1 ≤ a) (hu : 1 < u) :
    1 < slopeSq a u := by
  have hu2 : 1 < u ^ 2 := by nlinarith
  have hdenpos : 0 < u ^ 2 * (u ^ 2 - 1) := by positivity
  have hnumpos : 0 < slopeNumerator a u := by
    unfold slopeNumerator
    have ha0 : 0 < a := by linarith
    have hu20 : 0 < u ^ 2 := by positivity
    positivity
  have hid := slopeSq_sub_one a u (ne_of_gt hdenpos)
  have hfrac : 0 < slopeNumerator a u / (u ^ 2 * (u ^ 2 - 1)) :=
    div_pos hnumpos hdenpos
  linarith

end CosmologicalModel.Curve
