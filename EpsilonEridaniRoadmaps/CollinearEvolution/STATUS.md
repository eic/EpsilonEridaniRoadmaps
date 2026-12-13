<!--epsiloneridani-status:v1 {"roadmap":"CollinearEvolution","to_sha":"40b4ccee7bca61b8991065a6377deb686cb08327","ts":"2026-12-13T04:27:26+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"delta unit, log^k plus distributions, normal-form uniqueness, Mellin injectivity and inversion, continuation uniqueness, higher-weight sums, polylogarithms","state":"partial"},{"id":"Layer 1","remaining":"reflection symmetries of 1.3, SU(N_c) colour instantiation, non-singlet flavour independence","state":"partial"},{"id":"Layer 2","remaining":"colour-factor beta coefficients and sign theorem, Lambda scheme corollary, flavour thresholds","state":"partial"},{"id":"Layer 3","remaining":"flavour-space direct sum, Cauchy problem and semigroup on densities, singlet eigen-decomposition, x-space reconstruction","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"10b62ef1550e82f1631680909039c9bd602e9b707771e16eaebb0ddd10a8fe7a","roadmap":"CollinearEvolution","to_sha":"40b4ccee7bca61b8991065a6377deb686cb08327"}-->
# Status: CollinearEvolution

This file documents the status of the CollinearEvolution roadmap up until `40b4cce` (2026-12-13T04:27:26+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 3 are all partial, though the running-coupling solution of Layer 2 is essentially done. Layer 3 has a moment-space evolution but no semigroup on densities. Layers 4 and 5 have not begun.

### Named results

- **Asymptotic freedom** — for β₀ > 0 the running coupling tends to zero at large scale, at one loop with rate 1/(β₀t) + O(t⁻²) and at two loops as an asymptotic equivalence to 1/(β₀t). ([`isBigO_oneLoopA4LogScale_sub_inv`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/OneLoopCoupling.html#EpsilonEridani.QFT.Factorization.Evolution.isBigO_oneLoopA4LogScale_sub_inv), [`IsTwoLoopRGSolution.tendsto_beta0_beta1_suN_atTop_nhdsGT_zero`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/TwoLoopCoupling.html#EpsilonEridani.QFT.Factorization.Evolution.IsTwoLoopRGSolution.tendsto_beta0_beta1_suN_atTop_nhdsGT_zero)).
- **Scheme (in)dependence of the beta function** — β₀ and β₁ are unchanged by every coupling redefinition with unit leading coefficient. β₂ shifts explicitly, and it is invariant under all of them only when β₀ = β₁ = 0 ([`forall_coeff_one_eq_one_betaCoeff_two_transformBeta_eq_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/BetaFunction.html#EpsilonEridani.QFT.Factorization.Evolution.forall_coeff_one_eq_one_betaCoeff_two_transformBeta_eq_iff)).
- **The supersymmetric relation** — at C_F = C_A = 2n_fT_F the leading-order moments satisfy γ_qq + γ_gq = γ_qg^singlet + γ_gg for real N > 1 ([`moment_pqq_add_moment_pgq_eq_moment_pqgSinglet_add_moment_pgg_of_isSupersymmetric`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/Kernel/Consistency.html#EpsilonEridani.QFT.Factorization.Evolution.moment_pqq_add_moment_pgq_eq_moment_pqgSinglet_add_moment_pgg_of_isSupersymmetric)).
- **Conservation laws of the leading-order kernels** — the quark-number moment of P_qq vanishes, and the momentum moments cancel in each column of the anomalous-dimension matrix. ([`moment_pqq_one`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/Kernel/LeadingOrder.html#EpsilonEridani.QFT.Factorization.Evolution.moment_pqq_one), [`moment_pgg_two_add_moment_pqgSinglet_two_eq_zero`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/Kernel/LeadingOrder.html#EpsilonEridani.QFT.Factorization.Evolution.moment_pgg_two_add_moment_pqgSinglet_two_eq_zero)).
- **The quasi-shuffle relation for nested harmonic sums** — a product of two harmonic sums is the sum over the quasi-shuffle of their indices, alternating sums included. ([`harmonicSum_mul_harmonicSum`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/HarmonicSum/QuasiShuffle.html#EpsilonEridani.harmonicSum_mul_harmonicSum)).

### Notable definitions and infrastructure

- **Kernels in normal form** ([`KernelForm`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/Kernel/NormalForm.html#EpsilonEridani.QFT.Factorization.Evolution.KernelForm)) are triples of a regular part, a plus coefficient and a δ coefficient. They now give the large-N expansion −p(log N + γ_E) + d + O(1/N) uniformly.
- **The two-loop evolution variable** ([`twoLoopLogScaleOfA4`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/TwoLoopCoupling.html#EpsilonEridani.QFT.Factorization.Evolution.twoLoopLogScaleOfA4)) is the explicit antiderivative of 1/β. It gives the two-loop coupling implicitly.
- **The moment-space evolution operator** ([`momentEvolution`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/MomentSpace.html#EpsilonEridani.QFT.Factorization.Evolution.momentEvolution)) is the exponential of the integrated coupling times γ(N). It satisfies the cocycle law, and every moment-space solution is this operator applied to its initial value. The singlet matrix [`gammaS`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Factorization/Evolution/Kernel/AnomalousDimension.html#EpsilonEridani.QFT.Factorization.Evolution.gammaS) is the generator it will be applied to.

### Roadmap coverage

**Layer 0** is partial. The convolution has its moment-product, positivity and no-unit theorems, and now associativity under joint integrability; the plus functional, the S₁ continuation and Mellin holomorphy are in place. Missing are the δ(1−x) unit, the log^k(1−z) plus distributions, uniqueness of the normal form, Mellin injectivity, inversion and compactness, uniqueness of the continuation, higher-weight sums and polylogarithms.

**Layer 1** is partial. Sections 1.2, 1.4 and 1.5 are essentially done. From 1.3, the supersymmetric point is defined and the supersymmetric relation and large-N logarithms are proved. Still open are the reflection symmetries of 1.3, the SU(N_c) instantiation of the colour record in 1.1 (not established here), and flavour independence of the non-singlet sector.

**Layer 2** is partial. Section 2.3 is done in substance: the unique one-loop solution, a reference-independent Λ, the Landau pole, the implicit two-loop solution and asymptotic freedom at both orders, though the two-loop rate is only a leading-order equivalence. Section 2.4 is done except the Λ corollary. The colour-factor statements of 2.2 are not established here, and 2.5 is untouched.

**Layer 3** is partial. In moment space, the linear system is well posed, the total moment is conserved when the column sums of γ vanish, the evolution operator obeys the cocycle law, and an unmixed channel evolves by a scalar exponential. Absent are the flavour-space direct sum, the generator, Cauchy problem and semigroup on densities (3.2 to 3.4), the singlet eigen-decomposition, the one-loop power form, and reconstruction in x-space. The link from x-space solutions to moments is assumed as a hypothesis, not proved. **Layers 4 and 5** are untouched.

## The frontier

- **The singlet moment-space solution.** What remains is the eigenvalues γ_± of γ^S(N), the projectors, the discriminant locus, and the values γ_±(2) together with the asymptotic gluon fraction. With the evolution operator and γ^S in place, this is two-by-two linear algebra.
- **The δ(1−x) unit of the convolution algebra.** This is the half of acceptance example 3 still open. It needs the plus and δ distributions to act by convolution, not only by pairing.
- **Mellin injectivity and inversion.** Without them moment-space evolution cannot be turned back into densities. Inversion also needs continuations beyond S₁.
- **The rest of Layer 1.** The reflection symmetries of P_qg and P_gg as distributions, the reflected regular parts, the SU(N_c) colour instantiation, and non-singlet flavour independence remain.
- **Flavour thresholds and the Λ corollary.** Leading-order matching of coupling and densities, the multi-threshold flow, and the scheme dependence of Λ, which the new one-loop Λ makes approachable.
