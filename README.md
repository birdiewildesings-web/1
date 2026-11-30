<div align="center">

<img src="https://github.com/birdiewildesings-web.png?size=200" width="110" alt="Signal Y profile mark">

# SIGNAL Y

**Relational mathematics · Representation · Movement · Continuity**

Affine invariance / Relational composition / Exact recovery

[**Read the research paper**](publications/SignalY.pdf) &nbsp; · &nbsp; [Architecture](ARCHITECTURE.md) &nbsp; · &nbsp; [Verification](#verification)

<sub>James · Signal Y Research · [@hunt4referent](https://x.com/hunt4referent)</sub>

<br>

![Lean](https://img.shields.io/badge/Lean-4.36.0-444444?style=flat-square) ![Research](https://img.shields.io/badge/Research-Active-B59A55?style=flat-square)

</div>

---

## Affine foundation

For an additive abelian group $G$,

$$
B-A=r,\qquad L_r=\{(A,B)\in G^2:B-A=r\}.
$$

$$
(B+t)-(A+t)=r.
$$

$$
[a,b,c]=a-b+c.
$$

$$
[a,b,b]=[b,b,a]=a,\qquad [a,b,a]=2a-b.
$$

$$
[[a,b,c],d,e]=[a,b,[c,d,e]].
$$

For $x=[a,b,c]$,

$$
a=x-c+b,\qquad b=a+c-x,\qquad c=x-a+b.
$$

These are algebraic consequences of the additive foundation, not new public Lean certification claims.

## Affine-first architecture

The three lattices have distinct operations and are connected through explicit membership and projection relationships.

```mermaid
flowchart TD
    G["Generators"] --> A["Affine hull"]
    A --> E["Exact projected image"]
    E --> C["Residue representation"]
    C --> P["Projected affine hull"]
    P --> N["Next advance"]
    N -. "Retained history / conditional recovery" .-> G
    R["Locked root relation"] --- A
    R --- P
```

| Structure | Mathematical role | Source |
| --- | --- | --- |
| Affine lattice | Closure, intersection and affine join | [AffineLattice](SignalY/AffineLattice.lean) |
| Exact subset lattice | Membership, union, intersection and image | [ExactSubset](SignalY/ExactSubset.lean) |
| Residue cylinder | Nested residues and compatible projection | [ResidueCylinder](SignalY/ResidueCylinder.lean) |
| Locked referent | Root identity and aligned stage membership | [AffineLockedLattice](SignalY/AffineLockedLattice.lean) |
| Sequencing | Repeated advances between the three structures | [ThreeLatticeSequence](SignalY/ThreeLatticeSequence.lean) |

For the defined ternary-word carriers, projection commutes with affine closure:

$$
\pi(\operatorname{Hull}(S))=\operatorname{Hull}(\pi(S)).
$$

[AffineProjection.lean](SignalY/AffineProjection.lean) — `hull_projection`.

The locked state retains a relation equal to its fixed root while the carrier advances. The integration declaration `locked_exact_affine` connects root identity with exact and projected affine membership. See the [architecture specification](ARCHITECTURE.md#5-locked-referent) for the formal definition.


---

## Core theorems

### Relational transport

For $f:A\to X$, $g:B\to Y$ and $R\subseteq A\times B$,

$$
L_{f,g}(R)(x,y)\iff \exists a,b,\ R(a,b)\land f(a)=x\land g(b)=y.
$$

For injective $f,g$,

$$
L_{f,g}(R)(f(a),g(b))\iff R(a,b).
$$

[Audit.lean](Audit.lean) — `SignalY.Audit.recovery`

### Heterogeneous composition

For relations $R\subseteq A\times B$, $S\subseteq B\times C$ and maps $f:A\to X$, $g:B\to Y$, $h:C\to Z$, injectivity of $g$ suffices for

$$
L_{f,h}(R;S)=L_{f,g}(R);L_{g,h}(S).
$$

Equality here means pointwise equivalence of relations. Neither endpoint map needs to be injective for this identity.

[Audit.lean](Audit.lean) — `SignalY.Audit.composition`

### Universal composition

Write $L_f=L_{f,f}$ and $(R;S)(a,c)\iff\exists b,\ R(a,b)\land S(b,c)$.

$$
f\text{ injective}\iff
\Bigl[\forall R,S,a,c,\ ((L_f(R);L_f(S))(f(a),f(c))\iff(R;S)(a,c))\Bigr].
$$

The quantified relations are binary relations on the domain of $f$; the inner equivalence is the property quantified on the right.

[Audit.lean](Audit.lean) — `SignalY.Audit.universal`

### Locked affine integration

For a locked state $s$, projected word $p$ and $s'=\operatorname{advance}(s)$,

$$
s'.\mathrm{relation}=\mathrm{root},
$$

$$
\operatorname{exactStage}(s,p)\iff s'.\mathrm{carrier}(p),
$$

$$
s'.\mathrm{carrier}(p)\iff\operatorname{Hull}(\operatorname{Image}(s.\mathrm{carrier}))(p).
$$

Dimension parameters are suppressed in this notation.

[AffineLockedLattice.lean](SignalY/AffineLockedLattice.lean) — `locked_exact_affine`

## Recovery and projection boundaries

For the defined ternary-word projection, direct images satisfy

$$
\pi(S\cap T)\subseteq\pi(S)\cap\pi(T).
$$

Equality can fail: distinct words can share a projected parent. The repository proves an explicit counterexample and rejects injectivity of this truncation.

[ProjectionBoundary.lean](SignalY/ProjectionBoundary.lean) — `projection_not_meet`; [Audit.lean](Audit.lean) — `SignalY.Audit.projection_rejection`.

Exact packing, in contrast, satisfies

$$
\operatorname{unpack}(\operatorname{pack}(z))=z.
$$

The universal composition criterion is instantiated for packed natural numbers, encoded elements and bundled atom states. These are mathematical models, not empirical physical validation.

[Audit.lean](Audit.lean) — `compressed_instance`, `element_instance`, `atomic_instance`

## Mathematical library

<details>
<summary>Browse mathematical library</summary>

| Area | Selected source |
| --- | --- |
| Relational continuity and tetracode | [RelationalContinuity](SignalY/RelationalContinuity.lean), [Proof001](SignalYExternal/Proof001.lean) |
| Affine projection and backward alignment | [AffineProjection](SignalY/AffineProjection.lean), [AffineBackwardAlignment](SignalY/AffineBackwardAlignment.lean) |
| Movement and composition | [MovementAdjunction](SignalY/MovementAdjunction.lean), [MovementComposition](SignalY/MovementComposition.lean) |
| Projection boundaries | [ProjectionBoundary](SignalY/ProjectionBoundary.lean) |
| Relation recovery and replay | [RelationRecovery](SignalY/RelationRecovery.lean), [RelationReplay](SignalY/RelationReplay.lean) |
| Exact carrier compression | [FastRecovery](SignalY/FastRecovery.lean), [CompressedTransport](SignalY/CompressedTransport.lean) |
| Bundled relationships | [TelescopingBundle](SignalY/TelescopingBundle.lean) |
| Atomic and periodic mathematical models | [AtomicRelations](SignalY/AtomicRelations.lean), [AtomicConfiguration](SignalY/AtomicConfiguration.lean) |
| Conservation, transitions and history | [AtomicConservation](SignalY/AtomicConservation.lean), [NuclearTransition](SignalY/NuclearTransition.lean), [AtomicHistory](SignalY/AtomicHistory.lean) |
| External mathematical constructions | [SignalYExternal](SignalYExternal/) |

Exact packing and projection are not interchangeable: packing admits exact recovery of the encoded natural number, whereas projection retains specified projected information.

$$
\operatorname{unpack}(\operatorname{pack}(z))=z.
$$

</details>


---

## Research publication

> **[The Relational Universe — Signal Y (PDF)](publications/SignalY.pdf)**

*Active research manuscript · Work in progress · Continuously updated*

The linked PDF is a preliminary working draft, subject to revision as mathematical development and formal verification progress. Current working draft: **Version 50**.

[Publication index](publications/README.md) · [Supporting formal sources](publications/)

## System layers

| Layer | Responsibility |
| --- | --- |
| **Signal Y** | Mathematical definitions and relationships |
| **Lean** | Formal proof checking |
| **Tracework** | Execution and integration |
| **Rust** | Native implementation; equivalence remains a separate verification obligation |
| **Ledger** | Observation, witness ancestry and recovery |

Development proceeds from a bounded problem through A/B/R identification, backward tracing to generators, affine-first operations, verification, and retention of the resulting relationship for subsequent work.

Unresolved relationships remain available for further investigation. Incorrect conclusions are retired without erasing their observational ancestry.

## Getting started

Install [Lean via Elan](https://lean-lang.org/install/) and Git. The repository pins Lean 4.36.0 in [lean-toolchain](lean-toolchain).

```sh
git clone https://github.com/birdiewildesings-web/1.git signal-y
cd signal-y
lake build
lake env lean Audit.lean
```

The default Lake build includes both libraries. The standalone audit is checked separately.


---

## Verification

| Evidence | Recorded status |
| --- | --- |
| Published-source Lean build | 213 jobs; exit code 0 at the linked checkpoint |
| Universal composition theorem | Axiom-free at the recorded audit |
| External library | 20 direct imports |
| Rust implementation equivalence | Separate verification obligation |

[Recorded build checkpoint — 040fa1f](https://github.com/birdiewildesings-web/1/commit/040fa1fa1846b5c068b59b635a6975985f27db29) · [Full verification notes](ARCHITECTURE.md#12-verification-and-source)

The recorded build applies to its source revision, not automatically to subsequent changes. The public repository contains the Lean mathematical layer; native Rust execution, the proof container and Ledger integration are separate development work. Exceptional Euclidean lattice integration is not asserted complete here.

## Repository map

<details>
<summary>Browse repository contents</summary>

| Path | Contents |
| --- | --- |
| [SignalY.lean](SignalY.lean) | Core library entry point |
| [SignalY/](SignalY/) | Core definitions and theorems |
| [SignalYExternal.lean](SignalYExternal.lean) | External library entry point |
| [SignalYExternal/](SignalYExternal/) | External mathematical modules |
| [Audit.lean](Audit.lean) | Relational transport and composition audit |
| [ARCHITECTURE.md](ARCHITECTURE.md) | Detailed definitions and architecture |
| [publications/](publications/) | Research manuscripts and supporting sources |
| [lakefile.toml](lakefile.toml) | Build configuration |
| [archive/](archive/) | Historical source |

</details>

## Licensing

Software, formal proof source and technical documentation are licensed under the [MIT License](LICENSE). The research manuscript is separately licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). See the [publication license notice](publications/README.md#license). Copyright © 2026 James.

## Research review

Mathematical corrections, reproducible proof checks and counterexamples are welcome through [GitHub issues](https://github.com/birdiewildesings-web/1/issues). Include the relevant declaration, source revision and reproduction steps where possible.

---

<div align="center">

**SIGNAL Y**

Observation · Relation · Movement · Continuity

*Part of the Tracework architecture.*

</div>
