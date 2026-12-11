import Mathlib

/-!
# The proposed finite-to-infinite curve

The curve is formalized in 1+1-dimensional Minkowski space with signature (+,-).
This module proves its domain positivity, exact derivative, squared-slope
identity, and spacelike character. Improper-length convergence is a separate
analytic development and is not certified by these declarations.
-/

namespace CosmologicalModel.Curve

/-- Dimensionless variable u = a*x^2. -/
def u (a x : ℝ) : ℝ := a * x ^ 2

/-- The radicand defining the proposed curve, expressed through u. -/
noncomputable def radicand (u : ℝ) : ℝ := u - 1 / u

/-- The original curve. -/
noncomputable def curve (a x : ℝ) : ℝ :=
  Real.sqrt (radicand (u a x))

/-- The squared derivative expression in the dimensionless variable. -/
noncomputable def slopeSq (a u : ℝ) : ℝ :=
  a * (u ^ 2 + 1) ^ 2 / (u ^ 2 * (u ^ 2 - 1))

/-- The numerator in the exact identity slopeSq - 1. -/
def slopeNumerator (a u : ℝ) : ℝ :=
  (a - 1) * u ^ 4 + (2 * a + 1) * u ^ 2 + a

/-- The simplified derivative expression on the interior of the domain. -/
noncomputable def curveDerivative (a x : ℝ) : ℝ :=
  a * x * ((u a x) ^ 2 + 1) /
    ((u a x) ^ 2 * Real.sqrt (radicand (u a x)))

/-- For u > 1, the curve radicand is strictly positive. -/
theorem radicand_pos {z : ℝ} (hz : 1 < z) :
    0 < radicand z := by
  have hz0 : 0 < z := by linarith
  have hmul : 1 < z * z := by nlinarith [sq_nonneg (z - 1)]
  have hrecip : 1 / z < z := (div_lt_iff₀ hz0).2 hmul
  unfold radicand
  linarith

/-- At the boundary u = 1, the radicand is exactly zero. -/
theorem radicand_at_boundary : radicand 1 = 0 := by
  norm_num [radicand]

/-- The radicand has derivative 1 + u^(-2) away from zero. -/
theorem radicand_hasDerivAt {z : ℝ} (hz : z ≠ 0) :
    HasDerivAt radicand (1 + z⁻¹ ^ 2) z := by
  unfold radicand
  convert (hasDerivAt_id z).sub ((hasDerivAt_id z).inv hz) using 1
  · funext w
    simp [id, one_div]
  · field_simp [hz]
    simp only [id]
    ring

/-- The original curve is differentiable at every interior point u = a*x^2 > 1. -/
theorem curve_hasDerivAt {a x : ℝ} (ha : 0 < a) (hu : 1 < u a x) :
    HasDerivAt (curve a) (curveDerivative a x) x := by
  have hUpos : 0 < u a x := by
    linarith
  have hU : HasDerivAt (u a) (2 * a * x) x := by
    unfold u
    convert (hasDerivAt_pow 2 x).const_mul a using 1 <;> ring
  have hRad :
      HasDerivAt (fun z : ℝ => radicand (u a z))
        ((1 + (u a x)⁻¹ ^ 2) * (2 * a * x)) x :=
    (radicand_hasDerivAt (ne_of_gt hUpos)).comp x hU
  have hRadpos : 0 < radicand (u a x) := radicand_pos hu
  have hsqrt := HasDerivAt.sqrt hRad (ne_of_gt hRadpos)
  change HasDerivAt (fun z : ℝ => Real.sqrt (radicand (u a z)))
    (curveDerivative a x) x
  convert hsqrt using 1
  unfold curveDerivative
  have hsqrtpos : 0 < Real.sqrt (radicand (u a x)) :=
    Real.sqrt_pos.2 hRadpos
  field_simp [hUpos.ne, hsqrtpos.ne]
  <;> ring

/-!
The manuscript's x-domain is exactly the positive interior branch u > 1.
-/
theorem u_at_boundary {a : ℝ} (ha : 0 < a) :
    u a (1 / Real.sqrt a) = 1 := by
  unfold u
  rw [div_pow, Real.sq_sqrt (le_of_lt ha)]
  field_simp [ne_of_gt ha]
  <;> ring

theorem interior_domain_conditions {a x : ℝ}
    (ha : 0 < a) (hx : 1 / Real.sqrt a < x) :
    0 < x ∧ 1 < u a x := by
  have hsqrt : 0 < Real.sqrt a := Real.sqrt_pos.2 ha
  have hxpos : 0 < x := by
    have hboundary : 0 < 1 / Real.sqrt a := div_pos one_pos hsqrt
    linarith
  have hmul : 1 < x * Real.sqrt a :=
    (div_lt_iff₀ hsqrt).1 hx
  have hsq : 1 < (x * Real.sqrt a) ^ 2 := by
    nlinarith
  have hxa : (x * Real.sqrt a) ^ 2 = a * x ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (le_of_lt ha)]
    ring
  refine ⟨hxpos, ?_⟩
  change 1 < a * x ^ 2
  rw [← hxa]
  exact hsq

