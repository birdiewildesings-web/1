import Lean
import SignalY.CompressedTransport
namespace Tracework.ResidueGrowth
 theorem projection (n m r : Nat) (h : n ≤ m) : (r % 3^m) % 3^n = r % 3^n := Nat.mod_mod_of_dvd r (Nat.pow_dvd_pow 3 h)
 def neighborhood (n r x : Nat) : Prop := x % 3^n = r
 theorem preserve (n m r x : Nat) (h : n ≤ m) : neighborhood n r (x % 3^m) ↔ neighborhood n r x := by unfold neighborhood; rw [projection n m x h]
 theorem exact_union (n m x : Nat) (h : n ≤ m) (s : Nat → Prop) : s ((x % 3^m) % 3^n) ↔ s (x % 3^n) := by rw [projection n m x h]
open SignalY.CompressedTransport

theorem residueTransport (n m r a b : Nat) (h : n <= m) :
    transport (fun x y => (x % 3^m) % 3^n = r /\ y = r) (pack a) (pack b) <-> a % 3^n = r /\ b = r := by
  rw [relation_recovery, projection n m a h]
#print axioms residueTransport
end Tracework.ResidueGrowth
