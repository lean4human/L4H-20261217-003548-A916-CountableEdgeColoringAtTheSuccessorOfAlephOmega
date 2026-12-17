import Mathlib

def wishpool_target_prop : Prop :=
  let κ : Cardinal := Cardinal.aleph (Ordinal.omega0 + 1)
  ∃ V : Type,
    Cardinal.mk V = κ ∧
    ∃ color : Sym2 V → ℕ,
      (∀ S : Set V, Cardinal.mk S = κ →
        ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ color (s(x, y)) ≠ 0) ∧
      (∀ x y z : V, x ≠ y → y ≠ z → z ≠ x →
        ∀ n : ℕ, n ≠ 0 →
          ¬ (color (s(x, y)) = n ∧ color (s(y, z)) = n ∧ color (s(z, x)) = n))
