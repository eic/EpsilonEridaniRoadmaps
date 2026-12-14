<!--epsiloneridani-status:v1 {"roadmap":"LatticeBridge","to_sha":"a106c2b6c1fe1bd5b3b4b7411c15659d427fe163","ts":"2026-12-14T12:07:04+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"integral representation and instability (0.2), boundary-point and divergence theorems (0.3), spectral-measure form of 0.5, parameter record, examples","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"e4d3281f1391587ba5312243c43a2b66458217db703efb9b5831dcfc58bb45e2","roadmap":"LatticeBridge","to_sha":"a106c2b6c1fe1bd5b3b4b7411c15659d427fe163"}-->
# Status: LatticeBridge

This file documents the status of the LatticeBridge roadmap up until `a106c2b` (2026-12-14T12:07:04+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well under way. The continuation geometry, the domain half of the null-separation obstruction, uniqueness of the continuation, the ratio method for correlators and the Euclidean data object are all in place. Its analytic refinements and the renormalisation half of the obstruction are still missing. Layers 1 to 5 have not begun.

### Named results

- **The image of the continuation is strictly spacelike**: a nonzero Euclidean separation continues to a vector of strictly negative Minkowski square, and the only null vector in the closure of the Euclidean section is the origin ([`complexMinkowskiProduct_continuation_self_re_neg`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Continuation/Basic.html#EpsilonEridani.QFT.Lattice.Continuation.complexMinkowskiProduct_continuation_self_re_neg)). This is the roadmap's first acceptance example.
- **No Euclidean preimage of a null separation**: a nonzero light-like vector is not the continuation of any real Euclidean separation, which is the precise sense in which no single Euclidean observation is a parton distribution ([`ofMinkowski_notMem_euclideanSection_of_lightLike`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Continuation/Basic.html#EpsilonEridani.QFT.Lattice.Continuation.ofMinkowski_notMem_euclideanSection_of_lightLike)).
- **Euclidean values determine spacelike values**: two functions holomorphic on an open connected domain that contains the spacelike separations and agree on the Euclidean section also agree at every spacelike separation ([`eq_of_eqOn_euclideanSection_of_spaceLike`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Continuation/Uniqueness.html#EpsilonEridani.QFT.Lattice.Continuation.eq_of_eqOn_euclideanSection_of_spaceLike)). This is acceptance example 2. Holomorphy is a hypothesis.
- **The ratio method**: under a spectral gap, the ratio of the three-point to the two-point correlator converges to the ground-state matrix element ([`tendsto_threePoint_div_twoPoint`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Correlator/Basic.html#EpsilonEridani.QFT.Lattice.Correlator.SpectralData.tendsto_threePoint_div_twoPoint)). A [quantitative form](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Correlator/Basic.html#EpsilonEridani.QFT.Lattice.Correlator.SpectralData.norm_threePoint_div_twoPoint_sub_le) bounds the error by exponentials in the gap, with a constant given by explicit excited-state weights.
- **Zero variance means exactly determined**: under a noise model, a linear functional of the data has zero variance exactly when the random data fix its value almost surely ([`ae_eq_dotProduct_value_iff_mem_determinedSubspace`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Data/Basic.html#EpsilonEridani.QFT.Lattice.EuclideanDataset.IsNoiseModel.ae_eq_dotProduct_value_iff_mem_determinedSubspace)).

### Notable definitions and infrastructure

- **The Euclidean section** ([`euclideanSection`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Continuation/Basic.html#EpsilonEridani.QFT.Lattice.Continuation.euclideanSection)), the image of the [continuation](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Continuation/Basic.html#EpsilonEridani.QFT.Lattice.Continuation.continuation) in complexified separation space. Together with a Wick rotation, it lets every later statement about the analyticity domain be posed and transported.
- **The Euclidean dataset** ([`EuclideanDataset`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Data/Basic.html#EpsilonEridani.QFT.Lattice.EuclideanDataset)): central values with a positive semidefinite covariance, closed under passing to subfamilies, with the [continuum limit](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Data/Basic.html#EpsilonEridani.QFT.Lattice.EuclideanDataset.HasContinuumLimit) posed as a hypothesis on a family. This is the noise model Layer 5 will consume.
- **Spectral data of an interpolating operator** ([`SpectralData`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Lattice/Correlator/Basic.html#EpsilonEridani.QFT.Lattice.Correlator.SpectralData)): energies and overlaps over a discrete set of states, from which the two- and three-point correlators are defined as spectral sums.

### Roadmap coverage

Layer 0 is partial. In 0.1, the dataset, subfamilies, variance as a quadratic form, the determined subspace and the continuum-limit hypothesis are done. A parameter record attaching separation, momentum, scale, spacing and volume to each observation is not visible in the declarations. In 0.2, uniqueness (i) is done; the Cauchy-integral representation (ii) and the no-uniform-stability lower bound (iii) are missing. In 0.3, the image theorem and the no-preimage corollary are done. The statements that a null vector is a boundary point of the analyticity domain, and that the bare boundary value diverges, are missing. 0.4 has no explicit statement yet. In 0.5, the ratio theorem (ii) is done for a discrete spectrum, while the Laplace representation (i) and spectral uniqueness (iii) are missing. None of the layer's examples has landed. Layers 1 to 5 are untouched.

## The frontier

- **Integral representation and instability (0.2 ii, iii)**: recover a holomorphic function on a closed ball in the domain from boundary values, and prove that any stability constant in terms of Euclidean data blows up near the boundary. Layer 5 uses the integral form.
- **Spectral representation of correlators (0.5 i, iii)**: connect the discrete spectral sums to a positive spectral measure via TauCeti's Stieltjes-Laplace material, and prove that the correlator on a half-line determines that measure. The exactly solvable two-state model is the natural companion example.
- **The rest of the obstruction (0.3)**: null vectors as boundary points of the analyticity domain, and the logarithmic divergence of the unrenormalised boundary value. The first needs the analyticity domain as a named object, not just an arbitrary open connected set.
- **The parameter record (0.1)**: attach the physical parameters to each observation, so that Layers 2 to 5 can index datasets by separation and momentum.
- **Layers 1 and 2**: both rest only on Layer 0, apart from a decay statement 1.1 takes from 3.1, and both take their light-cone densities from other roadmaps. They can start now.
