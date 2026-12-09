import Mathlib

open scoped Matrix.Norms.L2Operator

/-- Adjacency Hamiltonian with real vertex potentials and real edge weights.
The matrix and transfer predicate follow the fixed TrureTuring definitions. -/
noncomputable def KirklandInteriorPath.hamiltonian {m : ℕ}
    (r : Fin m → ℝ) (q : Fin (m + 1) → ℝ) :
    Matrix (Fin (m + 1)) (Fin (m + 1)) ℂ :=
  Matrix.of fun i j =>
    if i = j then (q i : ℂ)
    else if h : (i : ℕ) + 1 = j then (r ⟨i, by have := j.isLt; omega⟩ : ℂ)
    else if h' : (j : ℕ) + 1 = i then (r ⟨j, by have := i.isLt; omega⟩ : ℂ)
    else 0

/-- The squared modulus of the indicated entry of the positive-time propagator is one. -/
def KirklandInteriorPath.hasPST {V : Type*} [Fintype V] [DecidableEq V]
    (H : Matrix V V ℂ) (t : ℝ) (a b : V) : Prop :=
  Complex.normSq (NormedSpace.exp ((-t) • ((-Complex.I) • H)) a b) = 1

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 3 ≤ m → ∀ (r : Fin m → ℝ), (∀ k, 0 < r k) →
    ∀ (q : Fin (m + 1) → ℝ) (j : Fin (m + 1)),
      1 ≤ j.val → j.val ≤ m - 1 → j.val ≠ m - j.val →
        (∃ t : ℝ, 0 < t ∧ KirklandInteriorPath.hasPST
          (KirklandInteriorPath.hamiltonian r q) t j (Fin.rev j)) →
        ∃ s : ℝ, 0 < s ∧ KirklandInteriorPath.hasPST
          (KirklandInteriorPath.hamiltonian r q) s 0 (Fin.last m)
