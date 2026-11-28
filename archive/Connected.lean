import Lean
namespace DomainStructure
universe u v
structure Relation (α : Type u) where
  a : α
  b : α
  r : Nat
def Relation.map {α : Type u} {β : Type v} (f : α → β) (x : Relation α) : Relation β :=
  ⟨f x.a, f x.b, x.r⟩
theorem map_injective {α : Type u} {β : Type v} (f : α → β)
    (hf : ∀ a b, f a = f b → a = b) (x y : Relation α)
    (h : x.map f = y.map f) : x = y := by
  cases x with
  | mk a b r =>
    cases y with
    | mk c d s =>
      have ha : a = c := hf a c (congrArg Relation.a h)
      have hb : b = d := hf b d (congrArg Relation.b h)
      have hr : r = s := congrArg Relation.r h
      cases ha
      cases hb
      cases hr
      rfl
def Element := Fin 118
def atomicNumber (e : Element) : Nat := e.val + 1
theorem atomicNumber_bounds (e : Element) :
    1 ≤ atomicNumber e ∧ atomicNumber e ≤ 118 := by
  have h := e.isLt
  unfold atomicNumber
  omega
theorem atomicNumber_unique (a b : Element)
    (h : atomicNumber a = atomicNumber b) : a = b := by
  apply Fin.ext
  unfold atomicNumber at h
  omega
def embed (e : Element) : Fin 119 := ⟨e.val, by have h := e.isLt; omega⟩
theorem embed_unique (a b : Element) (h : embed a = embed b) : a = b := by
  apply Fin.ext
  exact congrArg (fun x : Fin 119 => x.val) h
theorem oldRelationsPreserved (a b : Relation Element)
    (h : a.map embed = b.map embed) : a = b :=
  map_injective embed embed_unique a b h
end DomainStructure


namespace SignalY.Recovery
 def Word : Nat → Type
 | 0 => Unit
 | n+1 => Fin 3 × Word n
 def encode : (n : Nat) → Word n → Nat
 | 0, _ => 0
 | n+1, (d,w) => d.val + 3 * encode n w
 def decode : (n : Nat) → Nat → Word n
 | 0, _ => ()
 | n+1, r => (⟨r % 3, Nat.mod_lt _ (by decide)⟩, decode n (r / 3))
 theorem recover : ∀ n (w : Word n), decode n (encode n w) = w := by
   intro n
   induction n with
   | zero => intro w; cases w; rfl
   | succ n ih =>
     intro w
     rcases w with ⟨d,w⟩
     have hd := d.isLt
     have hm : (d.val + 3 * encode n w) % 3 = d.val := by omega
     have hq : (d.val + 3 * encode n w) / 3 = encode n w := by omega
     simp only [encode, decode]
     apply Prod.ext
     · exact Fin.ext hm
     · rw [hq, ih]
 theorem bounded : ∀ n (w : Word n), encode n w < 3^n := by
   intro n
   induction n with
   | zero => intro w; cases w; decide
   | succ n ih =>
     intro w
     rcases w with ⟨d,w⟩
     have h := ih w
     have hd := d.isLt
     simp only [encode, Nat.pow_succ]
     omega
 theorem reconstruct : ∀ n r, r < 3^n → encode n (decode n r) = r := by
   intro n
   induction n with
   | zero => intro r h; simp only [encode]; omega
   | succ n ih =>
     intro r h
     have hq : r / 3 < 3^n := by rw [Nat.pow_succ] at h; omega
     simp only [encode, decode]
     rw [ih _ hq]
     omega
end SignalY.Recovery
namespace SignalY.Recovery
 def truncate : (n k : Nat) → Word (k+n) → Word n
 | 0, _, _ => ()
 | n+1, k, w => (w.1, truncate n k w.2)
 theorem truncate_decode : ∀ n k r, truncate n k (decode (k+n) r) = decode n r := by
   intro n
   induction n with
   | zero => intro k r; rfl
   | succ n ih => intro k r; exact congrArg (fun w : Word n => ((⟨r % 3, Nat.mod_lt _ (by decide)⟩ : Fin 3), w)) (ih k (r / 3))
 theorem encode_decode_mod : ∀ n r, encode n (decode n r) = r % 3^n := by
   intro n
   induction n with
   | zero => intro r; simp [encode, Nat.mod_one]
   | succ n ih =>
     intro r
     simp only [encode, decode, Nat.pow_succ]
     rw [ih, Nat.mul_comm (3^n) 3]
     exact Nat.mod_mul.symm
