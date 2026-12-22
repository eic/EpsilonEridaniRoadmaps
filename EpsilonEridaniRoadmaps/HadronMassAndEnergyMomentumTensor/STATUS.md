<!--epsiloneridani-status:v1 {"roadmap":"HadronMassAndEnergyMomentumTensor","to_sha":"e97b2fc9fdc5eda4d06f6bd5c5cde29b57a05968","ts":"2026-12-21T17:42:21+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"non-symmetry and gauge non-invariance of T_can (0.1), momentum exchange between the parts (0.4), all of renormalization and mixing (0.5)","state":"partial"},{"id":"Layer 1","remaining":"spin-half decomposition (1.2), counting (1.3), sum rules from conservation (1.4), spin-zero existence and counting (1.5), dispersion (1.6)","state":"partial"},{"id":"Layer 2","remaining":"trace anomaly, mass sum rule, Ji four-term decomposition, sigma terms, heavy-quark limit","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"c5622c80c92bb0c4cec275305da485d0448fb82304c6869003cf6e3c1b84af05","roadmap":"HadronMassAndEnergyMomentumTensor","to_sha":"e97b2fc9fdc5eda4d06f6bd5c5cde29b57a05968"}-->
# Status: HadronMassAndEnergyMomentumTensor

This file documents the status of the HadronMassAndEnergyMomentumTensor roadmap up until `e97b2fc` (2026-12-21T17:42:21+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's classical core is in place: the symmetric, gauge-invariant QCD tensor, its conservation, and its Belinfante relation to the canonical tensor. The negative statements about the canonical tensor and all of renormalization are still missing. Layer 1 has its kinematics and the spin-zero form factors but no spin-half theory. Layers 2 to 5 have not begun.

### Named results

- **Conservation of the QCD energy-momentum tensor**: ∂^μ T_{μν} = 0 holds when the Dirac equation and the Yang–Mills equation with the quark current as source are given as explicit hypotheses. The proof is a cancellation between the parts ([`tensorDivergence_tensorPartialDeriv_total_eq_zero`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Total.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.tensorDivergence_tensorPartialDeriv_total_eq_zero)).
- **The Belinfante relation and the equality of charges**: on the equations of motion, the symmetric tensor is the canonical one plus the divergence of a superpotential, antisymmetric in its first two indices ([`total_eq_canonical_add_divergence`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Belinfante.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.total_eq_canonical_add_divergence)). The two tensors therefore give the same four-momentum on a constant-time slice ([`integral_total_timeComponent_eq_canonical`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Belinfante.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.integral_total_timeComponent_eq_canonical)).
- **Symmetry and gauge invariance of the improved tensor**: T = T_q + T_g is [symmetric](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Total.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.isSymm_total) without using the equations of motion. It is also unchanged under an explicitly exhibited gauge transformation ([`total_mulVec_gaugeRotate`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Total.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.total_mulVec_gaugeRotate)).
- **The classical trace**: in four dimensions, on solutions of the Dirac equation, the trace of T is the quark mass term Σ m_q ψ̄_q ψ_q. ([`trace_total_of_diracEq`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Total.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.trace_total_of_diracEq)).
- **Uniqueness of the spin-zero gravitational form factors**: with at least two spatial dimensions, the matrix elements determine A, C and C̄. The D-term C(0) is invisible to every matrix element, so only continuity fixes it ([`HasFormFactors.unique`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/GravitationalFormFactors/SpinZero.html#EpsilonEridani.Particles.Hadron.GravitationalFormFactors.SpinZero.HasFormFactors.unique)). The momentum sum rule is proved as an equivalence: ΣA(0) = 1 and ΣC̄ = 0 exactly when the forward matrix element is 2p^μp^ν ([`forall_sum_apply_eq_of_p_eq_pPrime_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/GravitationalFormFactors/SpinZero.html#EpsilonEridani.Particles.Hadron.GravitationalFormFactors.SpinZero.HasFormFactors.forall_sum_apply_eq_of_p_eq_pPrime_iff)).

### Notable definitions and infrastructure

- **The canonical tensor and the Dirac spin current.** The [canonical Noether tensor](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Canonical.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.canonical) is built from ordinary derivatives and the colour connection, and it is [conserved](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/Conservation.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.tensorDivergence_tensorPartialDeriv_canonical_eq_zero). The [spin current](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/QCD/EnergyMomentumTensor/SpinCurrent.html#EpsilonEridani.QFT.QCD.EnergyMomentumTensor.quarkSpinCurrent) has as its divergence the antisymmetric part of the quark kinetic tensor.
- **Trace and traceless parts with respect to a metric.** [`Matrix.tracelessPart`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/LinearAlgebra/Matrix/MetricTrace.html#Matrix.tracelessPart) and its complement are covariant idempotents. They split the total tensor into the traceless quark part plus the whole gluon part.
- **Elastic kinematics.** [`ElasticKinematics`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/GravitationalFormFactors/Kinematics.html#EpsilonEridani.Particles.Hadron.GravitationalFormFactors.ElasticKinematics) comes with t ≤ 0 and a Breit frame for every transition. It also provides a [spectator vector](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/GravitationalFormFactors/Kinematics.html#EpsilonEridani.Particles.Hadron.GravitationalFormFactors.ElasticKinematics.exists_spectator) orthogonal to P and Δ, which is what the uniqueness projectors use.

### Roadmap coverage

**Layer 0 is partial.** Done:
- 0.2 in full: symmetry, gauge invariance, the superpotential, and the equality of charges.
- 0.3: conservation and the classical trace.
- The trace/traceless projection of 0.4.

Partly done:
- 0.1: the canonical tensor is defined and conserved, but the two negative statements are missing.
- 0.4: the divergence of each part is computed as an explicit colour force density, but the theorem that the parts exchange momentum is not stated.

Untouched: 0.5.

**Layer 1 is partial.** Done: 1.1. Partly done: 1.5 has its definition, uniqueness, and the sum-rule and conservation equivalences. Missing from 1.5: existence from symmetry assumptions, the counting statement, and the relation to the spin-half case. Untouched: 1.2, 1.3, 1.4 (spin-half) and 1.6.

**Layers 2, 3, 4 and 5 are untouched.**

## The frontier

- **The negative statements of 0.1.** Prove that T_can is not symmetric, with the antisymmetric part given by the spin current, and not gauge invariant, with the variation exhibited. The spin-current divergence identity is already proved.
- **The spin-half decomposition and the counting theorem (1.2, 1.3).** Define gff_A, gff_B, gff_C and gff_Cbar, with uniqueness via projectors and linear independence of the four structures. The spin-zero case is the template.
- **Sum rules from the operator (1.4).** The spin-zero sum rule is currently an equivalence about a given family of matrix elements. Deriving it from the conservation of Layer 0 needs matrix elements of the Layer 0 operator, which do not yet exist.
- **Renormalization and mixing of the parts (0.5).** Define the 2 × 2 mixing of [T_q] and [T_g], then prove that the total is not renormalized and that the trace and traceless parts renormalize separately. Layers 2.3 and 4 wait on this.
- **The trace anomaly (2.1).** The classical trace, the d-dimensional gluon trace and the traceless split are ready. The regularised derivation depends on 0.5.
