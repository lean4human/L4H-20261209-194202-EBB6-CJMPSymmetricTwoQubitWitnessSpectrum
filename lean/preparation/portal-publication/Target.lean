import Mathlib

open Matrix

/-- Coordinates of v ⊗ v in the orthonormal Dicke basis. -/
noncomputable def symmetricTwoQubitCoherent (v : Fin 2 → ℂ) : Fin 3 → ℂ :=
  ![v 0 ^ 2, (Real.sqrt 2 : ℂ) * v 0 * v 1, v 1 ^ 2]

/-- A Hermitian operator nonnegative on every symmetric product vector. -/
def IsSymmetricTwoQubitWitness (W : Matrix (Fin 3) (Fin 3) ℂ) : Prop :=
  W.IsHermitian ∧ ∀ v : Fin 2 → ℂ,
    0 ≤ (star (symmetricTwoQubitCoherent v) ⬝ᵥ (W *ᵥ symmetricTwoQubitCoherent v)).re

/-- The exact two-qubit symmetric witness spectrum conjectured in §6(c). -/
def wishpool_target_prop : Prop :=
  ∀ μ₁ μ₂ μ₃ : ℝ, μ₂ ≤ μ₁ → μ₃ ≤ μ₂ →
    ((∃ W : Matrix (Fin 3) (Fin 3) ℂ, IsSymmetricTwoQubitWitness W ∧
        W.charpoly =
          (Polynomial.X - Polynomial.C (μ₁ : ℂ)) *
          (Polynomial.X - Polynomial.C (μ₂ : ℂ)) *
          (Polynomial.X - Polynomial.C (μ₃ : ℂ))) ↔
      (0 ≤ μ₂ ∧ -Real.sqrt (μ₁ * μ₂) ≤ μ₃))
