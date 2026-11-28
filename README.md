# Signal Y — 1

## Generalized relational continuity

### Abstract
This repository investigates preservation and reflection of relational composition under changes of representation. The central result characterizes injective maps by their preservation of every binary relational composition at represented endpoints. A constructive Lean proof establishes both directions. Applications concern compressed carriers, finite element representations and modeled atomic states. Noninjective projection supplies a negative boundary.

### Formal statement
Let A and X be arbitrary types and f : A → X. For R : A → A → Prop define

```
L_f(R)(x,y) := ∃ a b, R(a,b) ∧ f(a)=x ∧ f(b)=y
```

Then f is injective if and only if, for all R, S and a,c : A,

```
(∃ x, L_f(R)(f(a),x) ∧ L_f(S)(x,f(c)))
  ↔ (∃ b, R(a,b) ∧ S(b,c)).
```

Composition is written in traversal order. The formal declaration is [SignalY.Audit.universal](Audit.lean).

### Proof structure
The forward implication identifies the two intermediate witnesses using injectivity. The converse uses singleton relations to turn any collision into a false composite. The generalized theorem is axiom-free. Heterogeneous transport is provided by the companion recovery and composition lemmas.

### A/B/R architecture
A denotes the source configuration; B denotes the represented configuration; R denotes the recoverable relationship. Existing domain instances are nested beneath the generalized result. Exact subsets, affine hulls and residue cylinders remain distinct structures. Lossy maps are not admitted as universally lossless.

### Verification and reproducibility
Lean 4.36.0 is pinned by the toolchain file.

```sh
lake build
lake env lean Audit.lean
```

The local clean build completed 146 jobs; the published audit was subsequently checked with compiled dependencies. The audit contains 24 theorem declarations. Some applications depend on standard Lean axioms; the central theorem and independent infinite-domain and collision tests do not.

### External benchmark programme
The [Lean 100 Theorems catalogue](https://leanprover-community.github.io/100.html) is the reference corpus. For each entry record the upstream declaration and revision, baseline verification, a meaningful relational representation, carrier hypotheses, transport verification, and negative controls where appropriate. A baseline recreation, an upstream proof check, and a transport test are distinct outcomes. No entry is counted as a full comparative pass without its upstream proof and its specific transport test.

An initial local Cantor benchmark passed for an independently formalized baseline and injective relational transport. The exact upstream implementation has not yet been executed. Full comparative coverage: 0/100.

### Scope
This is a formal result about binary relational composition, not a claim to preserve arbitrary algebraic, topological or physical structure. No novelty or priority claim is made here. Domain models are mathematical representations, not empirical physical validation.

### Layout
- [Audit.lean](Audit.lean): central theorem and application proofs.
- [SignalY/](SignalY/): active mathematical modules.
- [archive/](archive/): historical consolidated source.
- `index.html`, `lanes.json`: existing monitor.
