import Mathlib

open scoped LinearAlgebra.Projectivization
open Configuration Projectivization

def CrupiFicarra52Target.BlockingSet {F : Type*} [Field F]
    (B : Finset (ℙ F (Fin 3 → F))) : Prop :=
  (∀ l : ℙ F (Fin 3 → F), ∃ p ∈ B, p ∈ l) ∧
  (∀ l : ℙ F (Fin 3 → F), ¬ ∀ p : ℙ F (Fin 3 → F), p ∈ l → p ∈ B)

def CrupiFicarra52Target.TangentAt {F : Type*} [Field F]
    (B : Finset (ℙ F (Fin 3 → F))) (p l : ℙ F (Fin 3 → F)) : Prop :=
  p ∈ l ∧ ∀ x ∈ B, x ∈ l → x = p

def CrupiFicarra52Target.RInfinity {F : Type*} [Field F]
    (B : Finset (ℙ F (Fin 3 → F))) : Prop :=
  ∃ p ∈ B, ∃ t : ℙ F (Fin 3 → F), CrupiFicarra52Target.TangentAt B p t ∧
    ∀ l : ℙ F (Fin 3 → F), p ∈ l → l ≠ t → ∃ x ∈ B, x ∈ l ∧ x ≠ p

/-- Crupi–Ficarra, Open Question 5.2, arXiv:2507.05037v2, p. 12. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type*) [Field F] [Fintype F], 5 ≤ Fintype.card F →
    ∃ B : Finset (ℙ F (Fin 3 → F)),
      CrupiFicarra52Target.BlockingSet B ∧ CrupiFicarra52Target.RInfinity B ∧
        3 * (Fintype.card F - 1) < B.card
