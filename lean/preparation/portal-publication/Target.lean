import Mathlib

open Matrix Complex
open scoped ComplexConjugate

private theorem hofstadterPhaseConj (k : ℝ) :
    conj (exp (2 * I * k)) = exp (-(2 * I * k)) := by
  simpa only [map_mul, map_ofNat, conj_I, conj_ofReal, mul_neg, neg_mul]
    using (Complex.exp_conj (2 * I * k)).symm

private theorem hofstadterPhaseConjNeg (k : ℝ) :
    conj (exp (-(2 * I * k))) = exp (2 * I * k) := by
  rw [← hofstadterPhaseConj, conj_conj]

/-- The Bloch Hamiltonian of Eq. (3.3), with d = 2 + m. -/
private noncomputable def hofstadterBloch (k₁ k₂ m : ℝ) : Matrix (Fin 4) (Fin 4) ℂ :=
  let d : ℂ := ((2 + m : ℝ) : ℂ);
  -!![d, 1 - I * exp (2 * I * k₁), 1 - I * exp (2 * I * k₂), 0;
      1 + I * exp (-2 * I * k₁), 0, 0, -I + exp (2 * I * k₂);
      1 + I * exp (-2 * I * k₂), 0, 0, 1 + I * exp (2 * I * k₁);
      0, I + exp (-2 * I * k₂), 1 - I * exp (-2 * I * k₁), -d]

private theorem hofstadterBlochIsHermitian (k₁ k₂ m : ℝ) : (hofstadterBloch k₁ k₂ m).IsHermitian := by
  change (hofstadterBloch k₁ k₂ m)ᴴ = hofstadterBloch k₁ k₂ m
  rw [hofstadterBloch.eq_1]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hofstadterBloch, Matrix.conjTranspose_apply, hofstadterPhaseConj, hofstadterPhaseConjNeg, neg_mul] <;> ring

/-- Band j + 1 in increasing order, counting multiplicity. -/
private noncomputable def hofstadterBand (k₁ k₂ m : ℝ) (j : Fin 4) : ℝ :=
  (hofstadterBlochIsHermitian k₁ k₂ m).eigenvalues₀ j.rev

/-- The source's Fermi energy `μ = λ₃(π/4, π/4; 0)`. -/
private noncomputable def hofstadterFermiEnergy : ℝ := hofstadterBand (Real.pi / 4) (Real.pi / 4) 0 2

def wishpool_target_prop : Prop :=
  hofstadterBand (Real.pi / 4) (Real.pi / 4) 0 3 = hofstadterFermiEnergy ∧
    ∀ m : ℝ, -2 ≤ m → m ≤ 2 → m ≠ 0 →
      ∃ δ : ℝ, 0 < δ ∧ ∀ k₁ k₂ : ℝ,
        hofstadterFermiEnergy + δ ≤ hofstadterBand k₁ k₂ m 3 ∧
          hofstadterBand k₁ k₂ m 2 ≤ hofstadterFermiEnergy - δ
