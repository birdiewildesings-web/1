import Lean
namespace Growth
universe u v
def image {α : Type u} {β : Type v} (f : α → β) (s : α → Prop) : β → Prop :=
  fun y => ∃ x, s x ∧ f x = y
def meet {α : Type u} (s t : α → Prop) := fun x => s x ∧ t x
def join {α : Type u} (s t : α → Prop) := fun x => s x ∨ t x
theorem join_preserved {α : Type u} {β : Type v} (f : α → β) (s t : α → Prop) :
    image f (join s t) = join (image f s) (image f t) := by
  funext y
  apply propext
  constructor
  · rintro ⟨x, h, e⟩
    exact h.elim (fun hs => Or.inl ⟨x,hs,e⟩) (fun ht => Or.inr ⟨x,ht,e⟩)
  · intro h
    rcases h with ⟨x,hs,e⟩ | ⟨x,ht,e⟩
    · exact ⟨x,Or.inl hs,e⟩
    · exact ⟨x,Or.inr ht,e⟩
theorem meet_preserved {α : Type u} {β : Type v} (f : α → β)
    (inj : ∀ a b, f a = f b → a = b) (s t : α → Prop) :
    image f (meet s t) = meet (image f s) (image f t) := by
  funext y
  apply propext
  constructor
  · rintro ⟨x, h, e⟩
    exact ⟨⟨x,h.1,e⟩,⟨x,h.2,e⟩⟩
  · rintro ⟨⟨a,ha,ea⟩,⟨b,hb,eb⟩⟩
    have h := inj a b (ea.trans eb.symm)
    subst b
    exact ⟨a,⟨ha,hb⟩,ea⟩
theorem recover {α : Type u} {β : Type v} (f : α → β)
    (inj : ∀ a b, f a = f b → a = b) (s : α → Prop) (x : α) :
    image f s (f x) ↔ s x := by
  constructor
  · rintro ⟨a,ha,e⟩
    have h := inj a x e
    simpa [h] using ha
  · intro h
    exact ⟨x,h,rfl⟩
def extend (x : Fin 118) : Fin 119 := ⟨x.val, by have h := x.isLt; omega⟩
theorem extend_inj (a b : Fin 118) (h : extend a = extend b) : a = b := by
  apply Fin.ext
  exact congrArg (fun x : Fin 119 => x.val) h
theorem periodic_meet (s t : Fin 118 → Prop) :
    image extend (meet s t) = meet (image extend s) (image extend t) :=
  meet_preserved extend extend_inj s t
theorem periodic_join (s t : Fin 118 → Prop) :
    image extend (join s t) = join (image extend s) (image extend t) :=
  join_preserved extend s t
end Growth
