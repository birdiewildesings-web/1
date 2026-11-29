# The Locked Referent

### Signal Y: Relational Identity Under Recursive Carrier Transformation

**James — Signal Y Research**  
November 2026 | Preliminary research manuscript

## Abstract

I investigate the mathematical conditions under which an originating relationship remains identifiable throughout successive transformations of its surrounding carrier.

The Signal Y framework distinguishes relational identity from representational identity. A carrier may undergo movement, projection and recursive nesting without requiring the originating relationship to undergo the same transformation.

The locked referent establishes an explicit distinction between these two operations. Formal constructions in Lean examine root identity, relational transport, affine alignment, backward residuals and repeated carrier movement.

Under injective endpoint representations, equivalence between transported relationships establishes equality between their originating relations. When this condition is maintained throughout successive transitions, relational identity remains continuous across the indexed history.

The resulting framework establishes conditional mathematical preservation of relational identity without requiring representational immobility.

## I. Introduction

Movement introduces change.

The mathematical problem is to determine which relationships must remain identifiable for that movement to retain continuity with its originating structure.

Signal Y begins with the foundational observational unit

U = (A, B, R).

A and B remain distinguishable. R establishes their relationship.

When the surrounding representation changes, the originating relationship may remain identifiable even though its carrier no longer retains its original form.

The locked referent provides a mathematical construction through which this distinction can be investigated.

## II. The Referent

Let R₀ denote an originating relation between domains A and B.

A subsequent representation may contain a relation R.

The identity condition is

R = R₀.

The referent is not defined by the appearance of the surrounding representation.

It is defined through the mathematical relationship retained across the transformation.

Consequently, two representations may differ while retaining the same referent.

Conversely, two representations may appear similar without preserving the same originating relationship.

The distinction must be established mathematically.

## III. The Locked State

The Signal Y formalization defines a locked state as follows:

```lean
structure LockedState (A B : Type)
    (root : Tracework.Rel A B) (n : Nat) where
  relation : Tracework.Rel A B
  identity : relation = root
  carrier : Word n → Prop
```

The state contains three components:

- The relation.
- Its equality to the originating relation.
- The carrier within which movement is represented.

The carrier is permitted to change.

The identity condition remains part of the resulting state.

This construction separates the mathematical referent from its changing representation.

## IV. Carrier Advance

The advance operation transforms a locked state from a carrier of width k+n to a carrier of width n.

The resulting state retains its relation and identity field while deriving its new carrier through the residue stage.

The declaration `advance_locked` establishes

advance(S).relation = R₀.

The declaration `advance_alignment` establishes correspondence between membership in the advanced carrier and membership in the projected affine hull.

These are distinct mathematical results.

The first concerns relational identity.

The second concerns carrier alignment.

The locked-state construction retains the originating relation explicitly. Its significance depends additionally upon establishing the mathematical relationship between the originating and advanced carriers.

## V. Identity Through Relational Transport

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

## VII. The Affine Binding Structure

The locked referent participates in the triple-lattice architecture introduced in Paper II.

Movement proceeds through the connected sequence

Affine → Exact → Residue → Affine.

The affine structure establishes the alignment conditions through which exact projected membership and residue representation correspond.

For the defined projection π,

π(Hull(S)) = Hull(π(S)).

The originating relation remains locked while the surrounding carrier undergoes this transformation.

The affine structure does not independently establish preservation of every possible external relationship.

Its role is to supply the formal carrier alignment conditions within the defined architecture.

## VIII. Backward Alignment

A target structure may be examined through the conditions required of its originating generators.

Let Q be an affine-closed target predicate.

The declaration `anchored_projection` establishes equivalence between containment of the resulting residue stage within Q and satisfaction of the backward residual condition by the originating generators.

The declaration `affine_locked_advance` combines this condition with preservation of the root relation.

The resulting state satisfies both:

R = R₀,

and

AdvancedCarrier ⊆ Q.

The locked referent is therefore connected to a specified target alignment condition.

