import Mathlib

open scoped BigOperators

/-- The maximum modulus on the unit circle for a fixed exponent tuple.
The supremum is attained by continuity on the compact unit circle. -/
noncomputable def erdosSzekeresProductMax {n : ℕ} (a : Fin n → ℕ) : ℝ :=
  sSup {r : ℝ | ∃ z : ℂ, ‖z‖ = 1 ∧ r = ‖∏ i : Fin n, (1 - z ^ (a i))‖}

/-- The greatest uniform lower bound on those maxima over the allowed tuples. -/
noncomputable def erdosSzekeresThreshold (n : ℕ) : ℝ :=
  sInf {r : ℝ | ∃ a : Fin n → ℕ,
    (∀ i, 0 < a i) ∧ Monotone a ∧ r = erdosSzekeresProductMax a}

/-- The stretched-exponential lower bound proposed in Erdős (1961), I.22. -/
def wishpool_target_prop : Prop :=
  ∃ δ : ℝ, 0 < δ ∧ ∃ N : ℕ, ∀ n : ℕ, N < n →
    Real.exp (Real.rpow (n : ℝ) δ) < erdosSzekeresThreshold n