/-!
The expression of the curve as a quotient of square roots used in the paper
is algebraically equivalent to its defining radicand.
-/
theorem curve_eq_sqrt_ratio {a x : ℝ} (hu : 1 < u a x) :
    curve a x =
      Real.sqrt ((u a x) ^ 2 - 1) / Real.sqrt (u a x) := by
  let U : ℝ := u a x
  have hUpos : 0 < U := by
    dsimp [U]
    linarith
  have hRadpos : 0 < radicand U := by
    exact radicand_pos (by dsimp [U] at hu ⊢; exact hu)
  have hU2subpos : 0 < U ^ 2 - 1 := by
    dsimp [U] at hu ⊢
    nlinarith [hu]
  have hRad : radicand U = (U ^ 2 - 1) / U := by
    unfold radicand
    field_simp [ne_of_gt hUpos]
    <;> ring
  have hA2 :
      Real.sqrt (radicand U) ^ 2 = radicand U :=
    Real.sq_sqrt (le_of_lt hRadpos)
  have hNum2 :
      Real.sqrt (U ^ 2 - 1) ^ 2 = U ^ 2 - 1 :=
    Real.sq_sqrt (le_of_lt hU2subpos)
  have hDen2 : Real.sqrt U ^ 2 = U :=
    Real.sq_sqrt (le_of_lt hUpos)
  have hB2 :
      (Real.sqrt (U ^ 2 - 1) / Real.sqrt U) ^ 2 =
        radicand U := by
    calc
      (Real.sqrt (U ^ 2 - 1) / Real.sqrt U) ^ 2
          = (U ^ 2 - 1) / U := by rw [div_pow, hNum2, hDen2]
      _ = radicand U := hRad.symm
  have hApos : 0 < Real.sqrt (radicand U) :=
    Real.sqrt_pos.2 hRadpos
  have hBpos :
      0 < Real.sqrt (U ^ 2 - 1) / Real.sqrt U :=
    div_pos (Real.sqrt_pos.2 hU2subpos) (Real.sqrt_pos.2 hUpos)
  change Real.sqrt (radicand U) =
    Real.sqrt (U ^ 2 - 1) / Real.sqrt U
  nlinarith [hA2, hB2]

/-!
On the positive branch, the derivative expression above is equivalent to
the compact form displayed in the manuscript.
-/
theorem curveDerivative_simplified {a x : ℝ}
    (ha : 0 < a) (hx : 0 < x) (hu : 1 < u a x) :
    curveDerivative a x =
      Real.sqrt a * ((u a x) ^ 2 + 1) /
        (u a x * Real.sqrt ((u a x) ^ 2 - 1)) := by
  let U : ℝ := u a x
  have hUpos : 0 < U := by
    dsimp [U]
    linarith
  have hRadpos : 0 < radicand U := by
    exact radicand_pos (by dsimp [U] at hu ⊢; exact hu)
  have hU2subpos : 0 < U ^ 2 - 1 := by
    dsimp [U] at hu ⊢
    nlinarith [hu]
  have hRad : radicand U = (U ^ 2 - 1) / U := by
    unfold radicand
    field_simp [ne_of_gt hUpos]
    <;> ring
  have hax : (a * x) ^ 2 = a * U := by
    dsimp [U, u]
    ring
  have hleftpos : 0 < Real.sqrt a * U * Real.sqrt (radicand U) :=
    mul_pos (mul_pos (Real.sqrt_pos.2 ha) hUpos)
      (Real.sqrt_pos.2 hRadpos)
  have hrightpos : 0 < a * x * Real.sqrt (U ^ 2 - 1) :=
    mul_pos (mul_pos ha hx) (Real.sqrt_pos.2 hU2subpos)
  have hsq :
      (Real.sqrt a * U * Real.sqrt (radicand U)) ^ 2 =
        (a * x * Real.sqrt (U ^ 2 - 1)) ^ 2 := by
    calc
      (Real.sqrt a * U * Real.sqrt (radicand U)) ^ 2
          = (Real.sqrt a) ^ 2 * U ^ 2 * (Real.sqrt (radicand U)) ^ 2 := by ring
      _ = a * U ^ 2 * radicand U := by
        rw [Real.sq_sqrt (le_of_lt ha), Real.sq_sqrt (le_of_lt hRadpos)]
      _ = a * U * (U ^ 2 - 1) := by
        rw [hRad]
        field_simp [ne_of_gt hUpos]
        <;> ring
      _ = (a * x) ^ 2 * (U ^ 2 - 1) := by rw [← hax]
      _ = (a * x) ^ 2 * (Real.sqrt (U ^ 2 - 1)) ^ 2 := by
        rw [Real.sq_sqrt (le_of_lt hU2subpos)]
      _ = (a * x * Real.sqrt (U ^ 2 - 1)) ^ 2 := by ring
  have hcross :
      Real.sqrt a * U * Real.sqrt (radicand U) =
        a * x * Real.sqrt (U ^ 2 - 1) := by
    nlinarith [hsq]
  change
    (a * x * (U ^ 2 + 1) /
      (U ^ 2 * Real.sqrt (radicand U))) =
    Real.sqrt a * (U ^ 2 + 1) /
      (U * Real.sqrt (U ^ 2 - 1))
  apply (div_eq_div_iff
    (mul_ne_zero (pow_ne_zero 2 (ne_of_gt hUpos))
      (ne_of_gt (Real.sqrt_pos.2 hRadpos)))
    (mul_ne_zero (ne_of_gt hUpos)
      (ne_of_gt (Real.sqrt_pos.2 hU2subpos)))).2
  linear_combination -(U ^ 2 + 1) * U * hcross

