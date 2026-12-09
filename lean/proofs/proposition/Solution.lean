-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.QuantumStates.FourQubitCorrelationMonogamy

open Matrix
open scoped BigOperators
open D5.S3.Quantum.Information.StabilizerPairLocalUnitaryInequivalence
open D5.S3.QuantumStates.FourQubitCorrelationMonogamy

private theorem chengEtAlPauli_eq (i : Fin 3) :
    chengEtAlPauli i = pauliMatrix (![Pauli.X, Pauli.Y, Pauli.Z] i) := by
  fin_cases i <;> rfl

private theorem chengEtAlPairOperator_eq (target i j : Fin 3) :
    chengEtAlPairOperator target i j = wordOp (twoBodyWord target i j) := by
  apply Matrix.ext
  intro row col
  change
    (∏ q : Fin 4,
      (if q = 0 then chengEtAlPauli i
       else if q = target.succ then chengEtAlPauli j
       else 1) (row q) (col q)) =
    ∏ q : Fin 4, pauliMatrix (twoBodyWord target i j q) (row q) (col q)
  apply Finset.prod_congr rfl
  intro q _
  unfold twoBodyWord
  split_ifs <;> simp only [chengEtAlPauli_eq, pauliMatrix]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop chengEtAlCorrelation
  simp only [chengEtAlPairOperator_eq]
  exact D5.S3.QuantumStates.FourQubitCorrelationMonogamy.result
