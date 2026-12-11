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
    (hdom : ∀ x ∈ Set.Icc x₀ R, 1 < u a x)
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


/--
The proper-length density is continuous on every closed interval lying
strictly inside the positive branch. This supplies the local integrability
hypothesis needed for interval-integral comparison.
-/
theorem properLengthDensity_continuousOn {a x₀ R : ℝ}
    (hdom : ∀ x ∈ Set.Icc x₀ R, 1 < u a x) :
    ContinuousOn (properLengthDensity a) (Set.Icc x₀ R) := by
  let s : Set ℝ := Set.Icc x₀ R
  have hU : ContinuousOn (u a) s := by
    change ContinuousOn (fun x : ℝ => a * x ^ 2) s
    exact continuousOn_const.mul (continuousOn_id.pow 2)
  have hU_ne : ∀ x ∈ s, u a x ≠ 0 := by
    intro x hx
    have hxdom := hdom x hx
    exact ne_of_gt (by linarith)
  have hrad : ContinuousOn (fun x : ℝ => radicand (u a x)) s := by
    change ContinuousOn (fun x : ℝ => u a x - 1 / u a x) s
    exact hU.sub (continuousOn_const.div hU hU_ne)
  have hsqrt : ContinuousOn
      (fun x : ℝ => Real.sqrt (radicand (u a x))) s := by
    simpa only [Function.comp_def] using
      Real.continuous_sqrt.comp_continuousOn hrad
  have hUpow : ContinuousOn (fun x : ℝ => (u a x) ^ 2) s :=
    hU.pow 2
  have hsum : ContinuousOn (fun x : ℝ => (u a x) ^ 2 + 1) s :=
    hUpow.add continuousOn_const
  have hnum : ContinuousOn
      (fun x : ℝ => a * x * ((u a x) ^ 2 + 1)) s :=
    (continuousOn_const.mul continuousOn_id).mul hsum
  have hden : ContinuousOn
      (fun x : ℝ => (u a x) ^ 2 * Real.sqrt (radicand (u a x))) s :=
    hUpow.mul hsqrt
  have hder : ContinuousOn (curveDerivative a) s := by
    change ContinuousOn
      (fun x : ℝ =>
        (a * x * ((u a x) ^ 2 + 1)) /
          ((u a x) ^ 2 * Real.sqrt (radicand (u a x)))) s
    exact hnum.div hden (by
      intro x hx
      have hxdom := hdom x hx
      have hUpos : 0 < u a x := by linarith
      have hradpos : 0 < radicand (u a x) := radicand_pos hxdom
      exact ne_of_gt
        (mul_pos (pow_pos hUpos 2) (Real.sqrt_pos.2 hradpos)))
  have hderSq : ContinuousOn
      (fun x : ℝ => curveDerivative a x ^ 2) s :=
    hder.pow 2
  have hinner : ContinuousOn
      (fun x : ℝ => curveDerivative a x ^ 2 - 1) s :=
    hderSq.sub continuousOn_const
  change ContinuousOn
    (fun x : ℝ => Real.sqrt (curveDerivative a x ^ 2 - 1)) s
  exact Real.continuous_sqrt.comp_continuousOn hinner

/--
For a > 1, starting at any positive interior point, the truncated proper
length tends to +infinity as its upper endpoint tends to +infinity.
This is the actual improper-integral comparison theorem; compact-interval
integrability is discharged by continuity rather than assumed.
-/
theorem properLength_integral_tendsto_atTop {a x₀ : ℝ}
    (ha : 1 < a) (hx₀ : 0 < x₀) (hu₀ : 1 < u a x₀) :
    Filter.Tendsto
      (fun R : ℝ => ∫ x in x₀..R, properLengthDensity a x)
      Filter.atTop Filter.atTop := by
  have hc : 0 < Real.sqrt (a - 1) :=
    Real.sqrt_pos.2 (by linarith)
  refine Filter.tendsto_atTop.2 ?_
  intro b
  refine Filter.eventually_atTop.2
    ⟨x₀ + (|b| + 1) / Real.sqrt (a - 1), ?_⟩
  intro R hR
  have hx₀R : x₀ ≤ R := by
    have hnonneg : 0 ≤ (|b| + 1) / Real.sqrt (a - 1) :=
      div_nonneg (by positivity) hc.le
    linarith
  have hdom : ∀ x ∈ Set.Icc x₀ R, 1 < u a x := by
    intro x hx
    rcases hx with ⟨hx₀x, hxR⟩
    have hsum : 0 ≤ x + x₀ := by linarith
    have hprod : 0 ≤ (x - x₀) * (x + x₀) :=
      mul_nonneg (sub_nonneg.mpr hx₀x) hsum
    have hsquare : x₀ ^ 2 ≤ x ^ 2 := by nlinarith
    change 1 < a * x₀ ^ 2 at hu₀
    change 1 < a * x ^ 2
    have ha0 : 0 < a := by linarith
    nlinarith [mul_nonneg ha0.le (sub_nonneg.mpr hsquare)]
  have hcont := properLengthDensity_continuousOn
    (a := a) (x₀ := x₀) (R := R) hdom
  have hInt : IntervalIntegrable
      (properLengthDensity a) MeasureTheory.volume x₀ R :=
    ContinuousOn.intervalIntegrable_of_Icc hx₀R hcont
  have hcomp := properLength_integral_lower_bound ha hx₀R hdom hInt
  have hquot : (|b| + 1) / Real.sqrt (a - 1) ≤ R - x₀ := by
    linarith
  have hscale : b + 1 ≤ Real.sqrt (a - 1) * (R - x₀) := by
    have hmul := (div_le_iff₀ hc).1 hquot
    calc
      b + 1 ≤ |b| + 1 := by linarith [le_abs_self b]
      _ ≤ (R - x₀) * Real.sqrt (a - 1) := hmul
      _ = Real.sqrt (a - 1) * (R - x₀) := by ring
  have hstrict : b <
      Real.sqrt (a - 1) * (R - x₀) := by linarith
  exact le_trans (le_of_lt hstrict) hcomp

end CosmologicalModel.Length
