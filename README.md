<div align="center">

# S I G N A L　Y

**Relational continuity under changes of representation**

`A / B / R` · `LEAN 4` · `FORMAL MATHEMATICS`

[Core theorem](#01--the-core-theorem) · [Architecture](#02--mathematical-architecture) · [Verification](#03--verification) · [Research monitor](https://birdiewildesings-web.github.io/1/)

</div>

---

> When a structure changes representation, what must remain recoverable for its relationships to remain continuous?

Signal Y investigates this question through relational composition, lattice structures, carrier compression and formal verification. Its central result characterizes exactly when a representation preserves and reflects every binary relational composition at represented endpoints.

## Purpose

Signal Y is a research programme in relational mathematics and executable continuity. Its starting point is A/B/R: two distinguishable configurations and the relationship connecting them. The objective is to make changes of representation inspectable, reversible where justified, and formally testable rather than treating a representation as the thing it represents.

The programme separates four responsibilities:

| Layer | Responsibility |
| :--- | :--- |
| Signal Y | Mathematical definitions, relationships, invariants and boundaries |
| Lean | Machine-checked statements and proofs |
| Tracework | Experimental implementation, witness handling and execution |
| Ledger | Recoverable observational ancestry, proof references and revision history |

The working method is to bound a problem, identify its relation, trace backward to sufficient source conditions, construct a candidate, and test the relation forward. Failed attempts are retained as historical material, not promoted to established evidence. Compression should preserve recoverable ancestry rather than erase it.

## 01 / The core theorem

Let $f : A \\to X$ be a map between arbitrary types. For a binary relation $R$ on $A$, define its represented relation:

$$
L_f(R)(x,y) := \\exists a,b,\\ R(a,b) \\land f(a)=x \\land f(b)=y.
$$

Then $f$ is injective if and only if, for every pair of relations $R,S$ and every $a,c\\in A$,

$$
\\begin{aligned}
&\\exists x,\\ L_f(R)(f(a),x)\\land L_f(S)(x,f(c))\\\\
&\\qquad\\Longleftrightarrow \\exists b,\\ R(a,b)\\land S(b,c).
\\end{aligned}
$$

Composition is written in traversal order.

| Direction | Proof mechanism |
| :--- | :--- |
| Preservation and reflection | Injectivity identifies the intermediate witnesses. |
| Necessity | Singleton relations expose a false composite whenever distinct witnesses collide. |

**Formal declaration:** [`SignalY.Audit.universal`](Audit.lean). The central theorem is constructive and axiom-free. Companion recovery and composition lemmas address heterogeneous transport.

## 02 / Mathematical architecture

```mermaid
flowchart LR
    A["A · Source"] <-->|"R · Recoverable relation"| B["B · Representation"]
    A --- E["Exact subsets"]
    A --- F["Affine hulls"]
    B --- C["Residue cylinders"]
    E --- M["Movement & transport"]
    F --- M
    C --- M
    M --- V["Lean verification"]
```

The diagram is a conceptual map, not an assertion that the three lattices are equivalent.

| Structure | Role | Source |
| :--- | :--- | :--- |
| Exact subsets | Explicit carrier membership | [ExactSubset](SignalY/ExactSubset.lean) |
| Affine lattice | Closure, growth and projection | [AffineLattice](SignalY/AffineLattice.lean) |
| Residue cylinders | Nested carrier representations | [ResidueCylinder](SignalY/ResidueCylinder.lean) |
| Movement | Relational bridges and composition | [MovementComposition](SignalY/MovementComposition.lean) |
| Compression | Recovery and transport across carriers | [CompressedTransport](SignalY/CompressedTransport.lean) |
| Atomic models | Formal element and configuration representations | [AtomicConfiguration](SignalY/AtomicConfiguration.lean) |

The three lattice structures remain distinct. Noninjective projection supplies a negative boundary: lossy representations are not admitted as universally lossless.

### Affine-first movement and the locked referent

The newer local research connects the three lattices in a specific order: affine closure, exact projected image, residue encoding, and return to the projected affine hull. These stages are not interchangeable arbitrary lattices.

For the defined finite-word carriers, the local theorem cycle establishes the equivalence of membership in the exact projected hull, encoded residue stage and hull of the projected generators. Backward alignment connects a closed target condition to a residual condition on the original generators.

The local LockedState carries a relation, proof of its equality to a fixed root relation, and a carrier predicate. Advancing changes the carrier while preserving that relation. The repeated-advance theorem preserves the root across two successive projections and establishes target containment under its stated closure and generator hypotheses. This is a precise invariant, not a claim that all information survives arbitrary projection.

| Local declaration | Meaning |
| :--- | :--- |
| cycle, cycle_repeat | Agreement of the defined stages and repeated projection |
| locked_transition, locked_history | Recovery of relation identity under injective representations and transport-equivalence hypotheses |
| anchored_projection | Forward target containment iff backward residual condition, for a closed target |
| affine_locked_advance, affine_locked_repeat | Root identity and target alignment under specified advances |
| stage_join | Correspondence with the defined affine join |
| locked_exact_affine | Root identity alongside exact/residue/affine membership agreement |

Source: [ThreeLatticeSequence](SignalY/ThreeLatticeSequence.lean), [AffineLockedLattice](SignalY/AffineLockedLattice.lean), [AffineBackwardAlignment](SignalY/AffineBackwardAlignment.lean).

## 03 / Verification

| Recorded checkpoint | Result |
| :--- | :--- |
| Lean toolchain | 4.36.0 |
| Local clean build | 213 jobs completed; exit code 0 |
| Published audit | 24 theorem declarations |
| Central theorem | Axiom-free |
| Independent infinite-domain and collision tests | Axiom-free |

The 213-job build was independently executed on Windows from published source commit [`040fa1f`](https://github.com/birdiewildesings-web/1/commit/040fa1fa1846b5c068b59b635a6975985f27db29). Source comparison against the local synchronization commit found no differences apart from line endings. Other entries are previously recorded checkpoints, not live CI results. Some application proofs depend on standard Lean axioms.

```sh
lake build
lake env lean Audit.lean
```

## 04 / External theorem programme

Reference corpus: [Lean 100 Theorems](https://leanprover-community.github.io/100.html).

**Full comparative coverage: 0 / 100** at the recorded checkpoint.

An independently formalized Cantor baseline and its injective relational transport passed locally. The exact upstream implementation has not yet been executed.

Each comparative entry requires upstream declaration and revision, baseline verification, meaningful relational representation, carrier hypotheses, transport verification and relevant negative controls. Baseline recreation is not an upstream proof check; neither alone constitutes a comparative pass.

The [external proof library](SignalYExternal/) contains 20 imported modules; this is not a count of full comparative passes.

## 05 / Source map

| Path | Contents |
| :--- | :--- |
| [Audit.lean](Audit.lean) | Central theorem and applications |
| [SignalY.lean](SignalY.lean) | Library entry point |
| [SignalY/](SignalY/) | Active mathematical modules |
| [archive/](archive/) | Historical consolidated source |
| [index.html](index.html) · [lanes.json](lanes.json) | Research monitor |

## 06 / What Signal Y does

- **Representation:** investigates when a relation can be encoded in another carrier and recovered without false composites.
- **Movement:** uses relational images, residuals and composition to connect forward execution with backward constraints.
- **Alignment:** uses affine closure and projection to establish sufficient conditions at the generator level.
- **Compression:** distinguishes recoverable relational information from information discarded by a representation.
- **Domain modelling:** explores exact subsets, residue encodings, tetracode-related structures, periodic sequences and atomic configurations as mathematical carriers.
- **Verification:** expresses claims as Lean declarations, with hypotheses, negative boundaries and explicit dependencies.

## 07 / What Signal Y can become

These are research and engineering objectives, not completed capabilities.

| Direction | Intended outcome | Required evidence |
| :--- | :--- | :--- |
| Native Rust kernel | Execute Signal Y carrier operations and locked transitions directly | Correspondence tests against Lean definitions, then formal refinement where feasible |
| Proof container | Ingest external Lean sources with pinned revisions, dependencies and verification receipts | Reproducible checking and explicit theorem-specific transport |
| Relational research workbench | Inspect nested representations, move backward and forward, compare witnesses and recover prior states | Deterministic replay and provenance checks |
| Continuity-preserving computation | Preserve specified invariants across representation changes, compression and state transitions | Stated invariants, counterexamples and verified preservation conditions |
| Cross-domain mathematical research | Test whether the same relational machinery applies to additional algebraic, computational or physical models | Domain-specific mappings and proofs; empirical tests for physical claims |
| Shared research infrastructure | Exchange proof bundles and recoverable observations without losing their ancestry | Stable schemas, independent verification and reproducible handoffs |

The larger ambition is a common relational layer for mathematics and computation, where different representations can be connected without confusing equality, equivalence, approximation and loss. A universal physical theory is an open research ambition, not a theorem established by this repository.

### Research workflow

```mermaid
flowchart TD
    A["Bound the problem"] --> B["Identify A / B / R and carrier hypotheses"]
    B --> C["Trace backward to generators"]
    C --> D["Construct and execute candidate"]
    D --> E["Check proof and negative boundaries"]
    E --> F["Record witness and ancestry"]
    F --> G["Reuse verified relationships"]
    E -->|"Unresolved"| C
```

Native Rust and the Ledger are related local development efforts; they are not currently established as published components of this Lean repository.

## Research boundary

The established result concerns binary relational composition. Preservation of arbitrary algebraic, topological or physical structure is not implied. Atomic and other domain models are mathematical representations, not empirical physical validation. No novelty or priority claim is made.

---

<div align="center">

**SIGNAL Y** · Observation, relation, continuity.

</div>
