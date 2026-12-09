import Mathlib

open Matrix Finset
open scoped BigOperators ComplexOrder RealInnerProductSpace

/-- Pure-state antidistinguishability by a positive operator-valued measure. -/
def JRS.IsAntidistinguishable {n d : ℕ}
    (ψ : Fin n → EuclideanSpace ℂ (Fin d)) : Prop :=
  ∃ M : Fin n → Matrix (Fin d) (Fin d) ℂ,
    (∀ i, (M i).PosSemidef) ∧ ∑ i, M i = 1 ∧
      ∀ i, star (ψ i : Fin d → ℂ) ⬝ᵥ
        (M i *ᵥ (ψ i : Fin d → ℂ)) = 0

/-- Square of the overlap bound in Corollary 5.4. -/
noncomputable def JRS.cSq (n : ℕ) : ℝ :=
  ((n : ℝ) - 2) / (2 * ((n : ℝ) - 1))

/-- Tightness means every positive increase admits a counterexample. -/
def JRS.IsTight (n : ℕ) : Prop :=
  ∀ ε : ℝ, ε > 0 →
    ∃ (d : ℕ) (ψ : Fin n → EuclideanSpace ℂ (Fin d)),
      (∀ i, ‖ψ i‖ = 1) ∧
      (∀ i j, i ≠ j → ‖inner ℂ (ψ i) (ψ j)‖ ^ 2 ≤ JRS.cSq n + ε) ∧
      ¬ JRS.IsAntidistinguishable ψ

/-- The tightness question in the range n ≥ 10. -/
def wishpool_target_prop : Prop := ∀ n : ℕ, 10 ≤ n → ¬ JRS.IsTight n
