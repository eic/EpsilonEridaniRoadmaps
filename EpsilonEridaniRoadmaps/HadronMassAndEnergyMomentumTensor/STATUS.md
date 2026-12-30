<!--epsiloneridani-status:v1 {"roadmap":"HadronMassAndEnergyMomentumTensor","to_sha":"96d4b8198217b53c4cd79024c28cb5c80c4e2c8a","ts":"2026-12-30T15:08:21+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"renormalized operators and the one-loop mixing matrix in dimensional regularisation (0.5)","state":"partial"},{"id":"Layer 1","remaining":"sum rules derived from the operator, including angular momentum (1.4); spin-zero existence and counting (1.5); dispersion relations (1.6)","state":"partial"},{"id":"Layer 2","remaining":"trace anomaly, mass sum rule, Ji four-term decomposition, sigma terms, heavy-quark limit","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"c5622c80c92bb0c4cec275305da485d0448fb82304c6869003cf6e3c1b84af05","roadmap":"HadronMassAndEnergyMomentumTensor","to_sha":"96d4b8198217b53c4cd79024c28cb5c80c4e2c8a"}-->
# Status: HadronMassAndEnergyMomentumTensor

This file documents the status of the HadronMassAndEnergyMomentumTensor roadmap up until `96d4b81` (2026-12-30T15:08:21+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** The classical theory of the QCD energy-momentum tensor (0.1 to 0.4) is complete, and the spin-half gravitational form factors have existence, uniqueness and a counting theorem. Renormalization has only algebraic preliminaries, and the sum rules are not yet derived from the operator. Layers 2 to 5 have not begun.

### Named results

- **Existence and uniqueness of the spin-half gravitational form factors** — matrix elements with the symmetries of the energy-momentum tensor are given by A, B, C and C̄, real functions of Q² alone ([`exists_forall_diracBilinear_eq_formFactorVertex`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/GravitationalFormFactors/Spin/Half/Existence.html#EpsilonEridani.Particles.Hadron.GravitationalFormFactors.SpinHalf.HasEnergyMomentumSymmetries.exists_forall_diracBilinear_eq_formFactorVertex)), and [only one such set is possible](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/GravitationalFormFactors/Spin/Half/Basic.html#EpsilonEridani.Particles.Hadron.GravitationalFormFactors.SpinHalf.HasFormFactors.unique) once B and C are required to be continuous.
- **The counting theorem** — at nonzero momentum transfer a symmetric tensor has [exactly four](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/GravitationalFormFactors/Spin/Half/Counting.html#EpsilonEridani.Particles.Hadron.GravitationalFormFactors.SpinHalf.finrank_formFactorSpace_of_Q2_ne_zero) independent spin-half structures, and a conserved one has [exactly three](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/GravitationalFormFactors/Spin/Half/Counting.html#EpsilonEridani.Particles.Hadron.GravitationalFormFactors.SpinHalf.finrank_conservedFormFactorSpace_of_Q2_ne_zero).
- **Conservation of the QCD energy-momentum tensor** — ∂^μ T_{μν} = 0 when the Dirac equation and the Yang–Mills equation with the quark current as source are given as explicit hypotheses ([`tensorDivergence_tensorPartialDeriv_total_eq_zero`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Total.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.tensorDivergence_tensorPartialDeriv_total_eq_zero)).
- **The Belinfante relation** — on the equations of motion, the symmetric tensor is the canonical one plus the divergence of an antisymmetric superpotential ([`total_eq_canonical_add_divergence`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Belinfante.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.total_eq_canonical_add_divergence)), so the two give [the same four-momentum](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Belinfante.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.integral_total_timeComponent_eq_canonical).
- **Momentum exchange between quarks and gluons** — the quark and gluon four-momenta change at [equal and opposite rates](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/MomentumExchange.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.deriv_integral_quarkPart_eq_neg_deriv_integral_gluonPart), given by the integrated colour force, provided both tensors are regular enough on the time slice.

### Notable definitions and infrastructure

- **Symmetries of a matrix element.** [`HasEnergyMomentumSymmetries`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/GravitationalFormFactors/Spin/Half/Covariance.html#EpsilonEridani.Particles.Hadron.GravitationalFormFactors.SpinHalf.HasEnergyMomentumSymmetries) lists covariance, parity, time reversal, hermiticity and index symmetry as explicit assumptions, so the existence theorem can be applied to a model amplitude.
- **The canonical spin current.** [`canonicalSpinCurrent`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Antisymmetry.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.canonicalSpinCurrent) includes the gauge-field contribution. Its divergence is the antisymmetric part of the canonical tensor on shell.
- **Trace and traceless parts.** [`Matrix.tracelessPart`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/LinearAlgebra/Matrix/MetricTrace.html#Matrix.tracelessPart) splits the tensor covariantly, and Lorentz-equivariant linear mixing [commutes with it](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Relativity/Tensors/RealTensor/Trace.html#EpsilonEridani.tracelessPart_real_family_linearMap_comm_apply_of_lorentzEquivariant) in four dimensions. Layers 2 and 4 need this split.

### Roadmap coverage

**Layer 0 is partial.** 0.1 to 0.4 are done, including the two negative statements about the canonical tensor; its gauge variation is a pointwise statement. 0.5 has two algebraic facts: the column-sum condition under which mixing preserves the total, and the separation of trace from traceless parts. It has no renormalized operators in dimensional regularisation and no one-loop matrix.

**Layer 1 is partial.**
- Done: 1.1, 1.2 and 1.3.
- 1.4 is partial. The momentum sum rule and the vanishing of ΣC̄ are equivalences about given matrix elements, not derived from the operator. The angular-momentum sum rule is missing, as is an explicit statement that C(0) is unconstrained.
- 1.5 is partial. The spin-zero definition, uniqueness and sum-rule equivalences are in place. The trace of the spin-half vertex is now [a spin-zero decomposition](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/GravitationalFormFactors/Spin/Half/Basic.html#EpsilonEridani.Particles.Hadron.GravitationalFormFactors.SpinHalf.trace_formFactorSandwich), though B enters its A coefficient away from t = 0. Existence and counting are missing.
- 1.6 is untouched.

**Layers 2, 3, 4 and 5 are untouched.** The classical trace that Layer 2 starts from is proved in Layer 0.

## The frontier

- **Spin-zero existence and counting (1.5).** Derive the A, C, C̄ decomposition from symmetry assumptions, then count three structures for a part and two for the total. The spin-half proof is a template.
- **Sum rules from the operator (1.4).** Derive ΣA(0) = 1 and ΣC̄ = 0 from conservation, and prove ΣJ(0) = 1/2. This needs matrix elements of the Layer 0 tensor between hadron states, and the last also needs the Lorentz generators.
- **Renormalized quark and gluon operators (0.5).** Define [T_q] and [T_g] in dimensional regularisation and compute the one-loop mixing matrix. Identifying it with the second-moment anomalous-dimension matrix depends on `CollinearEvolution`.
- **The mass sum rule (2.2).** Prove ⟨P|Θ|P⟩ = 2M² for a hadron at rest. The form-factor version, from the forward limit of the spin-half decomposition, looks reachable now; the operator version shares the blocker of 1.4.
- **The trace anomaly (2.1).** The classical trace and the d-dimensional gluon trace are ready, but the regularised derivation waits on 0.5.
