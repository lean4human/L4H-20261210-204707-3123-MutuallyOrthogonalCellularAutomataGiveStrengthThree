import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (b k : ℕ) (rules : Fin k → (Fin (b + 1) → ZMod 2) → ZMod 2),
    0 < b →
    let ca (f : (Fin (b + 1) → ZMod 2) → ZMod 2)
        (x : Fin (b + b) → ZMod 2) : Fin b → ZMod 2 :=
      fun j => f fun t => x ⟨j.1 + t.1, by omega⟩
    ((∀ i : Fin k,
        ∃ φ : (Fin (b - 1) → ZMod 2) → ZMod 2, ∀ y : Fin (b + 1) → ZMod 2,
          rules i y = y ⟨0, by omega⟩ + φ (fun t => y ⟨t.1 + 1, by omega⟩) + y ⟨b, by omega⟩) ∧
      ∀ i h : Fin k, i ≠ h →
        ∀ r₁ c₁ r₂ c₂ : Fin b → ZMod 2, (r₁, c₁) ≠ (r₂, c₂) →
          (ca (rules i) (Fin.append r₁ c₁), ca (rules h) (Fin.append r₁ c₁)) ≠
            (ca (rules i) (Fin.append r₂ c₂), ca (rules h) (Fin.append r₂ c₂))) →
    ∀ cols : Fin 3 → Fin k × Fin b, Function.Injective cols →
      ∀ v : Fin 3 → ZMod 2,
        Fintype.card {x : Fin (b + b) → ZMod 2 //
          ∀ s : Fin 3, ca (rules (cols s).1) x (cols s).2 = v s} =
          Fintype.card (Fin (b + b) → ZMod 2) / 2 ^ 3
