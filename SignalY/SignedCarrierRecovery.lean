import SignalY.AffineLockedLattice
import SignalY.FastRecovery

open SignalY.Recovery

namespace SignalY.AffineLockedLattice
 def signedCode (z : Int) : Nat := if z < 0 then 2*z.natAbs-1 else 2*z.natAbs
 theorem signedCode_injective (a b : Int) (h : signedCode a = signedCode b) : a = b := by
  unfold signedCode at h
  split at h <;> split at h <;> omega
 theorem signed_carrier_recovery (z : Int) :
    encode (SignalY.FastWidth.width (signedCode z)) (SignalY.ExtendedCarrier.carrier (SignalY.FastWidth.width (signedCode z)) (signedCode z)) = signedCode z :=
  SignalY.FastRecovery.exact_recovery _
#print axioms signedCode_injective
#print axioms signed_carrier_recovery
end SignalY.AffineLockedLattice
