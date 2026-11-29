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

## 1. Introduction

A mathematical relationship may participate in multiple representations without those representations being identical.

The problem is to establish which properties remain continuous as movement occurs between them.

Conventional mathematical constructions frequently examine individual structures through their internal operations. Signal Y investigates the additional relationships that arise when distinct structures participate in a connected movement architecture.

The objective is not to introduce three independent descriptions of reality, but to establish a mathematical connection through which their respective operations can be sequenced.

The foundational relationship remains A/B/R.

A and B retain their distinction. R establishes their connection.

The triple-lattice architecture investigates how this connection may remain identifiable while its surrounding mathematical representation changes.

## 2. Relational foundations

### Relational transport

For maps f:A→X and g:B→Y, define L(f,g)(R)(x,y) iff there exist a,b with R(a,b), f(a)=x and g(b)=y. Every originating witness transports, but reflection requires additional conditions.

### Recovery

Under injective endpoint maps, L(f,g)(R)(f(a),g(b)) iff R(a,b). Injectivity identifies the originating witnesses. See recovery and recover_relation.

### Composition

For R:A×B→Prop and S:B×C→Prop, composition is existential quantification over a common intermediate witness. Transport commutes with composition when the intermediate encoding is injective. See composition and audit.

### Universal composition condition

The theorem SignalY.Audit.universal establishes that f:A→X is injective iff for all binary relations R,S on A and endpoints a,c, transported composition at f(a),f(c) is equivalent to originating composition at a,c.

Necessity follows by considering singleton diagonal relations at a and b with f(a)=f(b). Their transported composition exists; reflection forces a=b. Sufficiency follows from composition and endpoint recovery. The theorem applies to arbitrary types, not merely finite carriers.




## 3. The Three Lattices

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

## 4. Affine-First Sequencing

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

## 5. The Three-Lattice Equivalence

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

## 6. The Locked Referent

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

## 7. Repeated Relational Movement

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

## 8. Backward Alignment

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

## 9. Preservation and Recovery

The triple-lattice architecture distinguishes preservation from recovery.

A projected relationship may remain valid even when the originating representation cannot be uniquely reconstructed.

Consider a projection that removes one coordinate from a ternary word.

The words encoded by 0 and 3 both project to the same one-coordinate word (0).

Their projected membership is preserved, but their original distinction is not recoverable from that projection alone.

Signal Y therefore does not equate projection with lossless compression.

Exact recovery requires additional mathematical conditions, such as injectivity or retention of sufficient originating information.

The locked referent preserves the identity of the recorded relation. It does not automatically reconstruct every discarded carrier coordinate.

This distinction establishes a mathematical boundary between continuity, representation and ancestry.

### Additional formal connections

The theorem `stage_join` in [AffineLockedLattice.lean](../SignalY/AffineLockedLattice.lean) identifies residue-stage membership of the union of generators with the affine join of their projected images. The theorem `locked_exact_affine` establishes root identity together with equivalence of exact-stage, advanced-carrier and projected affine-hull membership. These are conjunctions of verified properties, not evidence of autonomous physical locking. Positive-width advances reduce carrier width; indefinite nontrivial oscillation is not established.


## 10. Formal Verification

The principal constructions of the triple-lattice architecture are represented in the Signal Y Lean library.

The relevant declarations include:

| Declaration | Mathematical property |
|---|---|
| [`journal_full_binding`](JournalBinding.lean) | Simultaneous reconstruction, affine-stage correspondence and tetracode preservation |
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

## 11. Extension to Other Mathematical Structures

The triple-lattice architecture provides a method for investigating additional mathematical domains through explicit structural correspondence.

An external structure must first be examined through its originating elements and relationships.

Its generators, operations and preservation conditions must then be identified.

Only after these relationships are established can the structure be connected to the existing architecture.

The objective is not to force external mathematical structures into a predetermined representation.

It is to determine whether their relevant relationships can participate in the existing movement architecture without losing the distinctions necessary for their mathematical identity.

Unresolved differences remain available for investigation.

An unsuccessful correspondence establishes a boundary of the attempted construction rather than grounds for discarding its ancestry.

## Formal mathematical development

### Definition 1 (Carrier and closure)
Let W_n = F_3^n, with third-point operation τ(a,b) = −a−b coordinatewise. A subset is closed if it contains τ(a,b) whenever it contains a and b. The empty set is allowed. Write H(S) for the intersection of all closed supersets of S.

### Theorem 1 (Projection and closure)
For the coordinate truncation π:W_(k+n)→W_n, π(H(S)) = H(π(S)).

Proof. Truncation commutes with τ. Thus images and inverse images of closed sets are closed. The image π(H(S)) is a closed superset of π(S), yielding H(π(S))⊆π(H(S)). The inverse image of H(π(S)) is a closed superset of S, yielding the reverse inclusion. ∎

Lean: [AffineProjection.hull_projection](../SignalY/AffineProjection.lean).

### Theorem 2 (Three-stage correspondence)
Let e_n be ternary encoding and C(S)={e_(k+n)(w) mod 3^n : w∈H(S)}. For p∈W_n, p∈π(H(S)) iff e_n(p)∈C(S) iff p∈H(π(S)).

