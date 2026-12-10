<!--epsiloneridani-status:v1 {"roadmap":"MesonStructure","to_sha":"9ebeb274bbe7cba4a20834b3d266b7a7b4785d7e","ts":"2026-12-09T20:08:20+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the spin-zero hadronic tensor, its parity argument, unique F1/F2 coefficients, longitudinal positivity and kinematic domain","state":"untouched"},{"id":"Layer 1","remaining":"neutral pion and its relation; SU(3) kaon relations (1.4); DGLAP block structure (1.5); scale dependence of the large-x exponent; GPD forward limit (1.7)","state":"partial"},{"id":"Layer 2","remaining":"Gegenbauer moments and unit-interval change of variable; the amplitude (2.1); ERBL semigroup, diagonalisation, GPD kernel, higher twist (2.3-2.6)","state":"partial"},{"id":"Layer 3","remaining":"Ward-identity normalisation; charge radius as second moment; spectral representation (3.3); hard-scattering asymptotics (3.4); 3.5","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"b23908ebb419b4e4a1f5e4314589a2227e97f97c8e0c156097a1bbf154c0ebf9","roadmap":"MesonStructure","to_sha":"9ebeb274bbe7cba4a20834b3d266b7a7b4785d7e"}-->
# Status: MesonStructure

This file documents the status of the MesonStructure roadmap up until `9ebeb27` (2026-12-09T20:08:20+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** The Gegenbauer foundations of Layer 2 are nearly complete, and completeness, the step the README called hardest, is proved. Layers 1 and 3 are partial, with the pion sum rules, isospin relations and the one-form-factor theorem in place. Layers 0, 4, 5 and 6 and the ERBL operator have not begun.

### Named results

- **Completeness of the Gegenbauer polynomials of index 3/2.** The normalised polynomials form a Hilbert basis of L² on [−1, 1] with weight 1 − x². This also gives the isometry onto ℓ² by Gegenbauer coefficients. The proof uses moment determinacy, not the README's Gram–Schmidt route ([`gegenbauerThreeHalvesHilbertBasis`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/SpecialFunctions/Gegenbauer/HilbertBasis.html#EpsilonEridani.gegenbauerThreeHalvesHilbertBasis)).
- **One elastic form factor.** Between states of equal mass, covariance and conservation force the matrix element of a vector current to be a unique multiple of p + p′. The theorem assumes that no spectator direction is null ([`IsLorentzCovariant.existsUnique_eq_smul`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Elastic/FormFactor/Basic.html#EpsilonEridani.QFT.Scattering.Elastic.FormFactor.IsLorentzCovariant.existsUnique_eq_smul)).
- **The up-quark density of π⁺ equals its down-antiquark density.** This holds under charge-conjugation and isospin covariance, at every fraction and scale ([`piPlus_quark_u_eq_antiquark_d`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/Pdf/Isospin.html#EpsilonEridani.Particles.Meson.piPlus_quark_u_eq_antiquark_d)). The converse fails: the equality can hold away from the isospin limit ([`exists_not_isIsospinLimit_piPlus_quark_u_eq_antiquark_d`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/Pdf/Isospin.html#EpsilonEridani.Particles.Meson.exists_not_isIsospinLimit_piPlus_quark_u_eq_antiquark_d)).
- **The sum rules do not fix the large-x exponent.** Two models satisfy every sum rule with equal number and momentum moments, yet their valence densities fall like 1 − x and (1 − x)². So the sum rules neither imply nor exclude the counting-rule hypothesis ([`not_forall_sumRules_imp_countingRuleHypothesis`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/Pdf/LargeX.html#EpsilonEridani.Particles.Meson.PseudoscalarMeson.not_forall_sumRules_imp_countingRuleHypothesis)).

### Notable definitions and infrastructure

- **The pseudoscalar meson with flavour breaking.** A meson is mass, decay constant, charge and valence pair. The isospin and SU(3) limits are the propositions that explicit mass differences vanish. Isospin covariance is stated through exchanging any two flavours on the meson and its densities ([`PseudoscalarMeson`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/Basic.html#EpsilonEridani.Particles.Meson.PseudoscalarMeson), [`IsSwapFlavorCovariant`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Meson/Pdf/Basic.html#EpsilonEridani.Particles.Meson.IsSwapFlavorCovariant)).
- **The spin-zero form factor and charge radius.** A family of elastic matrix elements has form factor F when each element is F(t)(p + p′). The charge radius is six times the slope at zero from the spacelike side. Layer 3's spectral and asymptotic results will be stated about these ([`HasFormFactor`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/ElectromagneticFormFactor/SpinZero.html#EpsilonEridani.Particles.Hadron.ElectromagneticFormFactor.SpinZero.HasFormFactor), [`chargeRadiusSq`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Hadron/ElectromagneticFormFactor/Basic.html#EpsilonEridani.Particles.Hadron.ElectromagneticFormFactor.chargeRadiusSq)).
- **The large-x exponent.** A function has exponent β when dividing it by (1 − x)^β leaves a positive finite limit at x = 1. The counting-rule hypothesis is the proposition that the valence density has exponent two at a reference scale ([`HasLargeXExponent`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/PDF/LargeX.html#EpsilonEridani.Particles.Parton.PDF.HasLargeXExponent)).

### Roadmap coverage

**Layer 2 is partial.** In 2.2, milestones 1–3 (recurrence, weight measure, orthogonality with squared norms), 5 (the isometry onto ℓ²) and 6 (completeness) are done. The moments (milestone 4) and the change of variable to the unit interval remain. Nothing from 2.1 or 2.3–2.6 has landed.

**Layer 1 is partial.**

- **1.1** is done except for the neutral pion.
- **1.2:** the valence sum rules are stated, consistent with the sum-rule bundle via a valence model, and determine the valence content.
- **1.3:** the π⁺ relation, its isospin-limit form, its failed converse and the charge-conjugation relation between π⁻ and π⁺ are done. The π⁰ relation is missing.
- **1.6:** the exponent and the counting-rule hypothesis are named, and the sum rules are shown not to fix them. Scale dependence is not yet treated.
- **1.4, 1.5 and 1.7** are untouched.

**Layer 3 is partial.** In 3.1, the one-form-factor theorem is done. The charge normalisation is an equivalence with the forward matrix element, not derived from a Ward identity. In 3.2, the charge radius is defined, but the second-moment theorem has not landed. Nothing from 3.3–3.5 has landed.

**Layers 0, 4, 5 and 6 are untouched.**

## The frontier

- **Finish the Gegenbauer layer.** Two pieces of 2.2 remain: the moments against 1 − x², and the change of variable to the unit interval with its isometry. Then the ERBL kernel of 2.3 can be built.
- **The neutral pion.** Define π⁰ to finish 1.1. Then prove that its densities are the mean of a flavour and its conjugate in π⁺. The charge-conjugation and flavour-exchange covariances this needs are already in place.
- **The kaon SU(3) relations.** Milestone 1.4 can use the existing flavour-exchange covariance at the down–strange exchange, plus the sum-rule bound on the kaon-to-pion ratio.
- **The charge radius and the spectral representation.** Prove the charge radius equals the second moment of the charge distribution (3.2). This needs the once-subtracted spectral representation of 3.3, which carries the named hypothesis `HasElasticCut`.
- **The spin-zero hadronic tensor.** Layer 0 has no spin-zero instance yet. A general vanishing result for covariant parity-odd tensors exists upstream; whether it covers 0.1 is not established here.
