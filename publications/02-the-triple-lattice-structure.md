# The Triple-Lattice Structure

### Signal Y: Affine Alignment, Exact Membership and Residue-Cylinder Movement

**James — Signal Y Research**  
November 2026 | Preliminary research manuscript

## Abstract

I investigate the mathematical connection between three distinct lattice structures through which relational movement can be represented without displacement of an originating relationship.

The proposed architecture consists of the affine lattice, the exact subset lattice and the residue-cylinder lattice. These structures retain their individual mathematical operations while participating in a connected sequence of closure, projection, membership and representation.

The affine lattice supplies the initial alignment structure. Exact subset membership establishes distinguishable boundaries, while residue-cylinder representation permits nested relationships to be examined across successive carrier widths.

A locked referent distinguishes the continuity of a relationship from the movement of its surrounding carrier. Formal constructions in Lean establish equivalences between the three representations, preservation of affine closure, repeated projection and conditional backward alignment.

The resulting architecture provides a mathematical foundation for investigating repeated relational movement without requiring the three lattices to collapse into a single representation.

## I. Introduction

A mathematical relationship may participate in multiple representations without those representations being identical.

The problem is to establish which properties remain continuous as movement occurs between them.

Conventional mathematical constructions frequently examine individual structures through their internal operations. Signal Y investigates the additional relationships that arise when distinct structures participate in a connected movement architecture.

The objective is not to introduce three independent descriptions of reality, but to establish a mathematical connection through which their respective operations can be sequenced.

The foundational relationship remains A/B/R.

A and B retain their distinction. R establishes their connection.

The triple-lattice architecture investigates how this connection may remain identifiable while its surrounding mathematical representation changes.

## II. The Three Lattices

### A. The affine lattice

The affine lattice supplies the initial closure and alignment structure.

Let Wₙ denote the carrier of ternary words of width n, and let S be a predicate on that carrier.

The affine hull of S is the least affine-closed predicate containing S.

For the defined ternary carriers, affine closure is generated through the third-point operation. The corresponding affine lattice admits intersection and the affine hull of a union as its meet and join operations.

The affine structure establishes relationships between generators before their representation is transformed.

This ordering is significant. The architecture does not begin by independently constructing three representations and subsequently attempting to reconcile them.

It begins with affine closure and derives the connected representations through defined operations.

### B. The exact subset lattice

The exact subset lattice represents membership and inclusion.

Its operations include union, intersection and relational image.

Given a projection π and an affine hull H(S), the exact projected image is

E(S) = π(H(S)).

The exact subset structure establishes which elements participate in the projected representation.

It does not assume that projection preserves every distinction within the originating carrier.

Distinct originating elements may correspond to the same projected element. Such collisions establish a boundary between projected continuity and complete recovery.

### C. The residue-cylinder lattice

The residue-cylinder lattice represents nested ternary residues and compatible projections between carrier widths.

Let eₙ denote the encoding of a ternary word into its corresponding residue representation.

The residue stage represents the projected affine structure through this encoding.

The residue-cylinder architecture permits relationships to be examined across successive levels without requiring every level to retain an identical carrier.

Its mathematical connection to the exact subset and affine lattices is established through membership equivalences.

## III. Affine-First Sequencing

The sequencing architecture begins with a generating predicate S.

Its movement proceeds through the following connected operations:

1. Affine closure of S.
2. Exact projection of the closed structure.
3. Residue representation of the projected membership.
4. Identification with the projected affine hull.
5. Subsequent carrier advance.

For the defined ternary-word projection π, Signal Y establishes

π(Hull(S)) = Hull(π(S)).

This equality permits affine closure to remain aligned with projection.

The result is not asserted for arbitrary mathematical mappings. It concerns the projection and closure operations defined within the formal architecture.

The affine lattice supplies the alignment condition through which the exact and residue representations are connected.

## IV. The Three-Lattice Equivalence

Let S be a predicate on Wₖ₊ₙ and let p belong to Wₙ.

Define:

Eₙ,ₖ(S) = Image(πₙ,ₖ, Hull(S))

Cₙ,ₖ(S) = ResidueImageₙ,ₖ(Hull(S))

Hₙ,ₖ(S) = Hull(Image(πₙ,ₖ, S))

The central sequencing relationship is

Eₙ,ₖ(S)(p) ⇔ Cₙ,ₖ(S)(eₙ(p))

and

Cₙ,ₖ(S)(eₙ(p)) ⇔ Hₙ,ₖ(S)(p).

These equivalences establish that membership in the exact projected image corresponds to membership in the residue representation and the projected affine hull.

The formal declaration `cycle` establishes this relationship in Lean.

The declaration `cycle_closed` additionally establishes that the carrier recovered from the residue stage is affine-closed.

The three lattices therefore remain mathematically distinct while sharing a connected membership condition.

Their connection does not require their internal operations to become identical.

## V. The Locked Referent

Movement between mathematical representations introduces the possibility that an originating relationship becomes indistinguishable from a subsequently constructed relationship.

Signal Y addresses this distinction through a locked referent.

Let R₀ be an originating relation between structures A and B.

A locked state consists of:

- A relation R between A and B.
- An identity condition R = R₀.
- A carrier predicate on Wₙ.

The corresponding Lean structure is:

```lean
structure LockedState (A B : Type)
    (root : Tracework.Rel A B) (n : Nat) where
  relation : Tracework.Rel A B
  identity : relation = root
  carrier : Word n → Prop
```

The carrier may undergo transformation while the relation and its identity condition remain retained.

The `advance` operation constructs a new carrier through the residue stage while preserving the originating relation.

The theorem `advance_locked` establishes that the advanced state retains the root relation.

The theorem `advance_alignment` establishes that the advanced carrier corresponds to the projected affine hull.

These results distinguish two mathematical properties:

The continuity of the originating relation.

The alignment of the transformed carrier.

Both are necessary to describe the locked movement architecture.

## VI. Repeated Relational Movement

A single correspondence between mathematical representations does not establish continuity through subsequent movement.

The architecture must also examine composition.

Let π₁ and π₂ denote two successive projections between compatible ternary carriers.

The formal declaration `cycle_repeat` establishes that two successive residue-stage transformations correspond to

Hull(π₂(π₁(S))).

The intermediate affine closure does not introduce an additional discrepancy into the resulting projected hull.

This follows from the established correspondence between affine closure and projection, together with the idempotence of affine closure.

The sequencing architecture can therefore reuse the resulting affine carrier as the input to a subsequent stage.

The repeated structure is not a return to an identical carrier.

It is a recurrence of the mathematical correspondence through which movement is established.

### A. The 1–2–3 sequence

The recurring sequence can be represented as

Affine → Exact → Residue → Affine.

Each completed sequence establishes the carrier conditions for another advance.

The originating relationship supplies the locked referent around which this movement is investigated.

The term oscillation describes the recurring interaction between the representations. It does not, by itself, establish a physical oscillation, periodic trajectory or sinusoidal motion.

The currently cited formal results establish compatible stages and repeated composition. A general dynamical interpretation requires additional definitions.

### B. Relational drift

A distinction must be maintained between carrier transformation and relational drift.

A carrier may change without changing its originating relation.

Conversely, a representation may appear structurally similar while concealing a change in its originating relationship.

The theorem `locked_transition` establishes that, under injective endpoint encodings, equivalence of transported relations corresponds to equality of the original relations.

The theorem `locked_history` extends this result to a sequence of relations indexed by natural numbers.

If every successive transported relation is equivalent under the specified injective encodings, then

Rᵢ = R₀

for every index i.

This establishes conditional preservation of relational identity throughout an indexed history.

It does not require the surrounding carrier to remain stationary.

## VII. Backward Alignment

A target structure may be investigated backward through the operations necessary for its construction.

Let Q be an affine-closed target predicate.

For the defined parent relation P, forward movement and backward residual satisfy the adjunction

P₊(S) ⊆ Q ⇔ S ⊆ P*(Q).

The forward operation identifies reachable targets. The backward residual identifies originating elements whose related targets satisfy the target condition.

The theorem `anchored_projection` establishes the correspondence between containment of the residue stage within an affine-closed target and satisfaction of the backward residual by the original generators.

Consequently, target alignment may be investigated at the generator level rather than exclusively at the final representation.

The theorem `affine_locked_advance` combines this backward alignment condition with preservation of the root relation.

The theorem `affine_locked_repeat` establishes root identity and target containment through two successive carrier advances under its stated hypotheses.

The resulting construction connects backward investigation, affine closure, residue movement and locked relational identity.

## VIII. Preservation and Recovery

The triple-lattice architecture distinguishes preservation from recovery.

A projected relationship may remain valid even when the originating representation cannot be uniquely reconstructed.

Consider a projection that removes one coordinate from a ternary word.

The words (0,0) and (1,0) may both project to the same one-coordinate word.

Their projected membership is preserved, but their original distinction is not recoverable from that projection alone.

Signal Y therefore does not equate projection with lossless compression.

Exact recovery requires additional mathematical conditions, such as injectivity or retention of sufficient originating information.

The locked referent preserves the identity of the recorded relation. It does not automatically reconstruct every discarded carrier coordinate.

This distinction establishes a mathematical boundary between continuity, representation and ancestry.

## IX. Formal Verification

The principal constructions of the triple-lattice architecture are represented in the Signal Y Lean library.

The relevant declarations include:

| Declaration | Mathematical property |
|---|---|
| `cycle` | Three-stage membership equivalence |
| `cycle_closed` | Affine closure of the resulting carrier |
| `cycle_repeat` | Composition of successive stages |
| `locked_cycle` | Relational identity and stage equivalence under injective encodings |
| `locked_transition` | Transport equivalence and relation equality |
| `locked_history` | Preservation of relation identity across an indexed history |
| `anchored_projection` | Backward alignment with a closed target |
| `advance_locked` | Preservation of the root relation |
| `advance_alignment` | Correspondence with the projected affine hull |
| `affine_locked_advance` | Locked identity and target containment |
| `affine_locked_repeat` | Locked identity and containment across successive advances |

The formal statements retain their individual hypotheses.