end SignalY.Recovery
namespace SignalY.Recovery
 theorem connected_parent (n k : Nat) (w : Word (k+n)) : encode n (truncate n k w) = encode (k+n) w % 3^n := by
   have h := truncate_decode n k (encode (k+n) w)
   rw [recover] at h
   rw [h, encode_decode_mod]
end SignalY.Recovery
namespace Tracework.RecursiveGrowth
 abbrev Space (n : Nat) := Fin n → Fin 3
 def project {n m : Nat} (h : n ≤ m) (x : Space m) : Space n := fun i => x ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩
 def third {n : Nat} (x y : Space n) : Space n := fun i => x i + x i - y i
 theorem compose {n m k : Nat} (h : n ≤ m) (g : m ≤ k) (x : Space k) : project h (project g x) = project (Nat.le_trans h g) x := rfl
 theorem affine {n m : Nat} (h : n ≤ m) (x y : Space m) : project h (third x y) = third (project h x) (project h y) := rfl
 def observe {n : Nat} (x : Space n) (i j : Fin n) (d : Fin 3) := x i + d * x j
 theorem observation {n m : Nat} (h : n ≤ m) (x : Space m) (i j : Fin n) (d : Fin 3) : observe (project h x) i j d = observe x ⟨i.val,Nat.lt_of_lt_of_le i.isLt h⟩ ⟨j.val,Nat.lt_of_lt_of_le j.isLt h⟩ d := rfl
 def lift {n m : Nat} (h : n ≤ m) (s : Space n → Prop) := fun x => s (project h x)
 theorem alternatives {n m : Nat} (h : n ≤ m) (s t : Space n → Prop) (x : Space m) : lift h (fun y => s y ∨ t y) x ↔ lift h s x ∨ lift h t x := Iff.rfl
end Tracework.RecursiveGrowth
namespace SignalY.Recovery
open Tracework.RecursiveGrowth
 def coords : (n : Nat) → Word n → Space n
 | 0, _, i => Fin.elim0 i
 | n+1, w, i => Fin.cases w.1 (coords n w.2) i
 def word : (n : Nat) → Space n → Word n
 | 0, _ => ()
 | n+1, x => (x 0, word n (fun i => x i.succ))
 theorem word_coords : ∀ n (w : Word n), word n (coords n w) = w := by
   intro n
   induction n with
   | zero => intro w; cases w; rfl
   | succ n ih =>
     intro w
     rcases w with ⟨d,w⟩
     change (d, word n (coords n w)) = (d,w)
     exact congrArg (fun v : Word n => (d,v)) (ih w)
 theorem coords_word : ∀ n (x : Space n), coords n (word n x) = x := by
   intro n
   induction n with
   | zero => intro x; funext i; exact Fin.elim0 i
   | succ n ih =>
     intro x
     funext i
     refine Fin.cases ?_ (fun j => ?_) i
     · rfl
     · exact congrFun (ih (fun j => x j.succ)) j
 def wordThird {n : Nat} (x y : Word n) : Word n := word n (third (coords n x) (coords n y))
 theorem affine_transport {n : Nat} (x y : Word n) : coords n (wordThird x y) = third (coords n x) (coords n y) := coords_word _ _
