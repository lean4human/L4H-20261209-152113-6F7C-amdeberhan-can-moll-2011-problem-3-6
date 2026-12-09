import Mathlib.Algebra.Polynomial.Expand
import Mathlib.Data.Rat.Cast.Order

open Polynomial

/-- The necklace polynomial in Equation (3.2). -/
noncomputable def AmdeberhanCanMoll36.necklace (t : ℕ) : ℚ[X] :=
  C (1 / 2 : ℚ) * (1 + X) ^ t +
    C (1 / 2 : ℚ) * (1 + X ^ 2) ^ (t / 2) * (1 + X) ^ (t % 2)

/-- The coefficient row extended by zero to all integer indices. -/
noncomputable def AmdeberhanCanMoll36.row (t : ℕ) (i : ℤ) : ℚ :=
  if 0 ≤ i then (AmdeberhanCanMoll36.necklace t).coeff i.toNat else 0

/-- The log-concavity operator of Problem 3.6. -/
def AmdeberhanCanMoll36.L (a : ℤ → ℚ) (i : ℤ) : ℚ :=
  a i ^ 2 - a (i - 1) * a (i + 1)

/-- Amdeberhan–Can–Moll, Problem 3.6. -/
def wishpool_target_prop : Prop :=
  ∀ (t j : ℕ) (i : ℤ), 0 < t → 0 ≤ i → i ≤ (t : ℤ) →
    0 ≤ (AmdeberhanCanMoll36.L^[j] (AmdeberhanCanMoll36.row t)) i
