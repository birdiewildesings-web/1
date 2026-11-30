<div align="center">

# S I G N A L &nbsp; Y

### Relational mathematics · Representation · Movement · Continuity

**A formal research framework for recoverable relationships.**

![Lean](https://img.shields.io/badge/Lean-4.36.0-315C83?style=flat-square)
![License: MIT](https://img.shields.io/badge/Code-MIT-blue?style=flat-square)
![Paper: CC BY 4.0](https://img.shields.io/badge/Paper-CC%20BY%204.0-blue?style=flat-square)
![Research](https://img.shields.io/badge/Research-Active-B59A55?style=flat-square)
![Method](https://img.shields.io/badge/Method-Affine%20first-444444?style=flat-square)

[Research papers](publications/README.md) · [Mathematical architecture](ARCHITECTURE.md) · [Formal library](SignalY/) · [Verification](#verification)

**James** · Signal Y Research · [@hunt4referent](https://x.com/hunt4referent)

</div>

---

## Overview

Signal Y is a Lean formalization of recoverable relationships across changes in mathematical representation and carrier. It investigates what can be preserved, recovered and continued when a structure moves.

The research begins with observation, distinguishes the related structures, and makes the conditions for continuity explicit. The affine structure anchors the locked referent; additional mathematical structures are connected through defined operations and proved relationships.

> Structures move. The relationship is what is kept.

## 01 — Foundations

The foundational unit is **A / B / R**.

| Symbol | Meaning |
| :---: | :--- |
| $A$ | Source structure |
| $B$ | Related structure |
| $R$ | Relation between the two structures |

A and B remain distinguishable.

In the additive specialization, the affine locked relationship is

$
B-A=r,\qquad L_r=\{(A,B):B-A=r\}.
$

Common translation preserves the displacement $r$. On an additive abelian group, general affine movement is $[a,b,c]=a-b+c$, with no distinguished origin required. These are mathematical foundations; the general heap development is discussed in the newer working manuscript and is not asserted to be newly certified by this repository.

 A relation can be transported along maps, recovered under appropriate hypotheses, and composed with other relations.

For maps $f:A\to X$ and $g:B\to Y$, relational transport is defined by

$$
L_{f,g}(R)(x,y)=\exists a,b,\ R(a,b)\land f(a)=x\land g(b)=y.
$$

A central result in [Audit.lean](Audit.lean), `SignalY.Audit.universal`, establishes that injectivity of a common representation map is equivalent to preservation and reflection of relational composition for arbitrary binary relations at represented endpoints.

## 02 — Affine-first architecture

The three lattices have distinct operations and are connected through explicit membership and projection relationships.

```mermaid
flowchart TD
    G["Generators"] --> A["Affine hull"]
    A --> E["Exact projected image"]
    E --> C["Residue representation"]
    C --> P["Projected affine hull"]
    P --> N["Next advance"]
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

The locked state retains a relation equal to its fixed root while the carrier advances. The integration declaration `locked_exact_affine` connects root identity with exact and projected affine membership. See the [architecture specification](ARCHITECTURE.md#5-locked-referent) for the formal definition.

## Core mathematical results

- `SignalY.Audit.universal`: injectivity is equivalent to preservation and reflection of arbitrary relational composition under a common representation map.
- `SignalY.AffineLockedLattice.locked_exact_affine`: fixed root identity, exact-stage membership and projected affine membership agree under the stated carrier hypotheses.

## 03 — Mathematical library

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

## 04 — Research publication

**[The Relational Universe — Signal Y (PDF)](publications/SignalY.pdf)**

*Active research manuscript · Work in progress · Continuously updated*

Current repository working draft: **9.41**. Working Draft 19 (145 pages) is prepared separately; its PDF has not yet been uploaded. The manuscript is updated as mathematical proofs, lattice integrations and formal verification progress. It remains preliminary and subject to revision.

[Publication index](publications/README.md) · [Supporting formal sources](publications/)

## 05 — System layers

| Layer | Responsibility |
| --- | --- |
| **Signal Y** | Mathematical definitions and relationships |
| **Lean** | Formal proof checking |
| **Tracework** | Execution and integration |
| **Ledger** | Observation, witness ancestry and recovery |

Development proceeds from a bounded problem through A/B/R identification, backward tracing to generators, affine-first operations, verification, and retention of the resulting relationship for subsequent work.

Unresolved relationships remain available for further investigation. Incorrect conclusions are retired without erasing their observational ancestry.

## 06 — Getting started

Install [Lean via Elan](https://lean-lang.org/install/) and Git. The repository pins Lean 4.36.0 in [lean-toolchain](lean-toolchain).

```sh
git clone https://github.com/birdiewildesings-web/1.git signal-y
cd signal-y
lake build
lake env lean Audit.lean
```

The default Lake build includes both libraries. The standalone audit is checked separately.

## Verification

| Evidence | Recorded status |
| --- | --- |
| Published-source Lean build | 213 jobs; exit code 0 at the linked checkpoint |
| Universal composition theorem | Axiom-free at the recorded audit |
| External library | 20 imported modules |
| Lean 100 Theorems comparison | 0/100 recorded comparative coverage |
| Rust implementation equivalence | Separate verification obligation |

[Recorded build checkpoint — 040fa1f](https://github.com/birdiewildesings-web/1/commit/040fa1fa1846b5c068b59b635a6975985f27db29) · [Full verification notes](ARCHITECTURE.md#12-verification-and-source)

The recorded build applies to its source revision, not automatically to subsequent changes. The public repository contains the Lean mathematical layer; native Rust execution, the proof container and Ledger integration are separate development work. Exceptional Euclidean lattice integration is not asserted complete here.

## Repository map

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
