import CosmologicalModel.Curve

/-!
# Proper-length density

This module formalizes the induced proper-length density of the spacelike
curve and its full one-dimensional finite/infinite classification. For a > 1,
the truncated integral from any interior point tends to positive infinity.
For a = 1, endpoint and tail comparison estimates prove integrability over
the entire open positive branch. These are one-dimensional curve results;
they do not yet define a three-dimensional spatial volume or an Einstein
equation solution.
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


/-!
## The finite-length endpoint case (a = 1)

For a = 1, the density has an integrable inverse-square-root singularity
at the lower endpoint and an inverse-square tail. The next declarations
formalize both estimates and combine them into integrability on (1, infinity).
-/

/-- The square of the proper-length density at the critical parameter a = 1. -/
theorem properLengthDensity_one_sq {x : ℝ} (hx : 1 < x) :
    properLengthDensity 1 x ^ 2 =
      (3 * x ^ 4 + 1) / (x ^ 4 * (x ^ 4 - 1)) := by
  have hxpos : 0 < x := by linarith
  have hx2 : 1 < x ^ 2 := by nlinarith
  have hux : 1 < u 1 x := by
    simpa [u] using hx2
  have hcurve :
      curveDerivative 1 x ^ 2 = slopeSq 1 (u 1 x) :=
    curveDerivative_sq (by norm_num) hux
  have hradpos : 0 < curveDerivative 1 x ^ 2 - 1 := by
    rw [hcurve]
    exact sub_pos.mpr (slopeSq_gt_one (a := 1) (z := u 1 x) (by norm_num) hux)
  unfold properLengthDensity
  rw [Real.sq_sqrt (le_of_lt hradpos), hcurve]
  change slopeSq 1 (u 1 x) - 1 =
    (3 * x ^ 4 + 1) / (x ^ 4 * (x ^ 4 - 1))
  simp only [u, one_mul]
  unfold slopeSq
  have hx4pos : 0 < x ^ 4 := by positivity
  have hx2 : 1 < x ^ 2 := by nlinarith
  have hx4subpos : 0 < x ^ 4 - 1 := by
    nlinarith [sq_nonneg (x ^ 2 - 1)]
  field_simp [ne_of_gt hx4pos, ne_of_gt hx4subpos]
  <;> ring

/--
Near the lower endpoint, the density is dominated by the integrable
inverse-square-root profile (x - 1)^(-1/2).
-/
theorem properLengthDensity_one_le_endpoint_majorant {x : ℝ}
    (hx : 1 < x) :
    properLengthDensity 1 x ≤ (x - 1) ^ (-1 / 2 : ℝ) := by
  have hxpos : 0 < x := by linarith
  have hsub : 0 < x - 1 := by linarith
  have hx2 : 1 < x ^ 2 := by nlinarith
  have hx4 : 1 < x ^ 4 := by
    nlinarith [sq_nonneg (x ^ 2 - 1)]
  have hx4pos : 0 < x ^ 4 := by positivity
  have hden : 0 < x ^ 4 * (x ^ 4 - 1) := by positivity
  have hnum : 3 * x ^ 4 + 1 ≤ 4 * x ^ 4 := by nlinarith
  have hfactor : 4 * (x - 1) ≤ x ^ 4 - 1 := by
    have hpos : 0 ≤ x ^ 2 + 2 * x + 3 := by positivity
    have hprod :
        0 ≤ (x - 1) ^ 2 * (x ^ 2 + 2 * x + 3) :=
      mul_nonneg (sq_nonneg _) hpos
    nlinarith
  have hratio :
      (3 * x ^ 4 + 1) / (x ^ 4 * (x ^ 4 - 1)) ≤ 1 / (x - 1) := by
    apply (div_le_div_iff₀ hden hsub).2
    have hleft := mul_le_mul_of_nonneg_right hnum (le_of_lt hsub)
    have hright := mul_le_mul_of_nonneg_left hfactor (le_of_lt hx4pos)
    nlinarith
  have hroot :
      (x - 1) ^ (-1 / 2 : ℝ) = (Real.sqrt (x - 1))⁻¹ := by
    rw [show (-1 / 2 : ℝ) = -(1 / 2 : ℝ) by norm_num,
      Real.rpow_neg (le_of_lt hsub), ← Real.sqrt_eq_rpow]
  have hpow :
      ((x - 1) ^ (-1 / 2 : ℝ)) ^ 2 = (x - 1)⁻¹ := by
    rw [hroot, inv_pow, Real.sq_sqrt (le_of_lt hsub)]
  have hsq : properLengthDensity 1 x ^ 2 ≤
      ((x - 1) ^ (-1 / 2 : ℝ)) ^ 2 := by
    rw [properLengthDensity_one_sq hx, hpow]
    simpa [one_div] using hratio
  have hσ : 0 ≤ properLengthDensity 1 x := Real.sqrt_nonneg _
  have hmajor : 0 ≤ (x - 1) ^ (-1 / 2 : ℝ) :=
    Real.rpow_nonneg (le_of_lt hsub) _
  exact (sq_le_sq₀ hσ hmajor).1 hsq

