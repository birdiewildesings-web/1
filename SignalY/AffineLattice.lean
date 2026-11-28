import SignalY.RecursiveAffine
namespace SignalY.AffineLattice
open SignalY.Recovery SignalY.RecursiveAffine
 def Meet {n : Nat} (s t : Word n -> Prop) := fun x => And (s x) (t x)
 def Join {n : Nat} (s t : Word n -> Prop) := Hull (fun x => Or (s x) (t x))
 theorem meet_closed {n : Nat} (s t : Word n -> Prop) (hs : Closed s) (ht : Closed t) : Closed (Meet s t) := by
  intro a b ha hb
  exact And.intro (hs a b ha.1 hb.1) (ht a b ha.2 hb.2)
 theorem meet_greatest {n : Nat} (s t u : Word n -> Prop) (hs : forall x, u x -> s x) (ht : forall x, u x -> t x) : forall x, u x -> Meet s t x := fun x h => And.intro (hs x h) (ht x h)
 theorem join_closed {n : Nat} (s t : Word n -> Prop) : Closed (Join s t) := closed _
 theorem join_left {n : Nat} (s t : Word n -> Prop) (x : Word n) (h : s x) : Join s t x := extensive _ x (Or.inl h)
 theorem join_right {n : Nat} (s t : Word n -> Prop) (x : Word n) (h : t x) : Join s t x := extensive _ x (Or.inr h)
 theorem join_least {n : Nat} (s t u : Word n -> Prop) (hu : Closed u) (hs : forall x, s x -> u x) (ht : forall x, t x -> u x) : forall x, Join s t x -> u x := least _ u hu (fun x h => Or.elim h (hs x) (ht x))
end SignalY.AffineLattice