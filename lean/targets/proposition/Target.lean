import Mathlib

def wishpool_target_prop : Prop := (
∀ (V : Type*) (G : SimpleGraph V),
  let chromaticCardinal (W : Type _) (K : SimpleGraph W) :=
    sInf {κ : Cardinal | κ ≤ Cardinal.mk W ∧
      ∃ (C : Type _) (_ : Cardinal.mk C = κ), Nonempty (K.Coloring C)}
  ∀ (n : Cardinal),
    Cardinal.aleph0 ≤ n → n < chromaticCardinal V G →
      ∃ H : G.Subgraph, chromaticCardinal H.verts H.coe = n
)
