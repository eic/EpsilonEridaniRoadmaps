<!--epsiloneridani-status:v1 {"roadmap":"MesonStructure","to_sha":"6f2a9f154d3bce9ca8fe26d5f4ba47a3a7bd24a7","ts":"2026-12-19T12:19:28+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the spin-zero tensor and its parity argument (0.1), the spin-zero instances of 0.2 and 0.3, and the kinematic domain (0.4)","state":"partial"},{"id":"Layer 1","remaining":"neutral pion (1.1, 1.3); physical K+ and the kaon-to-pion moment bound (1.4); DGLAP block structure (1.5); scale dependence of the exponent; GPD forward limit (1.7)","state":"partial"},{"id":"Layer 2","remaining":"operator definition and gauge link of the amplitude (2.1); ERBL semigroup (2.3); diagonalisation 2.4.1-4; GPD kernel (2.5); higher twist (2.6)","state":"partial"},{"id":"Layer 3","remaining":"Ward-identity normalisation; charge radius as second moment; spectral representation (3.3); hard-scattering asymptotics (3.4); 3.5","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"b23908ebb419b4e4a1f5e4314589a2227e97f97c8e0c156097a1bbf154c0ebf9","roadmap":"MesonStructure","to_sha":"6f2a9f154d3bce9ca8fe26d5f4ba47a3a7bd24a7"}-->
# Status: MesonStructure

This file documents the status of the MesonStructure roadmap up until `6f2a9f1` (2026-12-19T12:19:28+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2's Gegenbauer foundations are complete, and the leading-twist amplitude rests on them, but the ERBL operator has not begun. Layers 1 and 3 are partial, Layer 0 has only general tensor results, and Layers 4–6 are untouched.

### Named results

- **Completeness of the Gegenbauer polynomials of index 3/2** — the normalised polynomials form a Hilbert basis of L² on [−1, 1] with weight 1 − x². The basis is proved by moment determinacy, not the README's Gram–Schmidt route, and is transported to the unit interval ([`gegenbauerThreeHalvesHilbertBasis`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/SpecialFunctions/Gegenbauer/HilbertBasis.html#EpsilonEridani.gegenbauerThreeHalvesHilbertBasis), [`gegenbauerThreeHalvesUnitIntervalHilbertBasis`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/SpecialFunctions/Gegenbauer/UnitInterval.html#EpsilonEridani.gegenbauerThreeHalvesUnitIntervalHilbertBasis)).
- **The Gegenbauer coefficients determine the amplitude** — amplitudes with equal coefficients at a scale agree almost everywhere. So 6u(1 − u) is the only amplitude without higher coefficients, and for continuous amplitudes reflection invariance means the odd coefficients vanish ([`forall_gegenbauerCoeff_eq_iff_ae_eq`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/DistributionAmplitude/Basic.html#EpsilonEridani.Particles.Meson.DistributionAmplitude.forall_gegenbauerCoeff_eq_iff_ae_eq), [`isReflectionInvariant_iff_forall_odd_gegenbauerCoeff_eq_zero`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/DistributionAmplitude/Basic.html#EpsilonEridani.Particles.Meson.DistributionAmplitude.isReflectionInvariant_iff_forall_odd_gegenbauerCoeff_eq_zero)).
- **The inverse moment** — it is 3 Σ (−1)ᵏ aₖ for a finite Gegenbauer expansion, hence 3 for the asymptotic amplitude. The flat amplitude's diverges, so Layer 3's endpoint hypothesis is not vacuous ([`inverseMoment_eq_of_eqOn`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/DistributionAmplitude/Moments.html#EpsilonEridani.Particles.Meson.DistributionAmplitude.inverseMoment_eq_of_eqOn), [`not_integrableOn_div_flat`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/DistributionAmplitude/Moments.html#EpsilonEridani.Particles.Meson.DistributionAmplitude.not_integrableOn_div_flat)).
- **The SU(3) kaon relations** — in the SU(3) limit, the kaon's up-quark and strange-antiquark densities are π⁺'s up-quark and down-antiquark densities; away from it nothing forces this. The kaon here is π⁺'s down–strange partner, which has the pion's mass, not the physical K⁺ ([`piPlus_swapFlavor_d_s_quark_u_eq_piPlus_quark_u`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/Pdf/SU3.html#EpsilonEridani.Particles.Meson.piPlus_swapFlavor_d_s_quark_u_eq_piPlus_quark_u), [`exists_not_isSU3Limit_kPlus_quark_u_ne_piPlus_quark_u`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/Pdf/SU3.html#EpsilonEridani.Particles.Meson.exists_not_isSU3Limit_kPlus_quark_u_ne_piPlus_quark_u)).
- **One elastic form factor** — between states of equal mass, covariance and conservation force the vector-current matrix element to be a unique multiple of p + p′, provided no spectator direction is null ([`IsLorentzCovariant.existsUnique_eq_smul`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Elastic/FormFactor/Basic.html#EpsilonEridani.QFT.Scattering.Elastic.FormFactor.IsLorentzCovariant.existsUnique_eq_smul)).

### Notable definitions and infrastructure

- **The leading-twist distribution amplitude** — a function of fraction and scale, supported in the unit interval with unit integral, with the Gegenbauer coefficients ERBL evolution will act on. It is not yet a matrix element of the non-local axial current and has no gauge link ([`DistributionAmplitude`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/DistributionAmplitude/Basic.html#EpsilonEridani.Particles.Meson.DistributionAmplitude), [`gegenbauerCoeff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/DistributionAmplitude/Basic.html#EpsilonEridani.Particles.Meson.DistributionAmplitude.gegenbauerCoeff)).
- **The change of variable to the unit interval** — x = 2u − 1 as an L² isometry from weight 1 − x² onto weight u(1 − u), so that no later proof carries the Jacobian by hand ([`gegenbauerThreeHalvesUnitIntervalL2Equiv`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/SpecialFunctions/Gegenbauer/UnitInterval.html#EpsilonEridani.gegenbauerThreeHalvesUnitIntervalL2Equiv)).
- **The pseudoscalar meson with flavour breaking** — the isospin and SU(3) limits are propositions about mass differences, and flavour symmetries are covariance under exchanging two flavours. Every Layer 1 relation uses this ([`PseudoscalarMeson`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/Basic.html#EpsilonEridani.Particles.Meson.PseudoscalarMeson), [`IsSwapFlavorCovariant`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/Pdf/Basic.html#EpsilonEridani.Particles.Meson.IsSwapFlavorCovariant)).

### Roadmap coverage

- **Layer 2 is partial.** 2.2 is done: all six milestones plus the change of variable.
  - **2.1:** support, normalisation and the reflection criterion are done; the operator definition, gauge link and neutral-pion case are missing.
  - **2.4:** only milestone 5, the asymptotic moments, has landed. 2.3, 2.5 and 2.6 are untouched.
- **Layer 1 is partial.**
  - **1.1 and 1.3** are done except for the neutral pion.
  - **1.2** is done.
  - **1.4:** the SU(3) relations and failed converse hold for π⁺'s down–strange partner; the kaon-to-pion moment bound is missing.
  - **1.6:** the large-x exponent is not fixed by the sum rules; scale dependence is untreated.
  - **1.5 and 1.7** are untouched.
- **Layer 3 is partial.** 3.1 has the one-form-factor theorem, but the normalisation is not derived from a Ward identity. 3.2 defines the charge radius without the second-moment theorem. 3.3–3.5 are untouched.
- **Layer 0 is partial only through general results.** For a general target of mass M, the F₁/F₂ coefficients are unique, the longitudinal projection carries the full target-mass term, and positivity is F₁ ≥ 0 and F_L ≥ 0 ([`projectedFL_eq_FLExact`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Tensors/StructureFunctions.html#EpsilonEridani.QFT.Scattering.DIS.Tensors.Hadronic.IsF1F2Decomposition.projectedFL_eq_FLExact)). There is no spin-zero tensor, no parity argument (0.1) and no kinematic domain (0.4).
- **Layers 4, 5 and 6 are untouched.**

## The frontier

- **The ERBL kernel and its diagonalisation.** Build 2.3 and milestones 1–4 of 2.4: the kernel as a semigroup generator, the weighted Gegenbauer modes as eigenfunctions, and the anomalous dimensions. The space, basis and coefficients are in place.
- **The neutral pion.** Define π⁰ (1.1), prove its densities are means over π⁺ (1.3), and derive its amplitude's reflection invariance from charge conjugation alone (2.1).
- **The physical kaon and the moment bound.** Carry the SU(3) relations from π⁺'s down–strange partner to K⁺ itself, and prove the sum-rule bound on the kaon-to-pion first moment (1.4).
- **The spin-zero hadronic tensor.** Prove 0.1's parity argument that the antisymmetric part vanishes; 0.2 and 0.3 should then be instances of the general results.
- **The charge radius and the spectral representation.** Prove the radius is the second moment of the charge distribution (3.2); this needs 3.3's once-subtracted spectral representation.