/-- Squaring the curve derivative gives the squared slope expression. -/
theorem curveDerivative_sq {a x : ℝ} (ha : 0 < a) (hu : 1 < u a x) :
    curveDerivative a x ^ 2 = slopeSq a (u a x) := by
  have hUpos : 0 < u a x := by
    linarith
  have hRadpos : 0 < radicand (u a x) := radicand_pos hu
  have hRad : radicand (u a x) = ((u a x) ^ 2 - 1) / (u a x) := by
    unfold radicand
    field_simp [ne_of_gt hUpos]
    <;> ring
  have hU2sub : (u a x) ^ 2 - 1 ≠ 0 := by
    have hpos : 0 < (u a x) ^ 2 - 1 := by nlinarith [hu]
    exact ne_of_gt hpos
  have hsquare := Real.sq_sqrt (le_of_lt hRadpos)
  have hden :
      (u a x ^ 2 * Real.sqrt (radicand (u a x))) ^ 2 =
        (u a x ^ 2) ^ 2 * radicand (u a x) := by
    rw [mul_pow, hsquare]
  have hnum :
      (a * x * ((u a x) ^ 2 + 1)) ^ 2 =
        (a * x) ^ 2 * ((u a x) ^ 2 + 1) ^ 2 := by
    rw [mul_pow]
  have hax : (a * x) ^ 2 = a * u a x := by
    calc
      (a * x) ^ 2 = a * (a * x ^ 2) := by ring
      _ = a * u a x := rfl
  unfold curveDerivative slopeSq
  rw [div_pow, hnum, hden, hRad, hax]
  field_simp [ne_of_gt ha, ne_of_gt hUpos, hU2sub]
  <;> ring

/--
The exact algebraic identity for the squared slope minus one.
The nonzero-denominator hypothesis is stated explicitly.
-/
theorem slopeSq_sub_one (a z : ℝ)
    (hden : z ^ 2 * (z ^ 2 - 1) ≠ 0) :
    slopeSq a z - 1 =
      slopeNumerator a z / (z ^ 2 * (z ^ 2 - 1)) := by
  apply (eq_div_iff hden).2
  unfold slopeSq slopeNumerator
  rw [sub_mul, div_mul_cancel₀ _ hden]
  ring

/-- For a >= 1 and u > 1, the squared slope is strictly greater than one. -/
theorem slopeSq_gt_one {a z : ℝ}
    (ha : 1 ≤ a) (hz : 1 < z) :
    1 < slopeSq a z := by
  have hz2 : 1 < z ^ 2 := by nlinarith
  have hdenpos : 0 < z ^ 2 * (z ^ 2 - 1) := by positivity
  have hnumpos : 0 < slopeNumerator a z := by
    unfold slopeNumerator
    have ha0 : 0 < a := by linarith
    have hz20 : 0 < z ^ 2 := by positivity
    positivity
  have hid := slopeSq_sub_one a z (ne_of_gt hdenpos)
  have hfrac : 0 < slopeNumerator a z / (z ^ 2 * (z ^ 2 - 1)) :=
    div_pos hnumpos hdenpos
  linarith

/-- The actual curve has spacelike tangent for a >= 1 and u > 1. -/
theorem curve_spacelike {a x : ℝ}
    (ha : 1 ≤ a) (hu : 1 < u a x) :
    1 < curveDerivative a x ^ 2 := by
  rw [curveDerivative_sq (by linarith) hu]
  exact slopeSq_gt_one ha hu

end CosmologicalModel.Curve
