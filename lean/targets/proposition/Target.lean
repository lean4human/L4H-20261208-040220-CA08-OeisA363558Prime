import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Analysis.Complex.Basic

/-- Hanna's OEIS A363558 formula for the coefficients at primes greater than three. -/
def wishpool_target_prop : Prop :=
  let a (m : ℕ) : ℂ :=
    (∑ j ∈ Finset.range (m + 1),
      PowerSeries.coeff m ((PowerSeries.X : PowerSeries ℂ) ^ j *
        (PowerSeries.C (2 : ℂ) + PowerSeries.X ^ j) ^ (2 * j))) +
    ∑ k ∈ Finset.Icc 1 m,
      PowerSeries.coeff m ((PowerSeries.X : PowerSeries ℂ) ^ (2 * k ^ 2 - k) *
        ((1 + PowerSeries.C (2 : ℂ) * PowerSeries.X ^ k) ^ (2 * k))⁻¹)
  ∀ p : ℕ, p.Prime → 3 < p → a p = (p : ℂ) * (2 : ℂ) ^ (p - 1) + (4 : ℂ) ^ p
