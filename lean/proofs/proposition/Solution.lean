-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Quantum.Entanglement.SteeringEllipsoidFullyEntangledFraction

open scoped ComplexOrder

open D5.S3.Quantum.Entanglement.SteeringEllipsoidFullyEntangledFraction

private theorem fefPauli_eq : fefPauli = pauli := by
  funext i
  fin_cases i
  · exact pauli_zero.symm
  · exact pauli_one.symm
  · exact pauli_two.symm

private theorem fefBlochA_eq : fefBlochA = blochA := by
  funext ρ i
  simp only [fefBlochA, blochA, fefPauli_eq]

private theorem fefBlochB_eq : fefBlochB = blochB := by
  funext ρ j
  simp only [fefBlochB, blochB, fefPauli_eq]

private theorem fefCorrelation_eq : fefCorrelation = corr := by
  funext ρ i j
  simp only [fefCorrelation, corr, fefPauli_eq]

private theorem fefEuclideanLength_eq : fefEuclideanLength = vlen := rfl

private theorem fefCentre_eq : fefCentre = centre := by
  funext ρ
  unfold fefCentre centre
  by_cases h : vlen (blochB ρ) = 1 <;>
    simp only [fefBlochA_eq, fefBlochB_eq, fefCorrelation_eq, fefEuclideanLength_eq,
      h, ite_true, ite_false]

theorem wishpool_solution : wishpool_target_prop := by
  change (∀ ρ : QubitPairMatrix, ρ.PosSemidef → Matrix.trace ρ = 1 →
    fef ρ ≤ 1 - vlen (fefCentre ρ) / 2) ∧
    (∀ t : ℝ, 0 ≤ t → t ≤ 1 → ∃ ρ : QubitPairMatrix,
      ρ.PosSemidef ∧ Matrix.trace ρ = 1 ∧ vlen (fefCentre ρ) = t ∧
        fef ρ = 1 - t / 2)
  rw [fefCentre_eq]
  exact result