Proof. Encoding commutes with truncation modulo 3^n. Injectivity of e_n gives the reverse implication in the first equivalence; Theorem 1 gives the second. ∎

Lean: [ThreeLatticeSequence.cycle](../SignalY/ThreeLatticeSequence.lean).

### Proposition 3 (Failure of meet preservation)
The distinct singleton carriers encoded by 0 and 3 in W_2 both project to 0 in W_1. Their intersection is empty, while the intersection of their images is nonempty. Hence the projection is not a lattice isomorphism. ∎

Lean: [ProjectionBoundary.projection_not_meet](../SignalY/ProjectionBoundary.lean).

### Theorem 4 (Locked transport)
For injective f:A→X and g:B→Y, two relations R,T have equal transported predicates iff R=T.

Proof. Evaluate the transported predicates at (f(a),g(b)). Injectivity recovers R(a,b) and T(a,b), respectively. Equality follows by extensionality. Conversely equality of R,T implies equality of their transports. ∎

### Corollary 5 (Indexed identity)
If successive relations R_i and R_(i+1) have equivalent transports under fixed injective encodings, then R_i=R_0 for every natural index i.

Proof. Theorem 4 gives equality of each successive pair. Induction gives the result. ∎

### Theorem 6 (Backward alignment)
For closed Q⊆W_n, π(H(S))⊆Q iff every w∈S satisfies π(w)∈Q.

Proof. By Theorem 1 the left side is H(π(S))⊆Q. Since Q is closed, minimality and extensivity of H give equivalence to π(S)⊆Q. ∎

### Corollary 7 (Two-stage locked alignment)
Let π_1,π_2 be compatible truncations and let a locked state retain root R_0 with carrier S. If Q is closed and π_2(π_1(S))⊆Q, then two advances retain R_0 and their final carrier lies in Q.

Proof. The advance copies the relation and its identity witness. Applying Theorem 1 twice and idempotence of H identifies the final carrier with H(π_2(π_1(S))). Minimality gives containment in Q. ∎

Lean references for Theorems 4–7: [ThreeLatticeSequence](../SignalY/ThreeLatticeSequence.lean), declarations locked_transition, locked_history, anchored_projection and affine_locked_repeat.

The root invariant is explicit in the state type. These results do not establish autonomous locking, an indefinite nontrivial oscillation, or novelty of the underlying closure and transport lemmas. The integrated construction is the subject of the research claim.

### Theorem 8 (Join preservation)
For arbitrary generator sets S,T, C(S∪T)=e_n[H(π(S)∪π(T))]. In particular, for closed S,T, π(S∨T)=π(S)∨π(T).

Proof. Direct image preserves unions; Theorems 1 and 2 identify the projected hull and its residue representation. ∎

### Theorem 9 (Repeated projection)
For successive compatible truncations π_1,π_2, π_2(π_1(H(S)))=H(π_2(π_1(S))).

Proof. Apply Theorem 1 successively to π_1 and π_2. ∎

### Proposition 10 (Simultaneous locked correspondence)
For a locked state with root R and carrier S, its advance retains R and has carrier membership equivalent both to exact projected membership of H(S) and to membership in H(π(S)).

Proof. The advance copies the relation and identity witness. Theorem 2 supplies both membership equivalences. ∎

Lean: [AffineLockedLattice](../SignalY/AffineLockedLattice.lean), stage_join and locked_exact_affine; [AffineRepeatedHorizon](../SignalY/AffineRepeatedHorizon.lean), repeated_horizon.

These statements characterize a join-preserving carrier transformation with an independently retained relational invariant. They do not prove a nontrivial coupling between the root relation and the carrier. Join preservation and repeated projection follow from established closure principles; the integrated formalization is documented without claiming these consequences as new mathematics.

### Proposition 11 (Relational reconstruction through movement)

Let M:X→Y and D:X→Z. A unique reconstruction map d:M[X]→Z satisfying d(M(x))=D(x) exists if and only if M(x)=M(y) implies D(x)=D(y) for all x,y∈X.

Proof. Necessity follows by applying d to equal images. For sufficiency, assign d(u)=D(x) for any x with M(x)=u. The stated condition makes this assignment independent of the representative. Every u in M[X] has a representative, which also establishes uniqueness. ∎

This standard factorization criterion identifies the precise additional obligation for carrier-derived locking: relational reconstruction must be constant on the fibers of the carrier movement. It does not require injectivity of the entire carrier projection. Establishing the criterion for the actual Signal Y affine and residue carriers, rather than assuming it, remains open. This proposition is a written mathematical argument and is not yet a checked Lean declaration.

### Proposition 12 (Exact recovery on saturated relations)

Let f:A→X and g:B→Y. Define L(R)(x,y) iff there exist a,b with R(a,b), f(a)=x and g(b)=y. Then L(R)(f(a),g(b)) iff R(a,b) for all a,b precisely when R is constant on the fibers of the product map (f,g).

Proof. If R is fiber-constant, any witnesses for L(R)(f(a),g(b)) imply R(a,b); the converse uses a,b themselves. Conversely, if exact recovery holds, pairs with equal images have identical lifted membership and therefore identical original membership. ∎