/--
For x ≥ 2, the density is dominated by 3 / x^2, an integrable tail.
-/
theorem properLengthDensity_one_le_tail_majorant {x : ℝ}
    (hx : 2 ≤ x) :
    properLengthDensity 1 x ≤ 3 / x ^ 2 := by
  have hxpos : 0 < x := by linarith
  have hx2 : 2 ≤ x ^ 4 := by nlinarith [sq_nonneg (x ^ 2 - 4)]
  have hx4pos : 0 < x ^ 4 := by positivity
  have hx4subpos : 0 < x ^ 4 - 1 := by linarith
  have hnum : 3 * x ^ 4 + 1 ≤ 4 * x ^ 4 := by linarith
  have hfactor : x ^ 4 / 2 ≤ x ^ 4 - 1 := by linarith
  have hratio :
      (3 * x ^ 4 + 1) / (x ^ 4 * (x ^ 4 - 1)) ≤ 8 / x ^ 4 := by
    calc
      (3 * x ^ 4 + 1) / (x ^ 4 * (x ^ 4 - 1))
          ≤ (4 * x ^ 4) / (x ^ 4 * (x ^ 4 - 1)) := by
            gcongr
      _ = 4 / (x ^ 4 - 1) := by
            field_simp [ne_of_gt hx4pos]
      _ ≤ 8 / x ^ 4 := by
            apply (div_le_div_iff₀ hx4subpos hx4pos).2
            nlinarith
  have hpow : (3 / x ^ 2) ^ 2 = 9 / x ^ 4 := by
    field_simp [ne_of_gt hxpos]
    <;> ring
  have hsq : properLengthDensity 1 x ^ 2 ≤ (3 / x ^ 2) ^ 2 := by
    rw [properLengthDensity_one_sq (by linarith), hpow]
    have hx4pos' : 0 < x ^ 4 := by positivity
    have hle : 8 / x ^ 4 ≤ 9 / x ^ 4 := by
      exact div_le_div_of_nonneg_right (by norm_num) (le_of_lt hx4pos')
    exact hratio.trans hle
  have hσ : 0 ≤ properLengthDensity 1 x := Real.sqrt_nonneg _
  have hmajor : 0 ≤ 3 / x ^ 2 := by positivity
  exact (sq_le_sq₀ hσ hmajor).1 hsq

/--
At the critical parameter a = 1, the proper-length density is integrable
on the entire open positive branch (1, infinity). The proof splits the domain
at x = 2, using an inverse-square-root majorant near the endpoint and an
inverse-square majorant on the tail.
-/
theorem properLengthDensity_one_integrableOn :
    MeasureTheory.IntegrableOn (properLengthDensity 1) (Set.Ioi 1) MeasureTheory.volume := by
  have hmeas : Measurable (properLengthDensity 1) := by
    unfold properLengthDensity curveDerivative radicand u
    fun_prop
  have hnearMajorBase :
      IntervalIntegrable (fun t : ℝ => t ^ (-1 / 2 : ℝ)) MeasureTheory.volume 0 1 :=
    intervalIntegral.intervalIntegrable_rpow' (by norm_num)
  have hnearMajorShift :
      IntervalIntegrable (fun x : ℝ => (x - 1) ^ (-1 / 2 : ℝ))
        MeasureTheory.volume 1 2 := by
    convert hnearMajorBase.comp_sub_right 1 using 1 <;> norm_num
  have hnearMajor :
      MeasureTheory.IntegrableOn (fun x : ℝ => (x - 1) ^ (-1 / 2 : ℝ))
        (Set.Ioc 1 2) MeasureTheory.volume := by
    exact (intervalIntegrable_iff_integrableOn_Ioc_of_le (by norm_num)).1
      hnearMajorShift
  have hnear : MeasureTheory.IntegrableOn (properLengthDensity 1) (Set.Ioc 1 2) MeasureTheory.volume := by
    refine hnearMajor.mono' hmeas.aestronglyMeasurable ?_
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioc] with x hx
    have hbound := properLengthDensity_one_le_endpoint_majorant hx.1
    have hσ : 0 ≤ properLengthDensity 1 x := Real.sqrt_nonneg _
    have hmajor : 0 ≤ (x - 1) ^ (-1 / 2 : ℝ) :=
      Real.rpow_nonneg (by linarith [hx.1]) _
    simpa only [Real.norm_eq_abs, abs_of_nonneg hσ, abs_of_nonneg hmajor] using hbound
  have htailMajor :
      MeasureTheory.IntegrableOn (fun x : ℝ => 3 * x ^ (-2 : ℝ)) (Set.Ioi 2) MeasureTheory.volume :=
    (integrableOn_Ioi_rpow_of_lt (by norm_num) (by norm_num)).const_mul 3
  have htail : MeasureTheory.IntegrableOn (properLengthDensity 1) (Set.Ioi 2) MeasureTheory.volume := by
    refine htailMajor.mono' hmeas.aestronglyMeasurable ?_
    filter_upwards [MeasureTheory.ae_restrict_mem measurableSet_Ioi] with x hx
    have hbound := properLengthDensity_one_le_tail_majorant hx.le
    have hpow : x ^ (-2 : ℝ) = x⁻¹ ^ 2 := by
      rw [Real.rpow_neg_eq_inv_rpow, Real.rpow_two]
    have hmajor_nonneg : 0 ≤ 3 * x ^ (-2 : ℝ) := by
      rw [hpow]
      positivity
    have hmajor_eq : 3 * x ^ (-2 : ℝ) = 3 / x ^ 2 := by
      rw [hpow]
      ring
    have hσ : 0 ≤ properLengthDensity 1 x := Real.sqrt_nonneg _
    simpa only [Real.norm_eq_abs, abs_of_nonneg hσ,
      abs_of_nonneg hmajor_nonneg, hmajor_eq] using hbound
  have hUnion : Set.Ioc (1 : ℝ) 2 ∪ Set.Ioi 2 = Set.Ioi 1 := by
    ext x
    simp only [Set.mem_union, Set.mem_Ioc, Set.mem_Ioi]
    constructor
    · rintro (⟨h₁, h₂⟩ | h₂) <;> linarith
    · intro h
      by_cases h₂ : x ≤ 2
      · exact Or.inl ⟨h, h₂⟩
      · exact Or.inr (lt_of_not_ge h₂)
  rw [← hUnion]
  exact hnear.union htail

end CosmologicalModel.Length
