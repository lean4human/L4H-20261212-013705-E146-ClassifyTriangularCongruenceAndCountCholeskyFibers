import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    let Pattern := Matrix (Fin n) (Fin n) (Fin 3)
    ∃ evenForms oddForms : Finset Pattern,
      (∀ code ∈ evenForms, ∀ i j, code i j ≠ 2) ∧
      ∀ (F : Type) [Field F] [Fintype F] [DecidableEq F],
        let Square := Matrix (Fin n) (Fin n) F
        let UpperPosition := {ij : Fin n × Fin n // ij.1 ≤ ij.2}
        let Coefficients := UpperPosition → F
        let forms := if (2 : F) = 0 then evenForms else oddForms
        let upper := fun (M : Square) => ∀ i j, j < i → M i j = 0
        let congruent := fun (A B : Square) =>
          ∃ P : Square, upper P ∧ Matrix.det P ≠ 0 ∧ Matrix.transpose P * A * P = B
        ∃ δ : F,
          (if (2 : F) = 0 then δ = 0 else δ ≠ 0 ∧ ∀ x : F, x * x ≠ δ) ∧
          let representative : Pattern → Square := fun code i j =>
            if code i j = 0 then 0 else if code i j = 1 then 1 else δ
          let fiberSize := fun (A : Square) =>
            Nat.card {U : Square // upper U ∧ Matrix.transpose U * U = A}
          let pairing := fun (b : Coefficients) (A : Square) =>
            Finset.univ.sum (fun ij : UpperPosition => b ij * A ij.val.1 ij.val.2)
          let rowSum := fun (ψ : F → ℂ) (b : Coefficients) (i : Fin n) =>
            Finset.univ.sum (fun x : {j : Fin n // i ≤ j} → F =>
              ψ (Finset.univ.sum (fun ij : UpperPosition =>
                if hj : i ≤ ij.val.1 then
                  b ij * x ⟨ij.val.1, hj⟩ * x ⟨ij.val.2, le_trans hj ij.property⟩
                else 0)))
          let nontrivialAdditiveCharacter := fun (ψ : F → ℂ) =>
            ψ 0 = 1 ∧ (∀ s t : F, ψ (s + t) = ψ s * ψ t) ∧
              ∃ s : F, ψ s ≠ 1
          (∀ code ∈ forms, Matrix.transpose (representative code) = representative code) ∧
          (∀ A : Square, Matrix.transpose A = A →
            ∃! code : Pattern, code ∈ forms ∧ congruent A (representative code)) ∧
          (∀ A B : Square, Matrix.transpose A = A → Matrix.transpose B = B →
            (congruent A B ↔
              ∃ code ∈ forms, congruent A (representative code) ∧
                congruent B (representative code))) ∧
          (∃ ψ : F → ℂ, nontrivialAdditiveCharacter ψ) ∧
          (∀ (ψ : F → ℂ), nontrivialAdditiveCharacter ψ →
            ∀ code ∈ forms,
              (Fintype.card F : ℂ) ^ Fintype.card UpperPosition *
                (fiberSize (representative code) : ℂ) =
              Finset.univ.sum (fun b : Coefficients =>
                ψ (-(pairing b (representative code))) *
                  Finset.univ.prod (fun i : Fin n => rowSum ψ b i)))
