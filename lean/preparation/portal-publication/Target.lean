import Mathlib

def CFLP616.IsLocalityVectorSpace (K : Type) {E : Type} [Field K] [AddCommGroup E] [Module K E]
    (r : E → E → Prop) : Prop :=
  (∀ ⦃x y⦄, r x y → r y x) ∧ r 0 0 ∧ ∀ U : Set E,
    ∃ S : Submodule K E, (S : Set E) = {x | ∀ u ∈ U, r u x}

def CFLP616.localityProduct {K E : Type} [Field K] [AddCommGroup E] [Module K E]
    (r : E → E → Prop) (V W : Submodule K E) : Set (E × E) :=
  {p | p.1 ∈ V ∧ p.2 ∈ W ∧ r p.1 p.2}

def CFLP616.spanRel {K X : Type} [Zero K] (s : X → X → Prop) (a b : X →₀ K) : Prop :=
  ∀ x ∈ a.support, ∀ y ∈ b.support, s x y

noncomputable def CFLP616.bilRelations {K E : Type} [Field K] [AddCommGroup E] [Module K E]
    (V W : Submodule K E) : Submodule K (E × E →₀ K) :=
  Submodule.span K {f |
    (∃ a ∈ V, ∃ b ∈ V, ∃ x ∈ W,
      f = Finsupp.single (a + b, x) 1 - Finsupp.single (a, x) 1 -
        Finsupp.single (b, x) 1) ∨
    (∃ a ∈ V, ∃ x ∈ W, ∃ y ∈ W,
      f = Finsupp.single (a, x + y) 1 - Finsupp.single (a, x) 1 -
        Finsupp.single (a, y) 1) ∨
    (∃ a ∈ V, ∃ x ∈ W, ∃ k : K,
      f = Finsupp.single (k • a, x) 1 - k • Finsupp.single (a, x) 1) ∨
    (∃ a ∈ V, ∃ x ∈ W, ∃ k : K,
      f = Finsupp.single (a, k • x) 1 - k • Finsupp.single (a, x) 1)}

noncomputable def CFLP616.freeSpan {K E : Type} [Field K] [AddCommGroup E] [Module K E]
    (r : E → E → Prop) (V W : Submodule K E) : Submodule K (E × E →₀ K) :=
  Finsupp.supported K K (CFLP616.localityProduct r V W)

noncomputable def CFLP616.bilIdeal {K E : Type} [Field K] [AddCommGroup E] [Module K E]
    (r : E → E → Prop) (V W : Submodule K E) : Submodule K (E × E →₀ K) :=
  CFLP616.bilRelations V W ⊓ CFLP616.freeSpan r V W

def CFLP616.LocalityCompatible {K E : Type} [Field K] [AddCommGroup E] [Module K E]
    (r : E → E → Prop) (W : Submodule K E) : Prop :=
  ∀ x y z, ∀ w ∈ W, r x y → r (x + w) z →
    ∃ w' ∈ W, r (x + w') y ∧ r (x + w') z

def CFLP616.PairConjectureOver (K : Type) [Field K] : Prop :=
  ∀ (E : Type) [AddCommGroup E] [Module K E]
    (r : E → E → Prop) (V W : Submodule K E), CFLP616.IsLocalityVectorSpace K r →
    CFLP616.LocalityCompatible
      (fun a b : CFLP616.freeSpan r V W => CFLP616.spanRel (Prod.RProd r r) a.1 b.1)
      ((CFLP616.bilIdeal r V W).comap (CFLP616.freeSpan r V W).subtype)

/-- Clavier–Foissy–López–Paycha, Conjectural statement 6.16, with the pair relation of (9). -/
def wishpool_target_prop : Prop :=
  CFLP616.PairConjectureOver ℝ ∧ CFLP616.PairConjectureOver ℂ
