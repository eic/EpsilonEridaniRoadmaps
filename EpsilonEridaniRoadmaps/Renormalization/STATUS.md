<!--epsiloneridani-status:v1 {"roadmap":"Renormalization","to_sha":"a054939b949dc2bb0d35d088a98eb4facdd86d75","ts":"2026-12-17T23:32:32Z"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Graph-level superficial degree, renormalisation parts, forests, coproduct, grading and graph Hopf algebra","state":"partial"},{"id":"Layer 1","remaining":"R-operation, forest formula, BPHZ finiteness and locality, and Birkhoff decomposition","state":"partial"},{"id":"Layer 2","remaining":"Minimal-subtraction constants from integrals, schemes, residue and pole equations, and renormalisation-group equations","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"fef04b9d33feeaa780cbe4cd18ae8ebdc22e33d0e8e09f294490c4f3d2edeb69","roadmap":"Renormalization","to_sha":"a054939b949dc2bb0d35d088a98eb4facdd86d75"}-->
# Status: Renormalization

This file documents the status of the Renormalization roadmap up until `a054939` (2026-12-17T23:32:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** The general algebra of connected graded antipodes and Laurent pole subtraction is in place, alongside part of the power-counting foundation. The graph Hopf algebra, BPHZ theorem and minimal-subtraction theory remain partial or unproved; composite operators, gauge identities, Wilson lines and the operator product expansion have not begun in the supplied evidence.

### Named results

- **[Connected graded bialgebras are Hopf algebras](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/HopfAlgebra/ConnectedGraded.html#EpsilonEridani.HopfAlgebra.ofConnectedGrading)** — a compatible ℕ-grading with scalar degree-zero piece gives the identity a two-sided convolution inverse.
- **[Takeuchi’s formula](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/HopfAlgebra/ConnectedGraded.html#EpsilonEridani.HopfAlgebra.antipode_apply_eq_sum_of_mem_piece)** — on degree n the antipode is the finite sum of convolution powers of η ∘ ε − id through n.
- **[Finiteness criterion for renormalisation structures](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Renormalization/PowerCounting.html#EpsilonEridani.QFT.PerturbationTheory.Renormalization.TheoryDatum.finite_renormalizationStructures_iff)** — for a nonempty finite field set, the power-counting structures are finite exactly when couplings have nonnegative dimensions and fields have positive dimensions.
- **[Rota–Baxter property of Laurent pole part](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/HopfAlgebra/RotaBaxter/PolePart.html#LaurentSeries.isRotaBaxter_polePart)** — projection onto strictly negative Laurent powers obeys the weight −1 subtraction identity.
- **[Compatibility of meromorphic and formal pole parts](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Analysis/Meromorphic/LaurentSeries.html#TauCeti.meromorphicGerms.polePart_laurentSeries)** — Laurent expansion sends a meromorphic germ’s principal part to its series pole part.

### Notable definitions and infrastructure

- **[Theory data](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Renormalization/PowerCounting.html#EpsilonEridani.QFT.PerturbationTheory.Renormalization.TheoryDatum)** record fields, dimensions and interactions so power counting can be applied to scalar quartic theory, QED and covariant-gauge QCD; this is not yet a theorem about labelled Feynman graphs.
- **[Rota–Baxter operators](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/HopfAlgebra/RotaBaxter/Basic.html#EpsilonEridani.IsRotaBaxter)** express the algebraic subtraction law needed for the planned Birkhoff decomposition.
- **[Laurent records from meromorphic functions](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/DimensionalRegularization/Meromorphic.html#EpsilonEridani.QFT.PerturbationTheory.DimensionalRegularization.LaurentExpansionAtZero.ofMeromorphicAt)** connect analytic regulator dependence to the existing record. The recorded pole coefficient is its real part in general; equality with the function requires a real pole coefficient, and the regularity equivalence also assumes at most a simple pole.

### Roadmap coverage

Layers 0–2 are partial: Layer 0 has theory-data power counting and the general antipode, but no graph-level forests or Hopf algebra; Layer 1 has the Laurent subtraction operator, but no R-operation, forest formula, BPHZ finiteness, locality or Birkhoff decomposition; Layer 2 has Laurent and meromorphic compatibility, including regulator rescaling, but no renormalisation constants from integrals, schemes or renormalisation-group theorems. Layers 3–6 are untouched.

## The frontier

- **Graph power counting and forests.** Relate the label degree to the superficial degree of actual Feynman graphs, then construct renormalisation parts, contractions and forest combinatorics from the theory data.
- **Graph Hopf algebra.** Prove the subgraph coproduct coassociative and connected graded so the existing general antipode theorem applies.
- **Forest formula and BPHZ.** Define the recursive R-operation on graph values, identify it with the forest sum, and prove finiteness and locality under the roadmap’s massive Euclidean and dimensional hypotheses.
- **Birkhoff decomposition.** Use the established weight −1 pole projection to prove existence and uniqueness of the character factors and identify them with counterterms and renormalised values.
- **Minimal subtraction and scale dependence.** Build counterterm series from renormalised integrals before proving the residue formula, pole equations and one-loop QCD coefficient from those integrals.
