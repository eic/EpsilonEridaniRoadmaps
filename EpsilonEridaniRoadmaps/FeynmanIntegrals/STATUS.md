<!--epsiloneridani-status:v1 {"roadmap":"FeynmanIntegrals","to_sha":"1e35aa2e469d36ee928958a8e7d07ff89f15889b","ts":"2026-12-23T18:17:51+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"external legs (0.1), 1PI and blocks (0.5), incidence matrix and cycle space (0.6), momentum routing (0.7), automorphisms and symmetry factor (0.8)","state":"partial"},{"id":"Layer 1","remaining":"matrix-tree theorem, second Symanzik polynomial, deletion-contraction, subgraph factorisation and matroid duality (1.2-1.6)","state":"partial"},{"id":"Layer 2","remaining":"the graph integral, Schwinger and Feynman-parameter representations, tensor numerators; only the radial tadpole formula exists","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"cb4887eb4122c87cc0c2ce7b0aa73e97ea5be72936464e279e827272e45e1330","roadmap":"FeynmanIntegrals","to_sha":"1e35aa2e469d36ee928958a8e7d07ff89f15889b"}-->
# Status: FeynmanIntegrals

This file documents the status of the FeynmanIntegrals roadmap up until `1e35aa2` (2026-12-23T18:17:51+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** The combinatorial foundations have begun. Edge contraction, spanning forests, spanning k-forests and the cycle matroid are in place, and the first Symanzik polynomial is essentially complete as roadmap item 1.1 specifies. The rest of Layer 1 has not started. Analytically there is only the closed form of the Euclidean tadpole as a single radial integral. No Feynman integral of a graph has been defined yet, so power counting, dimensional regularisation, Minkowski signature, Feynman rules and cuts are all untouched.

### Named results

- **Homogeneity of the first Symanzik polynomial** — U is homogeneous of degree the loop number, the property the radial integration of the Feynman-parameter representation will rest on ([`symanzikU_isHomogeneous`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/FeynmanIntegrals/FirstSymanzik/Basic.html#EpsilonEridani.QFT.PerturbationTheory.FeynmanIntegrals.symanzikU_isHomogeneous)).
- **Positivity of the first Symanzik polynomial** — U is strictly positive whenever every edge parameter is positive, so the factor U^(−d/2) in the Schwinger integrand makes sense ([`eval_symanzikU_pos`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/FeynmanIntegrals/FirstSymanzik/Basic.html#EpsilonEridani.QFT.PerturbationTheory.FeynmanIntegrals.eval_symanzikU_pos)).
- **Multiplicativity under one-vertex gluing** — U of an edge-disjoint union of two graphs sharing at most one vertex is the product of their polynomials ([`symanzikU_union_of_subsingleton_inter_vertexSet`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/FeynmanIntegrals/FirstSymanzik/Multiplicativity.html#EpsilonEridani.QFT.PerturbationTheory.FeynmanIntegrals.symanzikU_union_of_subsingleton_inter_vertexSet)).
- **The bases of the cycle matroid are the spanning forests** — spanning forests become the bases of a genuine Mathlib `Matroid`, with its exchange and duality theory available ([`cycleMatroid_isBase_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Graph/CycleMatroid.html#Graph.cycleMatroid_isBase_iff)).
- **The Euclidean tadpole integral** — for M > 0 and ν > d/2, ∫ (‖k‖² + M)^(−ν) dk = π^(d/2) Γ(ν − d/2)/Γ(ν) · M^(d/2 − ν) on any d-dimensional real inner product space. Companion results show that the integral is infinite when ν ≤ d/2 and that the massless tadpole diverges for every exponent ([`integral_rpow_neg_norm_sq_add`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Analysis/SpecialFunctions/JapaneseBracket.html#EpsilonEridani.integral_rpow_neg_norm_sq_add)).

### Notable definitions and infrastructure

- **Edge contraction** of an arbitrary edge set, built as the quotient of the vertices by reachability along the contracted edges. Vertex, edge and component counts are computed and connectedness is preserved; it is the operation that deletion–contraction and the quotient G/γ will use ([`Graph.contract`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Graph/Contract.html#Graph.contract)).
- **The cycle matroid**. Its deletions and contractions are those of the graph, its coloops are the bridges, its rank is |V| − c and its dual has rank the loop number. This is the bridge to the duality statements of item 1.6 ([`Graph.cycleMatroid`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Graph/CycleMatroid.html#Graph.cycleMatroid)).
- **Spanning k-forests**, characterised as acyclic edge sets with k − 1 extra components and finite in number on a finite graph. This is the index set for the two-forest sum of the second Symanzik polynomial and for the all-minors matrix-tree theorem ([`Graph.IsSpanningKForest`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Graph/SpanningKForest.html#Graph.IsSpanningKForest)).

### Roadmap coverage

**Layer 0** is partial. Reachability, connectedness, component counts and the loop number already exist and are used. Contraction (0.3) is largely done, though transitivity of contraction and its commuting with deletion do not appear in the evidence. Spanning forests, spanning k-forests and the cycle matroid (0.4) are largely done, but the identity loopNumber G = loopNumber γ + loopNumber (G/γ) and the bonds as dual circuits are not established here. The Feynman-graph structure with external legs (0.1), one-particle irreducibility and blocks (0.5), the incidence matrix (0.6), momentum routing (0.7) and automorphisms (0.8) have not landed. **Layer 1** is partial: item 1.1 is done, and items 1.2–1.6 are untouched. **Layer 2** is partial only in that the tadpole closed form of item 2.5 exists, as a standalone radial integral. The graph integral of 2.1 and its Schwinger and Feynman-parameter representations are absent. **Layers 3–7** are untouched.

## The frontier

- **The matrix-tree theorem for weighted multigraphs (1.2)** — Cauchy–Binet and the reduced Laplacian's determinant as a spanning-forest sum. Spanning forests are ready, but the signed incidence matrix of 0.6 is a prerequisite.
- **Duality and deletion–contraction for U (1.4, 1.6)** — the monomial characterisation of U and the cycle matroid's bases and minors are in place. The identification of U with the basis polynomial of the cycle matroid, and the recursion U_G = X_e U_{G∖e} + U_{G/e}, look like the nearest Layer 1 targets.
- **Feynman graphs with external legs (0.1) and momentum routing (0.7)** — the legs, the handshake identity, and routings as an affine space of dimension loopNumber · dim M. These block the second Symanzik polynomial and the integral itself.
- **The second Symanzik polynomial (1.3)** — spanning k-forests supply the index set. It still needs the external momenta of 0.1 and 0.7, and the Schur-complement identity needs the loop matrix of 1.2.
- **The momentum-space integral and Schwinger representation (2.1, 2.2)** — these need momentum routing and the Gaussian integral over a positive-definite quadratic form. Neither is present yet.
