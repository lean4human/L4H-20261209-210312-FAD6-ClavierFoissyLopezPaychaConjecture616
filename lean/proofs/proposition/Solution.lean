-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.HomologicalAlgebra.LocalityTensorProductRefutation

open D5.S3.HomologicalAlgebra.LocalityTensorProductRefutation in
open private rel rel_locality X Y X_supported Y_supported X_difference X_related
  phi phi_vanishes phi_values no_joint_related
  from D5.S3.HomologicalAlgebra.LocalityTensorProductRefutation in
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  have hReal := h.1
  unfold CFLP616.PairConjectureOver at hReal
  -- Use the upstream submodule type for every element of the real counterexample.
  have hCompatible : LocalityCompatible
      (fun a b : freeSpan rel (⊤ : Submodule ℝ (Fin 5 → ℝ)) ⊤ =>
        spanRel (Prod.RProd rel rel) a.1 b.1)
      ((bilIdeal (K := ℝ) rel ⊤ ⊤).comap (freeSpan (K := ℝ) rel ⊤ ⊤).subtype) := by
    have hc := hReal (Fin 5 → ℝ) rel ⊤ ⊤ rel_locality
    exact hc
  let x : freeSpan rel (⊤ : Submodule ℝ (Fin 5 → ℝ)) ⊤ :=
    ⟨X 1, X_supported 1 (Or.inl rfl)⟩
  let x' : freeSpan rel (⊤ : Submodule ℝ (Fin 5 → ℝ)) ⊤ :=
    ⟨X 2, X_supported 2 (Or.inr rfl)⟩
  let y : freeSpan rel (⊤ : Submodule ℝ (Fin 5 → ℝ)) ⊤ :=
    ⟨Y 3, Y_supported 3 (Or.inl rfl)⟩
  let z : freeSpan rel (⊤ : Submodule ℝ (Fin 5 → ℝ)) ⊤ :=
    ⟨Y 4, Y_supported 4 (Or.inr rfl)⟩
  have hw : x' - x ∈ (bilIdeal rel ⊤ ⊤).comap (freeSpan rel ⊤ ⊤).subtype :=
    ⟨X_difference, (x' - x).2⟩
  have diagonal : ∀ v w, rel v v → rel w w → rel v w →
      Prod.RProd rel rel (v, v) (w, w) :=
    fun _ _ _ _ hvw => ⟨hvw, hvw⟩
  have hxy : spanRel (Prod.RProd rel rel) x.1 y.1 :=
    X_related _ diagonal 1 3 (Or.inl ⟨rfl, rfl⟩)
  have hxz : spanRel (Prod.RProd rel rel) (x + (x' - x)).1 z.1 := by
    rw [show x + (x' - x) = x' by module]
    exact X_related _ diagonal 2 4 (Or.inr ⟨rfl, rfl⟩)
  obtain ⟨w, hw, hwy, hwz⟩ := hCompatible x y z (x' - x) hw hxy hxz
  have ha : phi 0 (x + w).1 = 1 := by
    change phi 0 (X 1 + w.1) = 1
    have hw0 : phi 0 w.1 = 0 := phi_vanishes 0 hw.1
    rw [map_add, phi_values.1, hw0, add_zero]
  apply no_joint_related (x + w) y z _ _ _ hwy hwz
  · rw [ha]
    norm_num
  · norm_num [y, Y, phi, Finsupp.linearCombination_single, Pi.single_apply]
  · norm_num [z, Y, phi, Finsupp.linearCombination_single, Pi.single_apply]
