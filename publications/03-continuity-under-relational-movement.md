# Continuity Under Relational Movement

### Signal Y: Preservation, Composition and Recovery Across Mathematical Representations

**James — Signal Y Research**  
November 2026 | Preliminary research manuscript

## Abstract

I investigate the mathematical conditions under which relationships remain identifiable through changes in their surrounding representations. Signal Y connects relational transport, injective representation, composition, affine projection and backward alignment. Its central universal composition theorem establishes injectivity as necessary and sufficient for preservation and reflection of composition under a common encoding.

## I. Introduction

The foundational observational unit is U = (A,B,R). Movement changes representations; continuity concerns the relationships preserved through those changes.

## II. Relational transport

For maps f:A→X and g:B→Y, define L(f,g)(R)(x,y) iff there exist a,b with R(a,b), f(a)=x and g(b)=y. Every originating witness transports, but reflection requires additional conditions.

## III. Recovery

Under injective endpoint maps, L(f,g)(R)(f(a),g(b)) iff R(a,b). Injectivity identifies the originating witnesses. See recovery and recover_relation.

## IV. Composition

For R:A×B→Prop and S:B×C→Prop, composition is existential quantification over a common intermediate witness. Transport commutes with composition when the intermediate encoding is injective. See composition and audit.

## V. Universal composition condition

The theorem SignalY.Audit.universal establishes that f:A→X is injective iff for all binary relations R,S on A and endpoints a,c, transported composition at f(a),f(c) is equivalent to originating composition at a,c.

Necessity follows by considering singleton diagonal relations at a and b with f(a)=f(b). Their transported composition exists; reflection forces a=b. Sufficiency follows from composition and endpoint recovery. The theorem applies to arbitrary types, not merely finite carriers.

## VI. Nested movement

For compatible ternary projections π₁ and π₂, encode(π₂(π₁(w))) equals the original encoding modulo 3ⁿ, where n is the final width. The declarations nested_residue and nested_relation establish the arithmetic and relational correspondences.

## VII. Forward movement and backward residual

Forward image and residual satisfy P₊(S)⊆Q iff S⊆P*(Q). The declarations parent_adjunction, forward_union and residual_meet establish the corresponding properties for the defined parent movement. Backward alignment is not necessarily inverse reconstruction.

## VIII. Affine continuity

For the defined ternary projection, π(Hull(S))=Hull(π(S)). The audit declaration cross connects forward parent movement with the projected affine hull. ProjectionBoundary establishes that projection does not universally preserve intersections.

## IX. Relational identity

LockedState retains R=R₀ while advance transforms the carrier. Under injective endpoint encodings, locked_transition derives relation equality from transport equivalence. Under successive equivalences, locked_history establishes Rᵢ=R₀ for every natural-number index.

## X. Exact representation and compression

The round trip unpack(pack(z))=z establishes injectivity. compressed_instance applies the universal composition theorem to packed natural numbers. Exact encoding differs from projection and does not alone establish storage savings.

## XI. Atomic representations

atom_identity establishes equality reflection for the defined packed atomic states. atomic_instance and element_instance instantiate universal composition for atomic and element representations. These are mathematical models, not empirical validation of atomic physics.

## XII. Boundary of continuity

Transport, reflection, composition, closure preservation and locked identity are distinct properties. Each requires its own preservation conditions. Noninjectivity defeats universal reflection, not necessarily every individual relationship.

## XIII. Formal verification

See recovery, composition, audit, universal, recover_relation, relation_identity, nested_residue, nested_relation, parent_adjunction, forward_union, residual_meet, locked_history, compressed_instance, atomic_instance and projection_rejection in the linked sources.

## XIV. Conclusions

Continuity can be investigated through explicit preservation conditions rather than apparent similarity. Movement does not require the originating relationship to be lost. Recovery does not require every representation to remain unchanged. The relationship is what is kept.

## References

- James. The Relational Universe; The Triple-Lattice Structure. Preliminary manuscripts, November 2026.
- Birkhoff, G. (1948). Lattice Theory, second edition.
- Nation, J. B. Notes on Lattice Theory.
- [Audit.lean](../Audit.lean)
- [RelationRecovery](../SignalY/RelationRecovery.lean)
- [MovementAdjunction](../SignalY/MovementAdjunction.lean)
- [MovementComposition](../SignalY/MovementComposition.lean)
- [ThreeLatticeSequence](../SignalY/ThreeLatticeSequence.lean)
- [ProjectionBoundary](../SignalY/ProjectionBoundary.lean)

Editorial status: condensed manuscript; source declarations inspected, compiler not rerun.
