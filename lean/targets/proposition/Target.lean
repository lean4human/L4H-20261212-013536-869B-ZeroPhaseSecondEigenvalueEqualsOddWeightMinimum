import Mathlib

def wishpool_target_prop : Prop := by
  classical
  let edgeTerm {n : ℕ} (p q : Fin n) (s : ℝ) :
      Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ := fun y x =>
    if ∀ k, k ≠ p → k ≠ q → y k = x k then
      (if x p = 0 ∧ x q = 0 ∧ y p = 0 ∧ y q = 0 then 1 else 0) +
      (if x p = 0 ∧ x q = 0 ∧ y p = 1 ∧ y q = 1 then (s : ℂ) else 0) +
      (if x p = 1 ∧ x q = 1 ∧ y p = 0 ∧ y q = 0 then (s : ℂ) else 0) +
      (if x p = 1 ∧ x q = 1 ∧ y p = 1 ∧ y q = 1 then ((s ^ 2 : ℝ) : ℂ) else 0)
    else 0
  let eigenvaluesAscending {ι : Type} [Fintype ι] [DecidableEq ι]
      (M : Matrix ι ι ℂ) : List ℝ :=
    if h : M.IsHermitian then (Finset.univ.val.map h.eigenvalues).sort (· ≤ ·) else []
  exact
    ∀ n : ℕ, 2 ≤ n → ∀ G : SimpleGraph (Fin n), G.Connected →
      ∀ s : ℝ, 0 ≤ s → s < 1 →
        let H : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
          -(Finset.univ.sum fun p : Fin n =>
            Finset.univ.sum fun q : Fin n =>
              if p < q ∧ G.Adj p q then edgeTerm p q s else 0)
        let includeOdd :
            {x : Fin n → Fin 2 // Odd ((Finset.univ.filter fun k => x k = 1).card)} →
              (Fin n → Fin 2) :=
          Subtype.val
        let Hodd := H.submatrix includeOdd includeOdd
        ∃ value : ℝ,
          (eigenvaluesAscending H)[1]? = some value ∧
          (eigenvaluesAscending Hodd)[0]? = some value
