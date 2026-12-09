<!--epsiloneridani-status:v1 {"roadmap":"Hadronization","to_sha":"789e41c1506fd7ae7a7372ca2c2c80a0158db1e0","ts":"2026-12-09T05:07:55+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"operator definition and its support/positivity theorems, gluon FF, completeness implies the sum rule, kaon isospin relations","state":"partial"},{"id":"Layer 1","remaining":"NLO coefficient functions with plus prescription and dilogarithm, scale independence, SIDIS kinematics and region boundaries","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"2934c84e5e4320fbb60cc18de084a8aec92800b1b9ad0db7f93261ea691fe13a","roadmap":"Hadronization","to_sha":"789e41c1506fd7ae7a7372ca2c2c80a0158db1e0"}-->
# Status: Hadronization

This file documents the status of the Hadronization roadmap up until `789e41c` (2026-12-09T05:07:55+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly done at the level of fragmentation families. The momentum sum rule, the favoured and unfavoured combinations, the singlet decomposition and the positivity bounds are all in. What Layer 0 still lacks is the operator definition that would derive those properties instead of assuming them. Layer 1 has its leading-order double-convolution formula but nothing beyond leading order. Layers 2 to 6 have not begun.

### Named results

- **No multiplicity sum rule** — an explicit family, `1/z` cut off outside the unit interval, satisfies the structural assumptions and the momentum sum rule while its zeroth moment diverges at every scale ([`exists_momentumSumRule_not_integrableOn_zeroMoment`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Fragmentation/MomentumSumRule.html#EpsilonEridani.Particles.Fragmentation.exists_momentumSumRule_not_integrableOn_zeroMoment)).
- **The per-species momentum bound** — under the momentum sum rule and non-negativity, no single hadron species carries more than the whole momentum of the fragmenting parton ([`MomentumSumRule.zMoment_one_le_one`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Fragmentation/MomentumSumRule.html#EpsilonEridani.Particles.Fragmentation.MomentumSumRule.zMoment_one_le_one)).
- **Non-singlet combinations evolve without gluon mixing** — a flavour-blind kernel acts on the non-singlet sector as multiplication by its quark-quark entry, so only the singlet and the gluon mix ([`flavorBlindMatrix_mulVec_eq_smul_of_mem_nonSingletSector`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/SingletDecomposition.html#EpsilonEridani.Particles.Parton.Species.flavorBlindMatrix_mulVec_eq_smul_of_mem_nonSingletSector)).
- **The Soffer-type bound for fragmentation** — `2‖H₁‖ ≤ D₁ + G₁L`, which follows from positive semidefiniteness of the helicity matrix alone. A separate realizability theorem shows this bound and `|G₁L| ≤ D₁` are the only constraints ([`soffer_bound_frag`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Fragmentation/Positivity.html#EpsilonEridani.Particles.Fragmentation.soffer_bound_frag), [`exists_spinDensityC_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/PDF/SpinDensityC.html#EpsilonEridani.Particles.Parton.PDF.SpinDensityC.exists_spinDensityC_iff)).
- **The transposition theorem for the double convolution** — swapping the parton density and the fragmentation function requires transposing the coefficient function, under a joint-integrability hypothesis on the regular part. Without the transposition the swap fails, as an explicit witness shows ([`doubleConv_transpose`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/DIS/SIDIS/Coefficient.html#EpsilonEridani.QFT.Factorization.DIS.SIDIS.CoefficientFunction.doubleConv_transpose), [`exists_doubleConv_swap_densities_ne`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/DIS/SIDIS/Coefficient.html#EpsilonEridani.QFT.Factorization.DIS.SIDIS.CoefficientFunction.exists_doubleConv_swap_densities_ne)).

### Notable definitions and infrastructure

- **Favoured and unfavoured combinations** ([`favored`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Fragmentation/Symmetries.html#EpsilonEridani.Particles.Fragmentation.favored)) are defined from explicit valence-content data, which turns the usual shorthand into objects that can be stated. On a net valence flavour, parton conjugation swaps the two, and their difference is the valence combination `D_q − D_qbar`. The pion triplet has its charge-conjugation and isospin relations written out.
- **The semi-inclusive coefficient function** ([`CoefficientFunction`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/DIS/SIDIS/Coefficient.html#EpsilonEridani.QFT.Factorization.DIS.SIDIS.CoefficientFunction)) has four components: a double delta function, two mixed delta-regular parts, and a regular remainder. This is the shape the next-to-leading-order coefficient functions will need. The flavour-summed structure function [`doubleConvStructureFunction`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/DIS/SIDIS/Coefficient.html#EpsilonEridani.QFT.Factorization.DIS.SIDIS.doubleConvStructureFunction) reduces to `∑ᵢ cᵢ fᵢ(x) Dᵢ(z)` at leading order and agrees with the existing `sidisStructureFunction`.
- **The momentum sum rule** ([`MomentumSumRule`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Fragmentation/MomentumSumRule.html#EpsilonEridani.Particles.Fragmentation.MomentumSumRule)) takes the hadron species as an explicit finite type and comes with the README's three worked examples.

### Roadmap coverage

**Layer 0** is partial. The following are done:

- the momentum sum rule and its per-species bound
- the absence of a multiplicity sum rule
- the singlet/non-singlet decomposition
- the favoured/unfavoured machinery, with the pion relations
- the spin-dependent positivity bounds

Still missing are the operator definition of 0.1 and the support and positivity theorems derived from it. The gluon fragmentation function, the completeness hypothesis and its derivation of the sum rule, and the kaon relations are also absent. The 0.5 bounds start from a helicity matrix that is assumed positive semidefinite rather than derived from the final-state sum.

**Layer 1** is partial. Section 1.1 is done: the double convolution, the transposition theorem and the leading-order compatibility. Sections 1.2 (the next-to-leading-order coefficient functions, the plus prescription and the dilogarithm) and 1.3 (kinematics and the boundaries of the region) are untouched.

**Layers 2 to 6** are untouched: timelike evolution, transverse-momentum-dependent fragmentation, di-hadron and polarising fragmentation, fracture functions, and dispersive power corrections.

## The frontier

- **Operator definition (0.1)** — the `FragCorrelator` structure with an explicit link direction, plus the theorems deriving support and non-negativity from it and reducing it to the existing `Assumptions` interface. The README takes the light-cone correlator vocabulary from `TransverseMomentumDistributions`.
- **Completeness implies the momentum sum rule (0.3)** — the completeness hypothesis on the hadron sum and the theorem that it yields `MomentumSumRule`. This depends on 0.1.
- **Next-to-leading-order coefficient functions (1.2)** — the quark-quark, quark-gluon and gluon-quark coefficient functions, the plus prescription and the dilogarithm, all defined here.
- **Leading-order timelike kernels and sum-rule conservation (2.1, 2.4)** — the singlet decomposition is now in place. Conservation should follow as an instance of the upstream `momentum_sumRule_conserved` once the kernel moments are computed.
- **Remaining Layer 0 relations** — the gluon fragmentation function and the kaon isospin relations. The theorem tying favoured-minus-unfavoured to non-singlet evolution still has to be assembled: both halves are proved, but the declaration list does not show them joined.
