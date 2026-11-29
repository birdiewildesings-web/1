# The Triple-Lattice Structure

### Signal Y: Affine Alignment, Exact Membership and Residue-Cylinder Movement

**James — Signal Y Research**  
November 2026 | Preliminary research manuscript

## Abstract

We investigate affine closure, exact projected membership and residue-cylinder representation on finite ternary carriers. Coordinate truncation commutes with affine closure and ternary encoding modulo the retained width. The resulting correspondence preserves joins but not arbitrary meets. An explicitly locked relation remains invariant under carrier advance; backward alignment reduces closed-target containment to a generator condition. Retaining the quotient alongside the projected word permits exact reconstruction and preservation of retained tetracode observations. Lean verifies the principal constructions. Carrier-derived locking and mathematical novelty beyond the integrated construction remain open.

## 1. Introduction and relational foundations

Signal Y begins with A/B/R: distinguishable domains A and B and a relation R between them. Movement changes a carrier or representation; continuity concerns the relationships retained through that change. Injective endpoint maps permit exact relational recovery; injectivity of the intermediate map permits composition transport. Universal composition equivalence under a common encoding is equivalent to its injectivity. These results are developed in [Paper I](01-the-relational-universe.md).

## 2. Architecture and sequencing

The affine lattice uses intersection and closure of union. The exact subset lattice uses membership, union, intersection and relational image. The residue-cylinder lattice represents nested ternary residues with compatible projections between widths.

The affine-first sequence is affine closure → exact projected image → residue representation → projected affine hull. The resulting carrier supplies the input for another advance. This recurring 1–2–3 correspondence is the sense of oscillation used here; it does not establish physical periodicity. Positive-width advances decrease carrier width.

A locked state separates relational identity from carrier movement:

```lean
structure LockedState (A B : Type)
    (root : Tracework.Rel A B) (n : Nat) where
  relation : Tracework.Rel A B
  identity : relation = root
  carrier : Word n → Prop
```

Advance copies the relation and identity witness while transforming the carrier through the residue stage. Backward alignment uses the forward-image/residual adjunction P₊(S)⊆Q iff S⊆P*(Q), where the residual selects sources all of whose related targets lie in Q. For closed targets, the generator-level condition suffices.

## 3. Formal mathematical development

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

## 4. Formal verification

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

## 5. Related work and scope of contribution

The closure construction is an instance of generated subalgebra closure for the algebra with binary operation τ. Nation, Notes on Lattice Theory, §§2–3, treats this general construction, including the empty-set convention for signatures without constants. Burris and Sankappanavar, A Course in Universal Algebra (1981), Chapter II, §7, Theorem 7.3, establishes that coordinate projections of direct products are homomorphisms. Accordingly, the affine hull projection identity is not claimed as a new general theorem.

The present construction specializes these established facts to ternary carriers and connects them with arithmetic residue encoding, exact image membership and an explicitly retained relational invariant. The formal contribution documented here is the machine-checked integration, including the failure-of-meet boundary and conditional backward alignment. The locked relation is retained independently of the carrier; no emergent coupling is proved.

The distinction from existing algebraic constructions is not yet sufficient to establish mathematical novelty. In particular, comparison with inverse systems, relational algebra and affine geometries is outstanding. No priority claim is made.

### Tetracode comparison

The observation map (a,b)↦(a,b,a+b,a+2b) is exactly the generator-matrix representation of the established ternary [4,2,3] tetracode, as documented in the Error Correction Zoo entry below. Its two-position recovery property is therefore classical coding theory. The Signal Y construction concerns preservation of these observations under retained carrier projection and their simultaneous verification with reconstruction and affine-stage correspondence, not discovery of the code itself.

### Shared glue bridge to E8 and the E6^4 Niemeier lattice

Let C={T(a,b):a,b∈F_3}. The code has nine elements, dimension two and nonzero weight three. For L=A2 or E6 with roots of squared norm two, the discriminant group L*/L is cyclic of order three. Its nonzero classes have quadratic norm respectively 2/3 or 4/3 modulo 2Z. On four orthogonal copies, the discriminant quadratic form on a codeword of weight w is therefore 2w/3 or 4w/3 modulo 2Z. Both vanish for every codeword of C.

Consequently C is an isotropic subgroup of the discriminant group of L^4. By the standard even-overlattice construction, the inverse image of C under the quotient map (L*)^4→(L*/L)^4 is an even overlattice of index nine. Its determinant is 3^4/9^2=1. For A2^4 this gives the unique positive-definite even unimodular rank-eight lattice E8. For E6^4 it gives the rank-24 Niemeier lattice with root system E6^4: every nonzero glue class has minimum squared norm 3·4/3=4, so no extra roots arise. The E8 construction has 24 originating roots and 216 added roots (eight nonzero codewords, each with 3^3 minimal representatives). The E6^4 construction retains 4·72=288 roots.

This is a shared discriminant-code construction, not an identification of the two Euclidean lattices. The affine stage is the ternary linear code C, the exact stage is membership in C, and residue labels are discriminant classes modulo the base lattice. The two-position recovery theorem recovers the glue label, not an arbitrary Euclidean vector; recovering that vector requires retention of its base-lattice component relative to fixed coset representatives. The existing ternary word projection and the discriminant quotient must be distinguished until an explicit interface is proved.

The finite conditions weight_three, a2_glue_even, e6_glue_even and index_det are checked in [LatticeGlue.lean](LatticeGlue.lean), using the existing Signal Y tetra operation. Native Lean 4.36.0 exited 0; the first three declarations report propext and the last is axiom-free. The discriminant-form and overlattice arguments above are written mathematical deductions using classical lattice theory, not yet complete Lean constructions.

Sources: Conway and Sloane, Sphere Packings, Lattices and Groups, 3rd ed., chapters 7 and 16; https://errorcorrectionzoo.org/c/tetracode and https://errorcorrectionzoo.org/c/niemeier. 

Additional references:
- Albert, V. V. and Faist, P. (eds.), Error Correction Zoo, [4,2,3]₃ Tetracode (2026), https://errorcorrectionzoo.org/c/tetracode. Equation (1), generator matrix. The entry identifies classical lattice connections and cites Conway and Sloane, Sphere Packings, Lattices and Groups (1999), Chapter 7, p. 200 and Chapter 16, p. 408. These lattice connections are literature context, not verified Signal Y extensions.
- J. B. Nation, Notes on Lattice Theory, 2017 version, §§2–3. https://math.hawaii.edu/~jb/lattice2017.pdf
- S. Burris and H. P. Sankappanavar, A Course in Universal Algebra, Graduate Texts in Mathematics 78, Springer, 1981, Chapter II, §7, Theorem 7.3. https://link.springer.com/book/9781461381327 (the theorem was checked in the Millennium Edition).

## 6. Conclusions

The three lattices remain distinct while their membership conditions are connected through affine-first movement. The construction establishes conditional relational continuity, backward alignment and exact reconstruction when sufficient carrier information is retained. Extension to external structures requires explicit mappings of generators, operations and preservation conditions. [Paper III](03-recoverable-mathematical-history.md) examines historical reconstruction separately.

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