end SignalY.Recovery
namespace SignalY.Recovery
open Tracework.RecursiveGrowth
 theorem coord_parent : ∀ n k (w : Word (k+n)), coords n (truncate n k w) = project (Nat.le_add_left n k) (coords (k+n) w) := by
   intro n
   induction n with
   | zero => intro k w; funext i; exact Fin.elim0 i
   | succ n ih =>
     intro k w
     funext i
     refine Fin.cases ?_ (fun j => ?_) i
     · rfl
     · exact congrFun (ih k w.2) j
 theorem unified_parent (n k : Nat) (w : Word (k+n)) :
    coords n (truncate n k w) = project (Nat.le_add_left n k) (coords (k+n) w) ∧
    encode n (truncate n k w) = encode (k+n) w % 3^n := ⟨coord_parent n k w, connected_parent n k w⟩
end SignalY.Recovery
namespace SignalY.Recovery
open Tracework.RecursiveGrowth
 theorem affine_parent (n k : Nat) (x y : Word (k+n)) : truncate n k (wordThird x y) = wordThird (truncate n k x) (truncate n k y) := by
   have h : coords n (truncate n k (wordThird x y)) = coords n (wordThird (truncate n k x) (truncate n k y)) := by
     rw [coord_parent, affine_transport, affine, affine_transport, coord_parent, coord_parent]
   exact (word_coords n _).symm.trans ((congrArg (word n) h).trans (word_coords n _))
 theorem observation_parent (n k : Nat) (w : Word (k+n)) (i j : Fin n) (d : Fin 3) : observe (coords n (truncate n k w)) i j d = observe (coords (k+n) w) ⟨i.val, Nat.lt_of_lt_of_le i.isLt (Nat.le_add_left n k)⟩ ⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.le_add_left n k)⟩ d := by
   rw [coord_parent]; rfl
end SignalY.Recovery
namespace SignalY.Recovery
open Tracework.RecursiveGrowth
 def tetra (a b : Fin 3) (i : Fin 4) : Fin 3 := if i.val = 0 then a else if i.val = 1 then b else if i.val = 2 then a+b else a+b+b
 def tetraRead {n : Nat} (w : Word n) (i j : Fin n) : Space 4 := tetra (coords n w i) (coords n w j)
 theorem tetra_parent (n k : Nat) (w : Word (k+n)) (i j : Fin n) : tetraRead (truncate n k w) i j = tetraRead w ⟨i.val, Nat.lt_of_lt_of_le i.isLt (Nat.le_add_left n k)⟩ ⟨j.val, Nat.lt_of_lt_of_le j.isLt (Nat.le_add_left n k)⟩ := by
   unfold tetraRead
   rw [coord_parent]
   rfl
 theorem tetra_recover (a b : Fin 3) : tetra a b 0 = a ∧ tetra a b 1 = b := by decide +revert
 theorem tetra_two_positions : ∀ (a b c d : Fin 3) (i j : Fin 4), i ≠ j → tetra a b i = tetra c d i → tetra a b j = tetra c d j → a = c ∧ b = d := by decide
end SignalY.Recovery
namespace SignalY.ElementCarrier
open SignalY.Recovery
 def slotWord (e : Fin 119) : Word 5 := decode 5 e.val
 theorem slot_recover (e : Fin 119) : encode 5 (slotWord e) = e.val := reconstruct 5 e.val (by have h := e.isLt; omega)
 theorem slot_injective (a b : Fin 119) (h : slotWord a = slotWord b) : a = b := by
   apply Fin.ext
   exact (slot_recover a).symm.trans ((congrArg (encode 5) h).trans (slot_recover b))
 def elementWord (e : DomainStructure.Element) : Word 5 := slotWord (DomainStructure.embed e)
 theorem element_injective (a b : DomainStructure.Element) (h : elementWord a = elementWord b) : a = b := DomainStructure.embed_unique a b (slot_injective _ _ h)
 theorem relation_recover (a b : DomainStructure.Relation DomainStructure.Element) (h : a.map elementWord = b.map elementWord) : a = b := DomainStructure.map_injective elementWord element_injective a b h
 theorem element_atomic (e : DomainStructure.Element) : encode 5 (elementWord e) + 1 = DomainStructure.atomicNumber e := by
   exact congrArg (fun x => x+1) (slot_recover (DomainStructure.embed e))
end SignalY.ElementCarrier
