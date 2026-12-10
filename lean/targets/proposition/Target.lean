import Mathlib.RingTheory.PowerSeries.Inverse

open PowerSeries

/-- A finite denominator with initial weight `(2*j+1)^2` and terminal denominator `A`. -/
noncomputable def a338636FiniteTail (A : PowerSeries ℤ) (j : ℕ) : ℕ → PowerSeries ℤ
  | 0 => A
  | d + 1 => A - C (((2 * j + 1 : ℕ) : ℤ) ^ 2) * X *
      invOfUnit (a338636FiniteTail A (j + 1) d) 1

/-- The normalized equation agrees in every degree through `d + 1` at depth `d`. -/
def a338636IsGeneratingSeries (A : PowerSeries ℤ) : Prop :=
  constantCoeff A = 1 ∧
    ∀ d n : ℕ, n ≤ d + 1 → coeff n (1 : PowerSeries ℤ) =
      coeff n (A - X * invOfUnit (a338636FiniteTail A 1 d) 1)

/-- The unique series for OEIS A338636 has coefficients divisible by eight above degree one. -/
def wishpool_target_prop : Prop :=
  ∃ A : PowerSeries ℤ, a338636IsGeneratingSeries A ∧
    (∀ B : PowerSeries ℤ, a338636IsGeneratingSeries B → B = A) ∧
    ∀ n : ℕ, 1 < n → (8 : ℤ) ∣ coeff n A
