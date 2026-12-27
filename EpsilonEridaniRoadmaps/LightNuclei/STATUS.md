<!--epsiloneridani-status:v1 {"roadmap":"LightNuclei","to_sha":"29deef5cc0ff86078f83c8d67f67bb5ac1c6675f","ts":"2026-12-27T11:08:53+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Bessel closure relation (0.3); orthogonality and completeness of the spin-refined two-nucleon channels (0.5)","state":"partial"},{"id":"Layer 1","remaining":"unpolarised and vector parts of the spin-one hadronic tensor, Callan-Gross-type relation and b1 sum rule (1.4); 1.5; d-state probability zero iff tensor coupling zero (1.2)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"1cad9c2835594c1d634c0c79376c0091349168edce769e07577555ea5ce2c48f","roadmap":"LightNuclei","to_sha":"29deef5cc0ff86078f83c8d67f67bb5ac1c6675f"}-->
# Status: LightNuclei

This file documents the status of the LightNuclei roadmap up until `29deef5` (2026-12-27T11:08:53+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is nearly finished: spherical harmonics, the addition theorem and the partial-wave decomposition of L²(ℝ³) are proved, leaving the Bessel closure relation and the completeness of the two-nucleon channels with spin. Layer 1 is partial: it has the deuteron, its tensor operator and the four tensor structure functions, but not the full spin-one hadronic tensor or the link from b₁ to the d-state. Layers 2–5 have not begun.

### Named results

- **The four tensor structure functions of a spin-one target** — in non-degenerate four-dimensional kinematics, the covariant, conserved, symmetric tensors linear in the tensor polarisation [form a space of dimension four](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Nuclei/Light/HadronicTensor/Completeness.html#EpsilonEridani.Particles.Nuclei.SpinOne.finrank_tensorPolarizedFamilies), with [unique coefficients b₁, b₂, b₃, b₄](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Nuclei/Light/HadronicTensor/Completeness.html#EpsilonEridani.Particles.Nuclei.SpinOne.existsUnique_eq_domRestrict_fromB1B2B3B4) (EpsilonEridani#670).
- **The partial-wave decomposition** — L²(ℝ³) is the [orthogonal Hilbert sum of its subspaces of fixed orbital angular momentum](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/SpecialFunctions/PartialWave/Basic.html#EpsilonEridani.isHilbertSum_partialWaveSubmodule), and a central potential [multiplies each radial amplitude separately](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/SpecialFunctions/PartialWave/UnboundedCentralPotential.html#EpsilonEridani.partialWaveTransform_maximalMultiplication_radial), even when it is unbounded.
- **The spherical harmonic addition theorem** — Pₗ of the cosine between two directions is [a constant times the sum of products of the degree-l harmonics](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/SpecialFunctions/SphericalHarmonics/Addition.html#EpsilonEridani.legendre_eval_inner_eq_sphereMeasure_div_mul_sum_sphericalHarmonic_mul) at those directions.
- **The tensor force mixes the deuteron's channels** — S₁₂ [commutes with J](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QuantumMechanics/SpinHalf/TensorOperator.html#EpsilonEridani.QuantumMechanics.SpinHalf.totalAngularMomentumAlong_tensorForceOperator) away from the origin but [not with L](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QuantumMechanics/SpinHalf/TensorOperator.html#EpsilonEridani.QuantumMechanics.SpinHalf.exists_orbitalAngularMomentumAlong_tensorForceOperator_ne), and acts on the ³S₁ and ³D₁ amplitudes by [the matrix with rows (0, √8) and (√8, −2)](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Nuclei/Light/Deuteron/OrbitalSpin.html#EpsilonEridani.Particles.Nuclei.DeuteronWave.tensorForceOperator_orbitalSpinWave).
- **Non-observability of the d-state probability** — two deuteron wave functions can share the same asymptotic s-state normalisation and the same positive quadrupole moment while having different d-state probabilities (`exists_hasAsymptoticSStateNormalization_quadrupoleMoment_eq_dStateProbability_ne`).

### Notable definitions and infrastructure

- **The deuteron** ([`Deuteron`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Nuclei/Light/Deuteron/Basic.html#EpsilonEridani.Particles.Nuclei.Deuteron)) carries the nucleon masses, a mass below threshold and a two-channel wave function. Its [binding momentum](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Nuclei/Light/Deuteron/Basic.html#EpsilonEridani.Particles.Nuclei.Deuteron.bindingMomentum) supplies the decay rate that the asymptotic normalisation needs.
- **Total angular momentum on wave functions** ([`totalAngularMomentumAlong`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QuantumMechanics/AngularMomentum/Orbital.html#EpsilonEridani.QuantumMechanics.totalAngularMomentumAlong)) is L + S as a differential operator on spin-valued functions of position. It allows statements about J for any two-nucleon operator, including those of Layer 5.
- **The tensor-polarised hadronic tensor** ([`fromB1B2B3B4`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Nuclei/Light/HadronicTensor/Basic.html#EpsilonEridani.Particles.Nuclei.SpinOne.fromB1B2B3B4)) fixes the Hoodbhoy-Jaffe-Manohar normalisation. A difference of target spin projections [isolates b₁](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Nuclei/Light/HadronicTensor/Basic.html#EpsilonEridani.Particles.Nuclei.SpinOne.fromB1B2B3B4_zero_projection_sub_average) up to explicit target-mass corrections in b₁, b₂ and b₃.

### Roadmap coverage

- **Layer 0 is partial.** 0.1 (Legendre polynomials, including [completeness](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/SpecialFunctions/Legendre/HilbertBasis.html#EpsilonEridani.Polynomial.legendreHilbertBasis)), 0.2 (spherical harmonics) and 0.4 (second-kind and [Riccati-Bessel functions](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/SpecialFunctions/SphericalBessel/RiccatiBessel.html#EpsilonEridani.riccatiBesselJ)) are done. 0.3 is done except for the closure relation. 0.5 is done for functions on three-space, but its refinement by spin has only the channel labels and the orthogonality of the ³S₁ and ³D₁ waves.
- **Layer 1 is partial.** 1.1 has the deuteron structure and the [selection rule](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Nuclei/Light/Channel.html#EpsilonEridani.Particles.Nuclei.ChannelLabel.eq_tripletS1_or_eq_tripletD1_iff); the uniqueness of the bound state, which the roadmap wants carried as a hypothesis, is not established here. 1.2 is done except for the statement that the d-state probability vanishes exactly when the tensor coupling does. 1.3 is done, in the Cartesian basis rather than through Clebsch-Gordan. 1.4 has only the tensor-polarised part. 1.5 is untouched.
- **Layers 2–5 are untouched.**

Some declaration listings were truncated.

## The frontier

- **The full spin-one hadronic tensor (1.4)** — add the unpolarised and vector-polarised terms to the tensor-polarised part and show that they reproduce the existing spin-one-half decompositions. The Callan-Gross-type relation among the tensor structure functions is also open.
- **Two-nucleon channel completeness (0.5)** — prove that the channels labelled by total spin, L and J are orthogonal and complete in the orbital-spin space. The spinless decomposition is in place; the coupling of L to spin for general channels is what is missing.
- **The Bessel closure relation (0.3)** — the distributional orthogonality of jₗ(kr) across k, the last open item in the one-variable theory.
- **The light-cone momentum distribution (2.1)** — define it from the deuteron wave function, then prove positivity, normalisation and the momentum sum rule. This opens Layer 2.
- **b₁ vanishes without a d-state (1.5)** — show that the leading tensor structure function is zero when the ³D₁ amplitude is. This and the b₁ sum rule of 1.4 both need the convolution formula of 2.2.
