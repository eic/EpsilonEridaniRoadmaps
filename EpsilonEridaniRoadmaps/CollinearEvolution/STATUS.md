<!--epsiloneridani-status:v1 {"roadmap":"CollinearEvolution","to_sha":"7747cb0962c3391e0a0f3c6361077198b4f18f38","ts":"2026-11-28T21:57:27+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"convolution associativity and delta unit, normal-form uniqueness, log^k plus distributions, Mellin injectivity and inversion, higher-weight sums, polylogarithms","state":"partial"},{"id":"Layer 1","remaining":"colour-data instantiation and supersymmetric point, symmetry relations and supersymmetric check, large-N behaviour, non-singlet flavour independence","state":"partial"},{"id":"Layer 2","remaining":"colour-factor beta coefficients, solving the RG equation and asymptotic freedom, Lambda scheme corollary, flavour thresholds","state":"partial"},{"id":"Layer 3","remaining":"flavour-space direct sum, the Cauchy problem and semigroup, moment-space solution, conservation under the flow","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"10b62ef1550e82f1631680909039c9bd602e9b707771e16eaebb0ddd10a8fe7a","roadmap":"CollinearEvolution","to_sha":"7747cb0962c3391e0a0f3c6361077198b4f18f38"}-->
# Status: CollinearEvolution

This file documents the status of the CollinearEvolution roadmap up until `7747cb0` (2026-11-28T21:57:27+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly built. It still lacks associativity and the unit of the convolution algebra, uniqueness of the normal form, Mellin inversion and higher-weight harmonic sums. Layer 1 has its four kernels, the conservation identities and the singlet anomalous-dimension matrix, but not the symmetry relations. Layer 2 has scheme independence of β₀ and β₁ but no solution of the renormalisation-group equation. Layer 3 has only a foothold in its flavour decomposition. Layers 4 and 5 have not begun.

### Named results

- **Conservation laws of the leading-order kernels.** The quark-number moment of P_qq vanishes, and in each column of the anomalous-dimension matrix the momentum moments cancel. Both are proved from the kernels ([`moment_pqq_one`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/Kernel/LeadingOrder.html#EpsilonEridani.QFT.Factorization.Evolution.moment_pqq_one), [`moment_pgg_two_add_moment_pqgSinglet_two_eq_zero`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/Kernel/LeadingOrder.html#EpsilonEridani.QFT.Factorization.Evolution.moment_pgg_two_add_moment_pqgSinglet_two_eq_zero)).
- **Scheme (in)dependence of the beta function.** Under any coupling redefinition with unit leading coefficient, β₀ and β₁ are unchanged, while β₂ shifts by −c₁β₁ + (c₂ − c₁²)β₀. β₂ is invariant under every such change only when β₀ = β₁ = 0 ([`forall_coeff_one_eq_one_betaCoeff_two_transformBeta_eq_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/BetaFunction.html#EpsilonEridani.QFT.Factorization.Evolution.forall_coeff_one_eq_one_betaCoeff_two_transformBeta_eq_iff)).
- **The small-x pole of the gluon anomalous dimensions.** γ_gg and γ_gq are meromorphic with simple poles at N = 1, with residues 2 C_A and 2 C_F, while γ_qq and γ_qg are regular there ([`tendsto_sub_one_mul_gammaGG`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/Kernel/AnomalousDimension.html#EpsilonEridani.QFT.Factorization.Evolution.tendsto_sub_one_mul_gammaGG)).
- **The quasi-shuffle relation for nested harmonic sums.** A product of two harmonic sums is the sum indexed by the quasi-shuffle of their multi-indices, alternating sums included. S₁² = 2S₁,₁ − S₂ is the simplest case ([`harmonicSum_mul_harmonicSum`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/HarmonicSum/QuasiShuffle.html#EpsilonEridani.harmonicSum_mul_harmonicSum)).
- **The moments of [1/(1−z)]₊ are harmonic numbers.** Pairing with zⁿ gives −Hₙ. ([`plusOneMinus_pow`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Distribution/PlusFunctional.html#EpsilonEridani.plusOneMinus_pow)).

### Notable definitions and infrastructure

- **Kernels in normal form** ([`KernelForm`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/Kernel/NormalForm.html#EpsilonEridani.QFT.Factorization.Evolution.KernelForm)) are triples of a regular part, a [1/(1−z)]₊ coefficient and a δ(1−z) coefficient. Through them every kernel moment reduces to a regular integral minus harmonic numbers.
- **The singlet matrix γ^S(N)** ([`gammaS`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/Kernel/AnomalousDimension.html#EpsilonEridani.QFT.Factorization.Evolution.gammaS)) is defined on complex N through the continued S₁. It is proved to agree with the kernel moments at natural N ≥ 2, and to be the action of the flavour-blind kernel matrix on the (Σ, g) pair. This is the generator the Layer 3 moment-space solution will exponentiate.
- **The substitution group of power series** ([`SubstGroup`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/RingTheory/PowerSeries/Substitution.html#EpsilonEridani.SubstGroup)) acts on beta functions by the chain rule.

### Roadmap coverage

**Layer 0** is partial. The convolution, its moment-product and no-unit theorems, the plus functional, the S₁ continuation, and the Mellin transform's interval of convergence, half-plane holomorphy and Beta-kernel moments are in place. Missing are associativity and the δ(1−x) unit, the log^k(1−z) plus distributions, uniqueness of the normal form, Mellin injectivity, inversion and compactness, uniqueness of the continuation, higher-weight sums and polylogarithms.

**Layer 1** is partial. Sections 1.2, 1.4 and 1.5 are essentially done: P_qq is shown to be C_F[(1+z²)/(1−z)]₊ and P_gg is given in its familiar form. The README states the γ_gg residue at N = 1 as 4 C_A, but its own closed form gives 2 C_A, which is what is proved. Still open are 1.1 (the SU(N_c) instantiation and the supersymmetric point), all of 1.3, and flavour independence of the non-singlet sector.

**Layer 2** is partial. Section 2.4 is done except the Λ corollary, and the coupling-normalisation conversion of 2.1 is in place. The colour-factor statements of 2.2 are not established here, and nothing has landed for 2.3 or 2.5.

**Layer 3** is partial only in a narrow sense: in 3.1, the singlet-gluon pair is closed under a flavour-blind kernel matrix. Layers 4 and 5 are untouched.

## The frontier

- **The symmetry relations of Layer 1.3.** The remaining items are reflection symmetry of P_qg and P_gg, the reflected regular parts, the supersymmetric relation γ_qq + γ_gq − γ_qg − γ_gg = 0, and the large-N logarithms. All closed forms are in place, so the supersymmetric relation needs only the colour-data point from 1.1.
- **Uniqueness of the normal form.** This needs the du Bois-Reymond statement on [0,1]. Without it, acceptance example 5 is only half proved.
- **Associativity and the δ(1−x) unit.** These come by Tonelli on the ordered simplex. Layer 3's semigroup needs the algebra structure.
- **Solving the running-coupling equation (Layer 2.3).** This covers the one-loop closed form, asymptotic freedom with rate 1/(β₀t), and the Landau pole of the truncation. The evolution variable τ needs it.
- **Mellin injectivity and inversion.** These are needed to turn the moment-space solution of Layer 3.5 back into densities. Inversion also needs higher-weight continuations beyond S₁.