Their combination does not establish unrestricted equivalence between arbitrary lattices or arbitrary physical systems.

The mathematical scope of each construction is determined by its definitions, carrier conditions and proof obligations.

## X. Extension to Other Mathematical Structures

The triple-lattice architecture provides a method for investigating additional mathematical domains through explicit structural correspondence.

An external structure must first be examined through its originating elements and relationships.

Its generators, operations and preservation conditions must then be identified.

Only after these relationships are established can the structure be connected to the existing architecture.

The objective is not to force external mathematical structures into a predetermined representation.

It is to determine whether their relevant relationships can participate in the existing movement architecture without losing the distinctions necessary for their mathematical identity.

Unresolved differences remain available for investigation.

An unsuccessful correspondence establishes a boundary of the attempted construction rather than grounds for discarding its ancestry.

## XI. Conclusions

The triple-lattice architecture establishes a connected mathematical sequence between affine closure, exact subset membership and residue-cylinder representation.

The affine lattice supplies the initial alignment structure.

The exact subset lattice establishes distinguishable membership.

The residue-cylinder lattice supplies a nested representation through which compatible carrier movement can be examined.

Their connection is established through explicit mathematical equivalences rather than assumed structural identity.

A locked referent distinguishes the movement of a carrier from the continuity of its originating relationship.

Backward alignment and repeated composition provide complementary mechanisms for examining the conditions under which this relationship remains identifiable.

The resulting architecture permits movement without requiring the originating relationship to move with its representation.

The three lattices remain distinct.

Their relationship is what is kept.

## XI-A. Relational transport and universal composition

## II. Relational transport

For maps f:A→X and g:B→Y, define L(f,g)(R)(x,y) iff there exist a,b with R(a,b), f(a)=x and g(b)=y. Every originating witness transports, but reflection requires additional conditions.

## III. Recovery

Under injective endpoint maps, L(f,g)(R)(f(a),g(b)) iff R(a,b). Injectivity identifies the originating witnesses. See recovery and recover_relation.

## IV. Composition

For R:A×B→Prop and S:B×C→Prop, composition is existential quantification over a common intermediate witness. Transport commutes with composition when the intermediate encoding is injective. See composition and audit.

## V. Universal composition condition

The theorem SignalY.Audit.universal establishes that f:A→X is injective iff for all binary relations R,S on A and endpoints a,c, transported composition at f(a),f(c) is equivalent to originating composition at a,c.

Necessity follows by considering singleton diagonal relations at a and b with f(a)=f(b). Their transported composition exists; reflection forces a=b. Sufficiency follows from composition and endpoint recovery. The theorem applies to arbitrary types, not merely finite carriers.



## XI-B. Locked identity and repeated movement



Let f and g be injective representations of the originating domains.

Let R and T be two relations between those domains.

The theorem `locked_transition` establishes that equivalence of their transported representations is equivalent to equality of their originating relations.

Formally,

[∀x,y : Transport(f,g,R)(x,y) ⇔ Transport(f,g,T)(x,y)]

⇔ R = T.

Injectivity ensures that distinguishable originating elements remain distinguishable within their representations.

Consequently, equality of the transported relationships can be traced backward to equality of their originating relationships.

This provides a complementary form of relational locking.

Rather than retaining identity solely through a state definition, identity is established through the mathematical conditions of relational transport.

## VI. Continuity Across an Indexed History

Consider a sequence of relations

R₀, R₁, R₂, …

indexed by natural numbers.

Suppose every successive pair satisfies the transported equivalence condition under the specified injective endpoint representations.

The declaration `locked_history` establishes

Rᵢ = R₀

for every natural-number index i.

The proof proceeds by induction.

The originating relation is retained through each successive equivalence.

This result is not restricted to a predetermined finite number of transitions.

Its applicability depends upon the stated equivalence condition holding at every transition.

The history remains relationally continuous under these conditions.



## XI-C. Additional formal connections

The theorem `stage_join` in [AffineLockedLattice.lean](../SignalY/AffineLockedLattice.lean) identifies residue-stage membership of the union of generators with the affine join of their projected images. The theorem `locked_exact_affine` establishes root identity together with equivalence of exact-stage, advanced-carrier and projected affine-hull membership. These are conjunctions of verified properties, not evidence of autonomous physical locking. Positive-width advances reduce carrier width; indefinite nontrivial oscillation is not established.

## References

[1] James. The Relational Universe: Signal Y. Preliminary research manuscript, November 2026.

[2] Birkhoff, G. (1948). Lattice Theory. Second edition. American Mathematical Society.

[3] Nation, J. B. Notes on Lattice Theory.

[4] Signal Y. RecursiveAffine.lean and AffineLattice.lean.

[5] Signal Y. ExactSubset.lean, ResidueCylinder.lean and CylinderConnection.lean.

[6] Signal Y. AffineProjection.lean and AffineBackwardAlignment.lean.

[7] Signal Y. ThreeLatticeSequence.lean.

[8] Signal Y. RelationRecovery.lean and AffineRepeatedHorizon.lean.

[9] Signal Y. Architecture. November 2026.

Source repository: https://github.com/birdiewildesings-web/1
