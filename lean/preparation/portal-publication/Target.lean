import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (a D : ℝ), -1 < a → a ≠ 0 → 0 < D →
    ¬ ∃ (c T : ℝ) (u : Fin 4 → ℝ → ℝ),
      let payoff (i : Fin 4) (z : ℝ) : ℝ :=
        (1 + a) * u (i + 3) z - u (i + 1) z
      c ≠ 0 ∧
      0 < T ∧
      (∀ i, ContDiff ℝ 2 (u i)) ∧
      (∀ i, Function.Periodic (u i) T) ∧
      (∀ z, (∀ i, 0 ≤ u i z) ∧ Finset.sum Finset.univ (fun i : Fin 4 => u i z) = 1) ∧
      (∃ (i : Fin 4) (x y : ℝ), u i x ≠ u i y) ∧
      (∀ i z, D * deriv (deriv (u i)) z =
        c * deriv (u i) z -
          u i z * (payoff i z -
            Finset.sum Finset.univ (fun j : Fin 4 => u j z * payoff j z)))
