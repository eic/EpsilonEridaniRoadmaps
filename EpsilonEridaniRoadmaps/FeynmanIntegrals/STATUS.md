<!--epsiloneridani-status:v1 {"roadmap":"FeynmanIntegrals","to_sha":"2bad04788c7283b947096fbeb96e7e789d33861d","ts":"2026-12-27T04:35:52+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Feynman-graph structure and handshake identity (0.1), 1PI and blocks (0.5), automorphisms and symmetry factor (0.8), loose ends of 0.3 and 0.4","state":"partial"},{"id":"Layer 1","remaining":"quadratic-form identity and vanishing criterion for F, Minkowski F (1.3); deletion-contraction and factorisation for F, nested chains (1.4, 1.5)","state":"partial"},{"id":"Layer 2","remaining":"final Schwinger representation, Feynman parameters and Cheng-Wu, tensor numerators, scaling and mass derivatives, gluing product formula","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"cb4887eb4122c87cc0c2ce7b0aa73e97ea5be72936464e279e827272e45e1330","roadmap":"FeynmanIntegrals","to_sha":"2bad04788c7283b947096fbeb96e7e789d33861d"}-->
# Status: FeynmanIntegrals

This file documents the status of the FeynmanIntegrals roadmap up until `2bad047` (2026-12-27T04:35:52+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** The Euclidean Feynman integral of a graph is defined and shown to be independent of the choices made in writing it down, and the theory of the first Symanzik polynomial U is nearly complete. The second Symanzik polynomial F and the Schwinger representation are partial. Power counting, dimensional regularisation, Minkowski signature, Feynman rules and cuts have not begun.

### Named results

- **The matrix-tree theorem for weighted multigraphs** — deleting one vertex per component from the weighted Laplacian leaves a matrix whose determinant is the sum over spanning forests of the products of their edge weights ([`det_reducedWeightedLapMatrix_eq_finsum_isSpanningForest`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Graph/MatrixTree.html#Graph.Orientation.det_reducedWeightedLapMatrix_eq_finsum_isSpanningForest)).
- **The dual matrix-tree theorem** — the determinant of the loop matrix of any fundamental cycle basis is U evaluated at the edge weights, which is how U enters the loop integral ([`det_loopMatrix_eq_eval_symanzikU`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/FeynmanIntegrals/FirstSymanzik/Determinant.html#EpsilonEridani.QFT.PerturbationTheory.FeynmanIntegrals.det_loopMatrix_eq_eval_symanzikU)).
- **Subgraph factorisation of U** — when the parameters of a subgraph γ are scaled to zero, the leading term of U is U of γ times U of G/γ, the combinatorial input to power counting ([`aeval_pow_indicator_edgeSet_mul_symanzikU`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/FeynmanIntegrals/FirstSymanzik/SubgraphFactorization.html#EpsilonEridani.QFT.PerturbationTheory.FeynmanIntegrals.aeval_pow_indicator_edgeSet_mul_symanzikU)).
- **Matroid duality for U** — if the cycle matroids of G and H are dual, as for planar duals, then U of H at x is the product of the variables times U of G at the inverse variables ([`eval_symanzikU_of_cycleMatroid_eq_dual`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/FeynmanIntegrals/FirstSymanzik/Duality.html#EpsilonEridani.QFT.PerturbationTheory.FeynmanIntegrals.eval_symanzikU_of_cycleMatroid_eq_dual)).
- **The Gaussian integral over momentum routings** — the Gaussian with Schwinger parameters as weights integrates to U^(−d/2) times an explicit exponential, the central computation behind the Schwinger representation ([`lintegral_exp_neg_routingMeasure_eq_eval_symanzikU_rpow_mul_exp`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/FeynmanIntegrals/LoopGaussian.html#EpsilonEridani.QFT.PerturbationTheory.FeynmanIntegrals.lintegral_exp_neg_routingMeasure_eq_eval_symanzikU_rpow_mul_exp)).

### Notable definitions and infrastructure

- **The scalar Euclidean Feynman integral**, with values in [0, ∞] and a companion Bochner form. It makes sense for divergent graphs too, so convergence can be stated as finiteness ([`euclideanLIntegral`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/FeynmanIntegrals/EuclideanIntegral.html#EpsilonEridani.QFT.PerturbationTheory.FeynmanIntegrals.euclideanLIntegral)).
- **Momentum routings**, the assignments of edge momenta conserving momentum at every vertex. Any spanning forest supplies loop-momentum coordinates, and changing forest preserves Lebesgue measure, which is why the integral is well defined ([`momentumRoutings`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/FeynmanIntegrals/MomentumRouting/Basic.html#EpsilonEridani.QFT.PerturbationTheory.FeynmanIntegrals.momentumRoutings)).
- **The second Symanzik polynomial**, the sum over spanning two-forests plus the mass term. It is homogeneous of degree one more than the loop number, and is the numerator of the exponent in the Schwinger representation ([`symanzikF`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/FeynmanIntegrals/SecondSymanzik/Basic.html#EpsilonEridani.QFT.PerturbationTheory.FeynmanIntegrals.symanzikF)).

### Roadmap coverage

- **Layer 0** is partial. The incidence matrix, cycle space and momentum routing (0.6, 0.7) are done. Contraction, spanning forests and the cycle matroid (0.3, 0.4) are largely done, now including additivity of the loop number under contraction; transitivity of contraction, its commuting with deletion, and bonds as dual circuits are not established here. The Feynman-graph structure with its handshake identity (0.1), one-particle irreducibility and blocks (0.5), and automorphisms (0.8) have not landed. Routings take the leg attachment as separate data.
- **Layer 1** is partial. Items 1.1 and 1.6 are done. The matrix-tree item 1.2 is done as far as the evidence shows, except that no standalone Cauchy–Binet formula appears. F has its definition, homogeneity, Gram-matrix dependence and positivity (1.3), but not its quadratic-form identity, vanishing criterion or Minkowski version. Deletion–contraction and subgraph factorisation (1.4, 1.5) are proved for U only.
- **Layer 2** is partial. The integral of 2.1 is in place apart from the product formula for disconnected and one-vertex-glued graphs. For 2.2 the propagator identity, the Gaussian integral and the Tonelli exchange are proved, but not the final representation. The Feynman-parameter form (2.3) and tensor numerators (2.4) are untouched, and of 2.5 only the tadpole evaluation exists.
- **Layers 3–7** are untouched.

## The frontier

- **The quadratic-form identity for F/U (1.3)** — show that completing the square in the loop momenta leaves exactly F₀/U. The loop matrix, its positive definiteness and its determinant are ready.
- **The Schwinger representation (2.2)** — combine the Tonelli step with the Gaussian integral to obtain U^(−d/2) exp(−F/U) under the parameter integral. The identity above is the one missing ingredient.
- **Deletion–contraction and factorisation for F (1.4, 1.5)** — extend the results for U to F₀ and F, and iterate the factorisation along nested subgraphs, as Hepp sectors will need.
- **The Feynman-parameter representation and Cheng–Wu theorem (2.3)** — carry out the radial integration using the homogeneity of U and F. This waits on the Schwinger representation.
- **One-particle irreducibility and the degree of divergence (0.5, 3.1)** — define both and prove that the degree is additive over a subgraph and its quotient. Additivity of the loop number is available, and Weinberg's theorem cannot be stated in the roadmap's form without these.
