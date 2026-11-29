<div align="center">

# SIGNAL Y

**Relational mathematics · Representation · Movement · Continuity**

[Papers](publications/) · [Architecture](ARCHITECTURE.md) · [Core library](SignalY/) · [External library](SignalYExternal/)

Part of the Tracework architecture · public research surface for [@hunt4referent](https://x.com/hunt4referent)

![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-blue)

</div>

---

Signal Y is a Lean formalization of recoverable relationships.

It treats the relation itself as the primary object. Structures move. The relationship is what is kept.

## Why this exists

Observation comes before explanation. Signal Y tracks relationships across changes of carrier and representation, with recovery conditions made explicit in Lean.

## Core idea (A / B / R)

| Component | Meaning |
| :---: | :--- |
| **A** | Source structure |
| **B** | Related structure |
| **R** | Relation between A and B |

A and B remain distinct. R is tracked, transported, recovered, and continued across changes of representation and carrier.

## What is formalized

Signal Y formalizes:

- Relational transport along maps
- Recovery of the original relation under injective encodings
- Composition that preserves and reflects relationships
- Locked identity of a root relation across carrier advances
- Affine closure, exact projection, and residue sequencing
- Exact packing and unpacking of carriers (ternary words)

Movement changes the carrier or representation. Continuity is the set of relationships that survive that movement. Every verified relation strengthens the structure for the next advance.

## Layers

| Layer | Function |
| :--- | :--- |
| **Signal Y** | Mathematical structure |
| **Lean** | Formal verification |
| **Tracework** | Execution and integration |
| **Ledger** | Observation, ancestry, and recovery |

## Architecture and movement

```mermaid
flowchart LR
 A[Affine] --> B[Exact subset] --> C[Residue cylinder] --> A
 R[Locked root relation] --- A
 R --- B
 R --- C
```

See [ARCHITECTURE.md](ARCHITECTURE.md) for the precise definitions and sequencing.

## Development sequence

1. Bound the problem.
2. Identify A, B, and R.
3. Trace the relationship back to its generators.
4. Apply the relevant carrier operations.
5. Verify the resulting relationship.
6. Record the observation, witness, and ancestry.
7. Reuse the verified relationship.

Unresolved relationships remain available. Incorrect conclusions are retired without erasing their observational ancestry.

## Source

| Path | Contents |
| :--- | :--- |
| [publications/](publications/) | Research papers and manuscripts |
| [ARCHITECTURE.md](ARCHITECTURE.md) | Mathematical architecture, definitions, sequencing and verification |
| [SignalY/](SignalY/) | Core mathematical definitions and theorems |
| [SignalYExternal/](SignalYExternal/) | External mathematical modules |
| [Audit.lean](Audit.lean) | Relational transport and composition audit |

## Quick start

Lean 4.36.0

```sh
lake build
lake env lean Audit.lean
```

## Status

The core library formalizes the operations above. External modules extend the research surface. Rust implementation verification is distinct from Lean mathematical verification.

Recorded published-source build: [213 jobs · exit code 0](https://github.com/birdiewildesings-web/1/commit/040fa1fa1846b5c068b59b635a6975985f27db29).

---

<div align="center">

**Signal Y — Observation · Relation · Movement · Continuity**

</div>
