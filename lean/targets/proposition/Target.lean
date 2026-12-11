import Mathlib

def wishpool_target_prop : Prop :=
  let isExtension {n m : ℕ} {H : SimpleGraph (Fin n)} {G : SimpleGraph (Fin m)}
      (f : SimpleGraph.Copy H G) (s t : Fin n)
      (x y : ((Set.range f)ᶜ : Set (Fin m))) : Prop :=
    x ≠ y ∧ G.Adj (f s) x.val ∧ G.Adj (f t) y.val
  let inherent {n : ℕ} (H : SimpleGraph (Fin n)) (s t : Fin n) : Prop :=
    ∀ (m : ℕ) (G : SimpleGraph (Fin m)), Nonempty (SimpleGraph.Copy H G) →
      ∃ f : SimpleGraph.Copy H G,
        ∀ (x y : ((Set.range f)ᶜ : Set (Fin m))),
          isExtension f s t x y → (G.induce (Set.range f)ᶜ).Reachable x y
  let ccs {n : ℕ} (H : SimpleGraph (Fin n)) (s t : Fin n) : Prop :=
    ∀ (m : ℕ) (G : SimpleGraph (Fin m)), G.Connected → Nonempty (SimpleGraph.Copy H G) →
      (∀ f : SimpleGraph.Copy H G, ∃ x y, isExtension f s t x y) →
        ∃ f : SimpleGraph.Copy H G, (G.induce (Set.range f)ᶜ).Connected
  ∃ (n : ℕ) (H : SimpleGraph (Fin n)) (s t : Fin n),
    H.IsTree ∧ (H.neighborSet s).ncard ≤ (H.neighborSet t).ncard ∧
      inherent H s t ∧ ¬ ccs H s t
