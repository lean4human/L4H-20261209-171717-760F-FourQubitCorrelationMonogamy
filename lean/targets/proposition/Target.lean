import Mathlib

open Matrix
open scoped BigOperators

/-- The Pauli spin matrices in the order X, Y, Z. -/
noncomputable def chengEtAlPauli (i : Fin 3) : Matrix (Fin 2) (Fin 2) ℂ :=
  let x : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]
  let z : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]
  ![x, Complex.I • (x * z), z] i

/-- Pauli `i` acts on A, Pauli `j` acts on B, C or D, and identity acts elsewhere. -/
noncomputable def chengEtAlPairOperator (target i j : Fin 3) :
    Matrix (Fin 4 → Fin 2) (Fin 4 → Fin 2) ℂ :=
  Matrix.of fun row col =>
    ∏ q : Fin 4,
      (if q = 0 then chengEtAlPauli i
       else if q = target.succ then chengEtAlPauli j
       else 1) (row q) (col q)

/-- The reduced-state correlation entry as an expectation in the four-qubit state. -/
noncomputable def chengEtAlCorrelation (ψ : (Fin 4 → Fin 2) → ℂ) (target i j : Fin 3) : ℝ :=
  (trace (vecMulVec ψ (star ψ) * chengEtAlPairOperator target i j)).re

/-- Cheng–Milne–Hall–Wiseman (2016), Eq. (36). -/
def wishpool_target_prop : Prop :=
  ∀ ψ : (Fin 4 → Fin 2) → ℂ, star ψ ⬝ᵥ ψ = 1 →
    ∑ target : Fin 3, ∑ i : Fin 3, ∑ j : Fin 3, chengEtAlCorrelation ψ target i j ^ 2 ≤ 3
