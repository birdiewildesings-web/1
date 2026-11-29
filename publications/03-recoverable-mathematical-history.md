# Recoverable Mathematical History
## Signal Y: Exact Representation, Relational Replay and Reconstruction
James — Signal Y Research | November 2026 | Preliminary manuscript

## Abstract
We distinguish recovery of values, relations, accumulated changes and historical states. The Signal Y formalization supplies exact ternary encoding, relational replay and composition recovery. Deterministic reconstruction provides a conditional history contract; neither exact encoding nor accumulated change alone guarantees historical recovery or storage savings.

## 1. Exact representation
The dependent carrier Packed := Sigma Word stores a width and a ternary word. The operations pack and unpack satisfy the following theorem.

**Theorem 1.** For every natural number z, unpack(pack(z))=z.

The formal proof is exact_recovery, invoked by CompressedTransport.roundtrip. Applying unpack to an equality of packed values establishes injectivity.

## 2. Relational recovery
**Theorem 2.** For every binary relation R on natural numbers, transport(R)(pack(a),pack(b)) iff R(a,b).

Proof. Transport supplies witnesses x,y whose packed values equal pack(a),pack(b). Injectivity identifies x=a and y=b. The converse uses a,b as witnesses. See CompressedTransport.relation_recovery.

## 3. Composition and restoration
For injective endpoint and intermediate representations, restored transported composition is equivalent to originating composition. CompositionReplay.replay_composition combines composition_transport with replay_relation. This recovers relational membership, not an arbitrary execution trace.

## 4. Accumulated movement
Define Δf(0)=0 and Δf(n+1)=Δf(n)+f(n+1)−f(n) for f:ℕ→ℤ.

**Theorem 3.** Δf(n)=f(n)−f(0).

Proof. Induction on n; the intermediate f(n) cancels in the successor step. See TelescopingBundle.telescope.

The packedTelescope declaration combines this identity with relation recovery. The multiplicativeDelta and packedProduct declarations apply the same construction to products.

**Counterexample.** The histories (0,1,0) and (0,2,0) have identical endpoints and accumulated change, but different intermediate states. Telescoping is not full historical reconstruction.

## 5. Deterministic reconstruction contract
For a fixed transition F and initial state s, define H(s,0)=s and H(s,n+1)=F(H(s,n)). A representation retaining s, F and n determines H(s,n). This is a general mathematical observation, not a claim of a new verified Signal Y history theorem.

For a pair of primary integer roles and a third role defined by a function G, the intended reconstruction is (a_n,b_n)=F^n(a_0,b_0), c_n=G(a_n,b_n). The following specialization supplies a specific transition and mathematical proof. External inputs must also be retained if they affect transitions.

### Originating paired operation

Define (a,b)⋆(c,d)=(ac+bd,ad+bc), with identity (1,0). Total T(a,b)=a+b and balance B(a,b)=a−b are multiplicative under ⋆, by direct expansion. Thus the two channels of the j-fold product are (a+b)^j and (a−b)^j. This is the standard diagonalization of the paired multiplication, not a claim of a new algebraic identity. See [Proof008](../SignalYExternal/Proof008.lean), total and balance.

### Theorem 4 (Arithmetic replay)

Fix an originating pair (a,b) of integers. Define P_0=Q_0=1, P_(j+1)=P_j(a+b), Q_(j+1)=Q_j(a-b). Define D_j=P_j−Q_j.

For every natural index j, P_j=(a+b)^j and Q_j=(a-b)^j. Hence D_j=(a+b)^j−(a-b)^j.

Proof. At zero both powers equal one. The successor follows from the recursive definitions and the successor law for integer powers. Subtraction establishes the third role. ∎

The local Signal Y proof container implements this recurrence as SignedCarrier.replayRoles and connects it to the originating copies construction through role_transition, replay_history and replay_third. The originating integer pair and index determine all three roles, including every earlier indexed state by replay at the earlier index. The index and originating pair are retained, not inferred from the final roles. For example, originating pairs (1,0) and (−1,0) produce identical roles (1,1,0) at index 2, but different roles at index 1. Thus final-role equality does not imply originating-pair or history equality.

### Theorem 5 (Signed representation)

Define zig(z)=2|z|−1 for negative z and 2|z| otherwise. The negative branch produces odd natural numbers, and the nonnegative branch produces even natural numbers. Equality of encodings therefore implies equality of signs (with zero in the nonnegative branch) and magnitudes. The encoding is injective. For zig(z)<3^n, exact ternary decoding and re-encoding recover zig(z). The local declarations zig_injective, faithful_word and recover_word establish these properties; packed_recover and packed_faithful specialize them to adaptive width.

### Corollary 6 (Pair identity from total and balance)

If integer pairs (x,y) and (u,v) have equal encoded totals and balances, then x+y=u+v and x−y=u−v by injectivity. Adding and subtracting these equalities yields x=u and y=v. The declaration pair_recover establishes this property for the totals and balances of the pairs themselves, not for their arbitrary powered descendants.

### Scope of the arithmetic contract

The replay roles are derived from the original copies construction, not arbitrary independently varying histories. The source also contains triple_move, role_locked, role_destination and role_transition, connecting indexed role values to the triple-lattice carrier. The locked state explicitly retains its role relation; truncation alone does not recover arbitrary discarded information.

Source inspected: local signal-y-rust/proof-container/generated/signed-history.lean, importing SignalYExternal.Proof008. The source was retrieved from the Windows workspace. The local bundle was independently checked with native Windows Lean 4.36.0, exit code 0, with 20 axiom reports and one unused-hypothesis warning. The public Proof008 dependency matches the local source after newline and trailing-whitespace normalization. The checked source is published as [SignedHistory.lean](SignedHistory.lean), commit 5d1fddabde437e8c147a0c4e6714597ccebf93f4. The replay theorems report propext and Quot.sound; the full bundle also uses Classical.choice. From a built checkout with Proof008 available, run `lake env lean publications/SignedHistory.lean`. A clean public-revision build remains outstanding. The mathematical arguments above are supplied separately. No Rust implementation correctness or measured compression ratio is claimed.

## 6. Locked referent and ancestry
Root identity and carrier recovery are separate obligations. A locked relation can remain unchanged while projection loses carrier distinctions. A history representation must specify whether it recovers values, relations, intermediate states or provenance. The Ledger is an implementation direction, not a theorem of complete historical recovery.

## 7. Conclusions
Exact encoding supplies injectivity; injectivity supplies relational recovery; composition replay preserves the specified intermediate relationship. Historical reconstruction requires additional information about the generating process. Storage efficiency and executable correctness require separate evidence.

## References
- [Paper I](01-the-relational-universe.md)
- [Proof008](../SignalYExternal/Proof008.lean)
- [SignedHistory](SignedHistory.lean)
- [CompressedTransport](../SignalY/CompressedTransport.lean)
- [RelationReplay](../SignalY/RelationReplay.lean)
- [CompositionReplay](../SignalY/CompositionReplay.lean)
- [TelescopingBundle](../SignalY/TelescopingBundle.lean)
- [Paper II](02-the-triple-lattice-structure.md)

Status: preliminary mathematical manuscript. The local arithmetic replay source has been inspected; local compiler reproduction and public proof publication are complete; clean public-revision reproduction remains outstanding.
