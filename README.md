<div align="center">

# S I G N A L　Y

**Relational continuity under changes of representation**

`A / B / R` · `LEAN 4` · `FORMAL MATHEMATICS`

[Core theorem](#01--the-core-theorem) · [Architecture](#02--mathematical-architecture) · [Verification](#03--verification) · [Research monitor](https://birdiewildesings-web.github.io/1/)

</div>

---

> When a structure changes representation, what must remain recoverable for its relationships to remain continuous?

Signal Y investigates this question through relational composition, lattice structures, carrier compression and formal verification. Its central result characterizes exactly when a representation preserves and reflects every binary relational composition at represented endpoints.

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

## 03 / Verification

| Recorded checkpoint | Result |
| :--- | :--- |
| Lean toolchain | 4.36.0 |
| Local clean build | 146 jobs completed |
| Published audit | 24 theorem declarations |
| Central theorem | Axiom-free |
| Independent infinite-domain and collision tests | Axiom-free |

These are previously recorded checkpoints, not live CI results. Some application proofs depend on standard Lean axioms.

```sh
lake build
lake env lean Audit.lean
```

## 04 / External theorem programme

Reference corpus: [Lean 100 Theorems](https://leanprover-community.github.io/100.html).

**Full comparative coverage: 0 / 100** at the recorded checkpoint.

An independently formalized Cantor baseline and its injective relational transport passed locally. The exact upstream implementation has not yet been executed.

Each comparative entry requires upstream declaration and revision, baseline verification, meaningful relational representation, carrier hypotheses, transport verification and relevant negative controls. Baseline recreation is not an upstream proof check; neither alone constitutes a comparative pass.

## 05 / Source map

| Path | Contents |
| :--- | :--- |
| [Audit.lean](Audit.lean) | Central theorem and applications |
| [SignalY.lean](SignalY.lean) | Library entry point |
| [SignalY/](SignalY/) | Active mathematical modules |
| [archive/](archive/) | Historical consolidated source |
| [index.html](index.html) · [lanes.json](lanes.json) | Research monitor |

## Research boundary

The established result concerns binary relational composition. Preservation of arbitrary algebraic, topological or physical structure is not implied. Atomic and other domain models are mathematical representations, not empirical physical validation. No novelty or priority claim is made.

---

<div align="center">

**SIGNAL Y** · Observation, relation, continuity.

</div>
