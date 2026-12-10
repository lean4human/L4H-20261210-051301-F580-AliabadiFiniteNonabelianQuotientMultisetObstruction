import Mathlib

universe u

def wishpool_target_prop : Prop :=
  ∀ (G : Type u) [Group G] [Fintype G],
    ¬ IsMulCommutative G →
    ∃ A : Multiset G, A.card = Fintype.card G ∧
      (A.map (Abelianization.of : G → Abelianization G)).prod = 1 ∧
      ¬ ∃ b c : Fin (Fintype.card G) → G,
        Function.Bijective b ∧ Function.Bijective c ∧
          A = (Finset.univ.val.map (fun i => b i * (c i)⁻¹))
