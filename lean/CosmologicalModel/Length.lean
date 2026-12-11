import CosmologicalModel.Curve

/-!
# Proper-length density

This module begins the separate improper-length analysis. It defines the
induced proper-length density of the spacelike curve and proves a uniform
positive lower bound when a > 1. The lower bound is a pointwise statement;
divergence of the improper integral is a separate theorem and is not claimed
here.
-/

namespace CosmologicalModel.Length

open CosmologicalModel.Curve

/-- The induced proper-length density along the curve. -/
noncomputable def properLengthDensity (a x : ℝ) : ℝ :=
  Real.sqrt (curveDerivative a x ^ 2 - 1)

/--
For a > 1 and u > 1, the excess of the squared slope over the null value
is strictly larger than a - 1.
-/
theorem slopeSq_sub_one_gt_a_sub_one {a z : ℝ}
    (ha : 1 < a) (hz : 1 < z) :
    a - 1 < slopeSq a z - 1 := by
  have hz2 : 1 < z ^ 2 := by
    nlinarith
  have hdenpos : 0 < z ^ 2 * (z ^ 2 - 1) := by
    positivity
  have hdiff :
      slopeNumerator a z - (a - 1) * (z ^ 2 * (z ^ 2 - 1)) =
        a * (3 * z ^ 2 + 1) := by
    unfold slopeNumerator
    ring
  have hpos : 0 < a * (3 * z ^ 2 + 1) :=
    mul_pos (by linarith) (by positivity)
  rw [slopeSq_sub_one a z (ne_of_gt hdenpos)]
  apply (lt_div_iff₀ hdenpos).2
  nlinarith

/--
For every a > 1, the proper-length density is bounded below by the
positive constant sqrt(a - 1) throughout the interior of the curve's domain.
-/
theorem properLengthDensity_gt_const {a x : ℝ}
    (ha : 1 < a) (hu : 1 < u a x) :
    Real.sqrt (a - 1) < properLengthDensity a x := by
  unfold properLengthDensity
  rw [curveDerivative_sq (by linarith) hu]
  exact Real.sqrt_lt_sqrt (by linarith)
    (slopeSq_sub_one_gt_a_sub_one ha hu)


/--
On every compact interval contained in the interior domain, the proper-length
integral is bounded below by the constant-density integral. This is the
finite-interval comparison needed for the later improper-divergence theorem.
The interval-integrability hypothesis is explicit and will be discharged by a
separate continuity argument.
-/
theorem properLength_integral_lower_bound {a x₀ R : ℝ}
    (ha : 1 < a) (h₀R : x₀ ≤ R)
    (hdom : ∀ x ∈ Set.uIcc x₀ R, 1 < u a x)
    (hInt : IntervalIntegrable (properLengthDensity a) MeasureTheory.volume x₀ R) :
    Real.sqrt (a - 1) * (R - x₀) ≤
      ∫ x in x₀..R, properLengthDensity a x := by
  calc
    Real.sqrt (a - 1) * (R - x₀) =
        ∫ x in x₀..R, Real.sqrt (a - 1) := by
          simp [mul_comm]
    _ ≤ ∫ x in x₀..R, properLengthDensity a x :=
      intervalIntegral.integral_mono_on h₀R
        intervalIntegrable_const hInt
        (fun x hx => le_of_lt (properLengthDensity_gt_const ha (hdom x hx)))

end CosmologicalModel.Length
