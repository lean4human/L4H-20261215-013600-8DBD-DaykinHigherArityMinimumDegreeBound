import Mathlib.Data.Fintype.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.Real.Sqrt

open scoped BigOperators

abbrev Family (n : ℕ) := Finset (Finset (Fin n))

def degree {n : ℕ} (F : Family n) (x : Fin n) : ℕ :=
  (F.filter fun A => x ∈ A).card

def unionDeficitAtLeast {n : ℕ} (F : Family n) (r d : ℕ) : Prop :=
  ∀ A : Fin r → Finset (Fin n), (∀ i, A i ∈ F) →
    ((Finset.univ.biUnion A).card : ℕ) + d ≤ n

def wishpool_target_prop : Prop :=
  ∀ n r : ℕ, 1 ≤ n → 5 ≤ r → ∀ F : Family n,
    (∀ x : Fin n, ∃ A ∈ F, x ∈ A) → unionDeficitAtLeast F r 1 →
    ∃ x : Fin n, 2 ^ (r + 1) * degree F x ≤ 2 ^ n
