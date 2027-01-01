<!--epsiloneridani-status:v1 {"roadmap":"TransverseMomentumDistributions","to_sha":"12fc2bbdde06143308e51a36a91a810b82e88154","ts":"2026-12-31T15:09:02+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.4: support in x; the free-quark and scalar-diquark examples","state":"partial"},{"id":"Layer 1","remaining":"the staple sign change, process assignment, twist-three moment relations, causal-vector projection, collinear comparison, gluon distributions","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the eighteen structure functions, leading-twist identifications, asymmetries and the Sivers sign change","state":"untouched"}],"readme_sha":"512201bb7a65004d04d9aaafba2829e390d1a1dd5e525e17f21fd2ae9c7e8316","roadmap":"TransverseMomentumDistributions","to_sha":"12fc2bbdde06143308e51a36a91a810b82e88154"}-->
# Status: TransverseMomentumDistributions

This file documents the status of the TransverseMomentumDistributions roadmap up until `12fc2bb` (2026-12-31T15:09:02+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** The kinematics, the quark correlator and its positivity are in place, and the eight leading-twist quark distributions are defined, shown complete and sorted into T-even and T-odd. Layers 0 and 1 remain partial: the main gaps are support in `x`, the sign-change theorem, the twist-three moment relations and the gluon distributions. Factorisation, evolution, matching and the structure functions (Layers 2–5) have not begun.

### Named results

- **Positivity of the quark spin-density matrix** — the four-by-four matrix of the eight distributions is positive semidefinite when it comes from a translation-covariant correlator with a finite, asymptotically flat limit at light-cone infinity ([`posSemidef_spinDensityMatrix_of_isCutoffLimit`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/SpinDensity.html#EpsilonEridani.Particles.Parton.TMD.LeadingTwistTMD.posSemidef_spinDensityMatrix_of_isCutoffLimit)). The limit and the flatness are hypotheses; a spectator model [realises every positive-semidefinite case](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/SpinDensity.html#EpsilonEridani.Particles.Parton.TMD.LeadingTwistTMD.posSemidef_spinDensityMatrix_iff_exists_spectatorModel).
- **The Soffer, Sivers and Boer-Mulders bounds** — pointwise inequalities such as [`2|h₁| ≤ f₁ + g₁L`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/Positivity.html#EpsilonEridani.Particles.Parton.TMD.LeadingTwistTMD.soffer_tmd) and [`(|k_T|/M)|f₁T^⊥| ≤ f₁`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/Positivity.html#EpsilonEridani.Particles.Parton.TMD.LeadingTwistTMD.sivers_bound) follow from that one matrix statement, which is itself [equivalent to six scalar inequalities](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/Positivity.html#EpsilonEridani.Particles.Parton.TMD.LeadingTwistTMD.posSemidef_spinDensityMatrix_iff).
- **Completeness of the leading-twist decomposition** — covariance under transverse isometries, for projections affine in the spin, allows exactly the eight Mulders-Tangerman structures ([vector](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/Decomposition.html#EpsilonEridani.Particles.Parton.TMD.spinHalf_vector_covariant_iff), [axial](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/Decomposition.html#EpsilonEridani.Particles.Parton.TMD.spinHalf_axial_covariant_iff), [tensor](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/Decomposition.html#EpsilonEridani.Particles.Parton.TMD.spinHalf_tensor_covariant_iff)), with [unique values at nonzero `k_T`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/Decomposition.html#EpsilonEridani.Particles.Parton.TMD.LeadingTwistProjection.parametrization_injective). A spin-zero hadron has [only two](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/Decomposition.html#EpsilonEridani.Particles.Parton.TMD.exists_spinZero_leadingTwist_tmds).
- **The T-odd distributions** — the Sivers and Boer-Mulders functions are exactly the ones whose tensor structures change sign under space-time reflection ([`isTOdd_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/TimeReversal.html#EpsilonEridani.Particles.Parton.TMD.LeadingTwistTMD.isTOdd_iff)).
- **Logarithmic divergence of the zeroth moment** — a distribution with a `c/k_T²` tail integrates over `|k_T| < Λ` to `2πc log Λ` plus a constant, so the collinear density is not simply its integral ([`tendsto_setIntegral_ball_sub_log_of_integrable_sub_mul_inverseSquareTail`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/TransverseMoment.html#EpsilonEridani.Particles.Parton.TMD.tendsto_setIntegral_ball_sub_log_of_integrable_sub_mul_inverseSquareTail)).

### Notable definitions and infrastructure

- [`regularQuarkDiracMatrix`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Correlator/DiracMatrix.html#EpsilonEridani.Particles.Parton.GTMD.regularQuarkDiracMatrix) is the unintegrated quark correlator as a Dirac matrix along an explicit link path, with staples cut off at finite length. It is shared with the Wigner-distribution roadmap, and its projections feed the whole of Layer 1.
- [`IsAsymptoticallyFlat`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/AsymptoticFlatness.html#EpsilonEridani.Particles.Parton.TMD.LinkPath.IsAsymptoticallyFlat) says that links around a triangle of field points become trivial as the staple's legs go to infinity. This is what allows a staple-linked correlator to be positive definite, and it is [proved for convergent separable abelian potentials](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/AsymptoticFlatness.html#EpsilonEridani.Particles.Parton.TMD.LinkPath.isAsymptoticallyFlat_stapleFuture_ofSeparable).
- [`transverseMoment`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/TransverseMoment.html#EpsilonEridani.Particles.Parton.TMD.transverseMoment) fixes the weight `(k_T²/2M²)ⁿ` once. The twist-three relations of 1.5 and the weighted asymmetries of Layer 5 can be stated against it.

### Roadmap coverage

- **Layer 0 is partial.** 0.1–0.3 are done. In 0.4, hermiticity, parity and positive-definiteness hold for the quark correlator, the last under the hypotheses above, and the gluon correlators have hermiticity and parity. Support in `x` and the free-quark and scalar-diquark examples are missing.
- **Layer 1 is partial.**
  - 1.1 is done for quarks, but not for gluons.
  - 1.2 has the abstract link, its staples and a link-level proof that the transverse link matters, but not the comparison of correlators.
  - 1.4 has the classification only.
  - 1.5 has the moments and the divergence, but none of the relations to twist-three functions.
  - 1.6 has the matrix, its bounds and correlator positivity. The projection on causal vectors and the comparison with the collinear bounds remain.
  - The process assignment of 1.3 and the gluon distributions of 1.7 have not been established.
- **Layers 2, 3, 4 and 5 are untouched**, apart from small harmonic lemmas that serve Layer 0.3.

## The frontier

- **The sign-change theorem (1.4)** — show that future- and past-staple distributions agree when T-even and differ by a sign when T-odd. The [reflection law for the parametrization](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/TimeReversal.html#EpsilonEridani.Particles.Parton.TMD.LeadingTwistProjection.spaceTimeReflectionSign_smul_parametrization_neg) and the correlator's space-time reflection both exist; they need to be joined. The vanishing of T-odd functions for a straight link should follow.
- **Process dependence (1.3)** — assign the future staple to semi-inclusive scattering and the past staple to Drell-Yan, and record that reversal exchanges them.
- **Finishing positivity (1.6)** — prove the eigenvalue and sign statements for projection on a future causal vector, then relate the bounds to the collinear ones through moments.
- **Support in `x` and the model checks (0.4)** — prove the support property and compute the free-quark and scalar-diquark correlators. The diquark model is also the test case for the sign change.
- **Gluon distributions (1.7)** — give the eight-function decomposition, its completeness and its T-odd classification. The [transverse covariance of the gluon correlator](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Correlator/Gluon/Covariance.html#EpsilonEridani.Particles.Parton.GTMD.regularGluonCorrelator_transverseIsometry) is the input.
