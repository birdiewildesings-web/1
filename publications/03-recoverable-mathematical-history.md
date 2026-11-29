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

For a pair of primary integer roles and a third role defined by a function G, the intended reconstruction is (a_n,b_n)=F^n(a_0,b_0), c_n=G(a_n,b_n). A specific transition and proof must be supplied before this becomes a verified arithmetic compression contract. External inputs must also be retained if they affect transitions.

## 6. Locked referent and ancestry
Root identity and carrier recovery are separate obligations. A locked relation can remain unchanged while projection loses carrier distinctions. A history representation must specify whether it recovers values, relations, intermediate states or provenance. The Ledger is an implementation direction, not a theorem of complete historical recovery.

## 7. Conclusions
Exact encoding supplies injectivity; injectivity supplies relational recovery; composition replay preserves the specified intermediate relationship. Historical reconstruction requires additional information about the generating process. Storage efficiency and executable correctness require separate evidence.

## References
- [CompressedTransport](../SignalY/CompressedTransport.lean)
- [RelationReplay](../SignalY/RelationReplay.lean)
- [CompositionReplay](../SignalY/CompositionReplay.lean)
- [TelescopingBundle](../SignalY/TelescopingBundle.lean)
- [Paper II](02-the-triple-lattice-structure.md)

Status: preliminary mathematical manuscript. The specific local arithmetic replay checkpoint has not been independently inspected; no claim of its verification is made here.
