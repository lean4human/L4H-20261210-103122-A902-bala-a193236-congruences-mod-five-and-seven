import Mathlib

open scoped BigOperators

/-- The series inside the reciprocal cube root in OEIS A193236.
The sum for degree m is finite because j(j+1)/2 = m implies j ≤ m. -/
noncomputable def balaA193236Series : PowerSeries ℚ :=
  PowerSeries.mk fun m =>
    ∑ j ∈ Finset.range (m + 1),
      if j * (j + 1) / 2 = m then
        (-3 : ℚ) ^ j * ((2 * j + 1 : ℕ) : ℚ)
      else 0

/-- The normalization A(0) = 1 together with A³ F = 1. -/
def balaA193236IsGF (A : PowerSeries ℚ) : Prop :=
  PowerSeries.constantCoeff A = 1 ∧ A ^ 3 * balaA193236Series = 1

/-- Existence, integrality and both congruences in OEIS A193236. -/
def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℚ, balaA193236IsGF A) ∧
    ∀ A : PowerSeries ℚ, balaA193236IsGF A →
      ∃ a : ℕ → ℤ,
        (∀ m : ℕ, PowerSeries.coeff m A = (a m : ℚ)) ∧
          ∀ n : ℕ, (5 : ℤ) ∣ a (5 * n + 4) ∧ (7 : ℤ) ∣ a (7 * n + 5)
