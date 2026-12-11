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
  have hden' : u ^ 4 - u ^ 2 ≠ 0 := by
    convert hden using 1 <;> ring
  apply (eq_div_iff hden).2
  unfold slopeSq slopeNumerator
  field_simp [hden, hden']
  <;> ring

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