This permits movement to be investigated backward without requiring the target representation to be identical to its origin.

## IX. Repeated Locked Movement

The declaration `affine_locked_repeat` establishes root identity and target containment across two successive carrier advances under its stated hypotheses.

The surrounding carrier changes through compatible projection.

The originating relationship remains retained.

The triple-lattice sequence supplies the mathematical correspondence through which these advances are connected.

A distinction remains between this two-stage carrier theorem and the arbitrary-index relational identity theorem established by `locked_history`.

The former concerns successive affine carrier alignment.

The latter concerns relation equality throughout an indexed history under successive transport equivalence.

A general theorem combining arbitrary-length carrier alignment with relational locking would require its own explicit statement and verification.

## X. Relational Drift

Relational drift occurs when a subsequent relationship no longer corresponds to its originating referent.

Within the defined architecture, the locked-state invariant excludes changes to the recorded root relation.

Under injective transport, successive relational equivalence likewise excludes changes to the originating relation.

These results establish precise conditions under which relational identity is retained.

They do not establish that every external dynamical system automatically satisfies those conditions.

The mathematical objective is to identify and verify the conditions preventing relational drift rather than assume its absence.

## XI. Movement Without Displacement of the Referent

The carrier and the referent perform different mathematical roles.

The carrier supplies the representation through which movement occurs.

The referent supplies the relationship whose continuity is investigated.

A carrier may contract, expand or change representation where the relevant operations have been defined.

The originating relationship need not undergo the corresponding change.

This distinction permits the investigation of movement without requiring displacement of the referent.

The recurring triple-lattice sequence is investigated around this locked relationship.

Its mathematical meaning is the recurrence of compatible representation operations, not an assumed physical oscillation.

## XII. Recovery and Ancestry

Preserving the referent does not necessarily preserve every historical carrier.

Projection may remove distinctions that cannot subsequently be recovered from the projected representation alone.

Consequently, preservation of root identity must be distinguished from complete historical reconstruction.

The Ledger investigates the retention of originating information, witnesses and ancestry required for recovery.

A locked relationship supplies continuity of identity.

Recoverable history additionally requires sufficient information to reconstruct the intended historical state.

These are complementary research problems.

## XIII. Formal Verification

The principal declarations supporting this investigation are:

| Declaration | Mathematical property |
|---|---|
| `LockedState` | Explicit root identity |
| `advance` | Carrier transformation |
| `advance_locked` | Root relation preservation |
| `advance_alignment` | Projected affine membership |
| `locked_transition` | Transport equivalence and relation equality |
| `locked_history` | Arbitrary-index conditional relation identity |
| `locked_cycle` | Relation identity and three-lattice correspondence |
| `anchored_projection` | Backward alignment |
| `affine_locked_advance` | Locked identity and target containment |
| `affine_locked_repeat` | Two-stage locked alignment |

The conditions of each theorem remain part of its mathematical meaning.

## XIV. Conclusions

The locked referent establishes a distinction between relational identity and representational movement.

The originating relationship may remain identifiable while its surrounding carrier changes.

Injective relational transport provides conditions under which identity can be recovered from transformed representations.

The affine lattice supplies the binding structure through which carrier alignment is investigated across the triple-lattice sequence.

Backward residuals permit target alignment to be examined through originating generators.

The resulting framework investigates continuity without requiring the elimination of movement.

The referent remains locked.

The representation continues to move.

## References

[1] James. The Relational Universe. Signal Y, November 2026.

[2] James. The Triple-Lattice Structure. Signal Y, November 2026.

[3] James. Continuity Under Relational Movement. Signal Y, November 2026.

[4] Signal Y. ThreeLatticeSequence.lean.

[5] Signal Y. RelationRecovery.lean.

[6] Signal Y. AffineBackwardAlignment.lean.

[7] Signal Y. AffineRepeatedHorizon.lean.

[8] Signal Y. Audit.lean.

Source repository: https://github.com/birdiewildesings-web/1
