# The Relational Universe
## Signal Y: Observation, Relation, Movement and Continuity
James — Signal Y Research | November 2026 | Preliminary manuscript

## Abstract
Signal Y investigates mathematical relationships that remain recoverable through changes of representation. Its foundational unit is (A,B,R), with distinguishable domains A and B and a relation R between them. The research hypothesis is that relational continuity provides a useful organizing principle across mathematical domains. The formal results concern specified mathematical structures; their applicability to physical reality remains an open question.

## 1. Foundation
Let R:A×B→Prop. The unit (A,B,R) is not proposed as a novel definition of a binary relation. The research contribution under investigation is the integration of relational transport, affine closure, exact membership, residue representation and recovery.

## 2. Representation
For maps f:A→X and g:B→Y, define L(R)(x,y) iff there exist a,b with R(a,b), f(a)=x and g(b)=y.

**Theorem 1 (Recovery).** If f and g are injective, L(R)(f(a),g(b)) iff R(a,b).

Proof. The forward implication follows by injectivity of both maps on the existential witnesses. The reverse implication uses a,b as witnesses. See [Audit.lean](../Audit.lean).

## 3. Movement and composition
**Theorem 2 (Composition through a faithful intermediate representation).** Let R:A×B→Prop and S:B×C→Prop, with maps f:A→X, g:B→Y and h:C→Z. If g is injective, then for all x∈X and z∈Z,

L_(f,h)(S∘R)(x,z) iff there exists y∈Y with L_(f,g)(R)(x,y) and L_(g,h)(S)(y,z).

Proof. An originating compositional witness b supplies the intermediate image g(b). Conversely, witnesses b and b' for the two transported relations have g(b)=g(b'); injectivity gives b=b', yielding an originating compositional witness. No injectivity of f or h is required for this image-level equality. See SignalY.Audit.composition.

**Theorem 3 (Universal composition).** For a common encoding f:A→X, preservation and reflection of composition for all binary relations at represented endpoints is equivalent to injectivity of f.

Proof. Injectivity identifies the intermediate witnesses and recovers the endpoints. Conversely, if f(a)=f(b), the transported singleton diagonal relations at a and b compose. Reflection forces a=b. See Audit.universal.

### Boundary and domain independence

For a constant encoding from Bool to Unit, distinct singleton diagonal relations acquire a common transported intermediate witness despite having no originating composition. The declaration IndependentTest.collision_rejected formally rejects universal composition for this encoding. Conversely, IndependentTest.infinite_domain establishes the universal composition instance on the infinite type of Boolean-valued sequences using the injective Option.some representation. The foundational theorem is not restricted to finite carriers.

## 4. Triple-lattice architecture
The affine lattice supplies closure; the exact subset lattice supplies membership; the residue-cylinder lattice supplies nested representation. For the defined ternary projection π, π(Hull(S))=Hull(π(S)). The exact projected image and encoded residue stage have equivalent membership. The detailed construction is developed in [Paper II](02-the-triple-lattice-structure.md).

## 5. Continuity and its boundary
A locked state retains a relation equal to its root while transforming its carrier. This is an explicit invariant, not an independently demonstrated physical locking mechanism. Noninjective projection may erase distinctions; exact encoding and projection must therefore be distinguished.

## 6. Physical interpretation
The relational-universe hypothesis proposes investigating physical structures through recoverable relationships. It is not established by the formal theorems above. A physical theory would require specified observables, dynamics, empirical predictions and comparison with existing theories.

Tegmark's mathematical universe hypothesis provides a contrasting philosophical starting point: the present investigation emphasizes preservation and recovery of relations across representations rather than asserting that physical reality is identical to a mathematical structure.

## 7. Research program
The next mathematical questions concern the scope of the triple-lattice correspondence, conditions for repeated locked movement, and reconstruction of historical states. Novelty relative to existing relational algebra and lattice theory requires independent literature comparison.

## 8. Formal verification and reproducibility

The public [Audit.lean](../Audit.lean) source (blob 5af922faca940e2a448dc7c59ddb4e83c0a46b1a) was rechecked against the local Signal Y library using native Windows Lean 4.36.0, exit code 0. The declarations recovery, composition, audit, universal, infinite_domain and collision_rejected report no axiom dependencies. Application declarations report standard Lean axioms propext, Quot.sound and, for specified applications, Classical.choice. No sorryAx was reported in the successful audit.

Run lake build followed by lake env lean Audit.lean from a repository checkout. Independent clean-build reproduction of the current public revision remains outstanding. The atomic and element instances concern formal carrier models, not experimental validation of physical laws.

## References
- Tegmark, M. (2008). The Mathematical Universe. Foundations of Physics 38, 101–150. doi:10.1007/s10701-007-9186-9.
- Birkhoff, G. (1948). Lattice Theory, second edition.
- Nation, J. B. Notes on Lattice Theory.
- [Signal Y architecture](../ARCHITECTURE.md).
- [Formal audit](../Audit.lean).

Status: revised foundational research manuscript; public audit source successfully rechecked against the local library; no claim of empirical validation or established novelty.
