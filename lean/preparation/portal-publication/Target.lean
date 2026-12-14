import Mathlib

def wishpool_target_prop : Prop := (
let U := Type _
let chromaticCardinal := fun {W : U} (K : SimpleGraph W) =>
  sInf {k : Cardinal | ∃ (C : U) (_ : Cardinal.mk C = k), Nonempty (K.Coloring C)}
∀ (V : U) (G : SimpleGraph V) (n : Cardinal),
  Cardinal.aleph0 ≤ n → n < chromaticCardinal G →
    ∃ H : G.Subgraph, chromaticCardinal H.coe = n
)
