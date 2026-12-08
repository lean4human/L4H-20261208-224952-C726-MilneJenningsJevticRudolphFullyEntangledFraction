import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.PosDef

open Matrix
open scoped BigOperators ComplexOrder Kronecker

abbrev QubitPairMatrix := Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ

/-- The Pauli matrices in the order X, Y, Z. -/
noncomputable def fefPauli (i : Fin 3) : Matrix (Fin 2) (Fin 2) ℂ :=
  (![!![0, 1; 1, 0], !![0, -Complex.I; Complex.I, 0], !![1, 0; 0, -1]] :
    Fin 3 → Matrix (Fin 2) (Fin 2) ℂ) i

noncomputable def fefBlochA (ρ : QubitPairMatrix) (i : Fin 3) : ℝ :=
  (trace (ρ * (fefPauli i ⊗ₖ (1 : Matrix (Fin 2) (Fin 2) ℂ)))).re

noncomputable def fefBlochB (ρ : QubitPairMatrix) (j : Fin 3) : ℝ :=
  (trace (ρ * ((1 : Matrix (Fin 2) (Fin 2) ℂ) ⊗ₖ fefPauli j))).re

noncomputable def fefCorrelation (ρ : QubitPairMatrix) (i j : Fin 3) : ℝ :=
  (trace (ρ * (fefPauli i ⊗ₖ fefPauli j))).re

noncomputable def fefEuclideanLength (v : Fin 3 → ℝ) : ℝ :=
  Real.sqrt (∑ i, v i ^ 2)

/-- Centre of Alice's steering ellipsoid, including the pure Bob marginal case. -/
noncomputable def fefCentre (ρ : QubitPairMatrix) : Fin 3 → ℝ :=
  if fefEuclideanLength (fefBlochB ρ) = 1 then fefBlochA ρ
  else fun i =>
    (fefBlochA ρ i - ∑ j, fefCorrelation ρ i j * fefBlochB ρ j) /
      (1 - fefEuclideanLength (fefBlochB ρ) ^ 2)

noncomputable def fefTraceOutAlice (ρ : QubitPairMatrix) : Matrix (Fin 2) (Fin 2) ℂ :=
  fun b d => ∑ a, ρ (a, b) (a, d)

noncomputable def fefTraceOutBob (ρ : QubitPairMatrix) : Matrix (Fin 2) (Fin 2) ℂ :=
  fun a c => ∑ b, ρ (a, b) (c, b)

/-- A unit vector whose two marginal density matrices are the maximally mixed state. -/
def fefIsMaximallyEntangled (e : Fin 2 × Fin 2 → ℂ) : Prop :=
  ∑ k, ‖e k‖ ^ 2 = 1 ∧
    fefTraceOutBob (vecMulVec e (star e)) = (1 / 2 : ℂ) • 1 ∧
    fefTraceOutAlice (vecMulVec e (star e)) = (1 / 2 : ℂ) • 1

/-- The maximally entangled overlap, expressed as a supremum over pure states. -/
noncomputable def fullyEntangledFraction (ρ : QubitPairMatrix) : ℝ :=
  sSup {f | ∃ e, fefIsMaximallyEntangled e ∧ f = (star e ⬝ᵥ (ρ *ᵥ e)).re}

/-- Milne, Jennings, Jevtic and Rudolph, Conjecture 2 of arXiv:1404.3951v2. -/
def wishpool_target_prop : Prop :=
  (∀ ρ : QubitPairMatrix, ρ.PosSemidef → trace ρ = 1 →
    fullyEntangledFraction ρ ≤ 1 - fefEuclideanLength (fefCentre ρ) / 2) ∧
  (∀ t : ℝ, 0 ≤ t → t ≤ 1 → ∃ ρ : QubitPairMatrix,
    ρ.PosSemidef ∧ trace ρ = 1 ∧ fefEuclideanLength (fefCentre ρ) = t ∧
      fullyEntangledFraction ρ = 1 - t / 2)