### Example (Residue collision)
Take f=truncate 1 1 and let u=decode 2 0, v=decode 2 3. The verified projection boundary gives u≠v and f(u)=f(v). With a singleton second domain, the predicates selecting u and v respectively have identical transported images but are distinct. Thus unrestricted relational recovery from this residue projection is impossible. Fiber-constant predicates, by contrast, are recoverable by Proposition 12.

This extends the injective recovery condition to a restricted class of relations without assuming injectivity. It is a standard saturation argument, not a novelty claim. The written proof has not yet been checked in Lean. Whether the actual Signal Y admissible relations satisfy saturation remains to be established.

### Proposition 13 (Affine saturation criterion)
Let π:V→W be a linear projection over F_3, K=ker π, and S=a+U a nonempty affine subspace. Then π⁻¹(π(S))=a+(U+K). In particular S is saturated precisely when K⊆U.

Proof. A vector x belongs to π⁻¹(π(S)) iff π(x)=π(a+u) for some u∈U, equivalently x−a−u∈K. This proves the formula. Equality with S holds precisely when U+K=U. ∎

The empty carrier is separately saturated. Affine closure alone does not imply saturation: a singleton is affine closed but fails saturation whenever the projection has a nonzero kernel. This is consistent with ProjectionBoundary.distinct_children and shared_parent.

This criterion concerns carrier membership, not arbitrary independently stored relations. To obtain relational locking from it, the relation must be defined through the relevant saturated carrier or a separately established fiber-constant reconstruction. This is a written derivation in standard affine algebra; it has not been checked in Lean.

### Proposition 14 (Retained carrier and tetracode observations)
For w∈W_(k+n), write p=π(w) and q=floor(e_(k+n)(w)/3^n). Then w=decode_(k+n)(e_n(p)+3^n q). Consequently the map w↦(p,q) is injective. For any two retained coordinate indices i,j, the tetracode observation T(p_i,p_j) equals the corresponding observation on w. Any two distinct positions of T determine the originating coordinate pair.

Proof. The quotient-remainder identity and exact decoding give the reconstruction formula. Equal parent and remainder therefore imply equal words. The observation equality is tetra_parent. For the final assertion the four coefficient rows (1,0),(0,1),(1,1),(1,2) are pairwise linearly independent over F_3, so any two observations determine the pair. ∎

Formal components: [Continuity](../SignalY/Continuity.lean), reconstruct_child and retained_identity; [Tetracode](../SignalY/Tetracode.lean), tetra_parent and tetra_two_positions.

### Corollary 15 (Relational recovery after retained projection)
For endpoint carriers equipped with the parent-remainder representation of Proposition 14, transport of any binary relation admits exact recovery at represented endpoints.

Proof. Proposition 14 establishes injectivity of both endpoint representations. Apply the relational recovery theorem. ∎

The affine-first stage correspondence remains valid for the projected hull. Exact reconstruction concerns individual retained words; recovering the original generator set from its hull alone is not established. The reconstruction formula, exact-stage equivalence with the projected hull, and preservation of tetracode observations have also been checked simultaneously in [`journal_full_binding`](JournalBinding.lean). Proposition 14's injectivity and two-position recovery use the separately existing declarations; Corollary 15 remains a written deduction. Neither tetracode redundancy nor quotient retention alone establishes storage savings.

### Reproducibility

The combined declaration was checked on native Windows Lean 4.36.0 (compiler commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`), with exit code 0 and reported axioms `propext`, `Classical.choice`, `Quot.sound`. The checked source was published in repository commit `f86d9b5cbde851464b7cd7dd961d6f6f17722fb2`. From a built checkout, run `lake env lean publications/JournalBinding.lean`. The local workspace lacked Git metadata; a clean build at the public revision has not yet been independently reproduced.

## Related work and scope of contribution

The closure construction is an instance of generated subalgebra closure for the algebra with binary operation τ. Nation, Notes on Lattice Theory, §§2–3, treats this general construction, including the empty-set convention for signatures without constants. Burris and Sankappanavar, A Course in Universal Algebra (1981), Chapter II, §7, Theorem 7.3, establishes that coordinate projections of direct products are homomorphisms. Accordingly, the affine hull projection identity is not claimed as a new general theorem.

The present construction specializes these established facts to ternary carriers and connects them with arithmetic residue encoding, exact image membership and an explicitly retained relational invariant. The formal contribution documented here is the machine-checked integration, including the failure-of-meet boundary and conditional backward alignment. The locked relation is retained independently of the carrier; no emergent coupling is proved.

The distinction from existing algebraic constructions is not yet sufficient to establish mathematical novelty. In particular, comparison with inverse systems, relational algebra and affine geometries is outstanding. No priority claim is made.

Additional references:
- J. B. Nation, Notes on Lattice Theory, 2017 version, §§2–3. https://math.hawaii.edu/~jb/lattice2017.pdf
- S. Burris and H. P. Sankappanavar, A Course in Universal Algebra, Graduate Texts in Mathematics 78, Springer, 1981, Chapter II, §7.

## Conclusions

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
