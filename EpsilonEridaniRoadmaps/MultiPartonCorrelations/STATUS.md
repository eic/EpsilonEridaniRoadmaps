<!--epsiloneridani-status:v1 {"roadmap":"MultiPartonCorrelations","to_sha":"1a9822a868ea23ae63f405c326ae019b7fc62292","ts":"2026-12-28T11:21:51+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"connecting the power counting (0.3) and leading-twist limit (0.4) for Wilson-term families to the DIS structure functions","state":"partial"},{"id":"Layer 1","remaining":"three-gluon correlators, reduction to an independent set (1.3), three-parton form of the g_T and h_L relations (1.4), Lorentz-invariance relations (1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Nachtmann variable and moments (4.3); all of 4.1, 4.2, 4.4 and 4.5","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"operator definition and support (6.1), positivity (6.2), derivation of the sum rules, inhomogeneous evolution (6.4), double counting (6.6)","state":"partial"}],"readme_sha":"3591dfddd75c0ec1bed7e1a7f30f3f5511d5f59cfdf4860836b84085f2435a3e","roadmap":"MultiPartonCorrelations","to_sha":"1a9822a868ea23ae63f405c326ae019b7fc62292"}-->
# Status: MultiPartonCorrelations

This file documents the status of the MultiPartonCorrelations roadmap up until `1a9822a` (2026-12-28T11:21:51+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** The quark-gluon-quark classification at the centre of Layer 1 is proved, and Layer 0 has its power counting for abstract Wilson expansions. Layers 1 and 6 are partial, and Layer 4 has one target-mass example. The twist-three collinear functions, their evolution and the single-spin asymmetries (Layers 2, 3 and 5) have not begun.

### Named results

- **The classification of twist-three quark-gluon-quark correlators** — for a nucleon in a theory invariant under light-front parity, the correlators with integrable light-cone profiles are given by four unique functions of two momentum fractions: F_FT and G_FT for transverse polarisation, H_FL for longitudinal, and H_FU for none. ([`existsUnique_quarkGluonQuarkFunctions`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/HigherTwist/QuarkGluonQuark/Classification.html#EpsilonEridani.Particles.Parton.HigherTwist.existsUnique_quarkGluonQuarkFunctions))
- **The equation-of-motion relation for e(x)** — x M e(x) = m f₁(x) − ½ 𝒢(x) as tempered distributions, where 𝒢 is the three-parton term, a field strength inserted along the gauge link. ([`smulLeftCLM_quarkCorrelator_gamma_inl_zero`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/HigherTwist/QuarkGluonQuark/EquationOfMotion.html#EpsilonEridani.Particles.Parton.HigherTwist.smulLeftCLM_quarkCorrelator_gamma_inl_zero))
- **The power-counting theorem** — under canonical mass and boost laws, a Wilson term of twist t is suppressed by (M/Q)^(t−2) up to logarithms. For summable families, the leading-twist part is the Bjorken limit, uniformly on compact sets of x. ([`powerSuppressed_wilsonTerm`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/HigherTwist/PowerCounting.html#EpsilonEridani.Particles.Parton.HigherTwist.FieldContent.powerSuppressed_wilsonTerm), [`tendstoLocallyUniformlyOn_tsum_wilsonTerm_sub_twist`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/HigherTwist/BjorkenLimit.html#EpsilonEridani.Particles.Parton.HigherTwist.FieldContent.tendstoLocallyUniformlyOn_tsum_wilsonTerm_sub_twist))
- **The pocket formula** — if each double parton distribution factorises into single-parton densities times a transverse profile, then σ_DPS = (m/2) σ_A σ_B / σ_eff, with the symmetry factor m derived by counting. Factorisation is a hypothesis. ([`dpsCrossSection_eq_mul_div_effectiveCrossSection`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/DoubleParton/PocketFormula.html#EpsilonEridani.Particles.Parton.DoubleParton.dpsCrossSection_eq_mul_div_effectiveCrossSection))
- **Consistency of the double-parton sum rules** — for a symmetric distribution obeying the number and momentum sum rules, the single-parton momentum sum rule forces the number-sum-rule constants to be the valence numbers. ([`valenceNumber_eq_of_sum_mellinMoment_one_eq_one`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/DoubleParton/SumRules.html#EpsilonEridani.Particles.Parton.DoubleParton.valenceNumber_eq_of_sum_mellinMoment_one_eq_one))

### Notable definitions and infrastructure

- **Operator content with covariant derivatives** — twist is now an additive grading on operators with derivatives as well as fields, and the quark-number-neutral operators of twist one, two and three are listed. ([`OperatorContent`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/HigherTwist/OperatorContent.html#EpsilonEridani.Particles.Parton.HigherTwist.OperatorContent))
- **The quark-gluon-quark correlator** — a gauge-invariant function F(x₁, x₂) built from a matrix element that records its link paths. On the light cone, future- and past-pointing staples reduce to the same straight-link profile. ([`regularQuarkGluonQuarkCorrelator`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/HigherTwist/QuarkGluonQuark/Basic.html#EpsilonEridani.Particles.Parton.HigherTwist.regularQuarkGluonQuarkCorrelator))
- **The field strength of a gauge link** — defined by varying small parallelograms. The resulting formula for the variation of a straight link is what turns covariant derivatives into three-parton terms. ([`HasFieldStrengthAt`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/TMD/GaugeLink/FieldStrength.html#EpsilonEridani.Particles.Parton.TMD.GaugeLink.HasFieldStrengthAt))

### Roadmap coverage

- **Layer 0 is partial.** The good/bad decomposition (0.1) and the twist grading (0.2) are done. Power counting (0.3) and the leading-twist limit (0.4) are proved for families of Wilson terms, but not connected to the DIS structure functions.
- **Layer 1 is partial.** The quark-gluon-quark part of 1.2 is done. The definitions (1.1) cover integrable profiles only, not general distributions or the support region. For 1.3, hermiticity and space-time reflection are proved, but the reduction to an independent set is not. Of the relations in 1.4, only the one for e(x) has an explicit three-parton term. Three-gluon correlators and the Lorentz-invariance relations (1.5) are missing.
- **Layer 4 is partial, barely.** The spin-two twist-two operator is shown to give an M²x²/Q² trace correction, a first case of 4.3. The Nachtmann variable and moments are missing, as is everything in 4.1, 4.2, 4.4 and 4.5.
- **Layer 6 is partial**, unchanged: the pocket formula and σ_eff bound (6.5) and the sum-rule consistency (6.3) are done conditionally; 6.1, 6.2, 6.4 and 6.6 are untouched.
- **Layers 2, 3 and 5 are untouched**, though Layer 1 now supplies inputs for Layer 2.

## The frontier

- **The g_T and h_L relations (1.4)**: both are proved with their mass terms, but the transverse Dirac correlator must still be split into a transverse moment and a three-parton integral. The link-variation formula used for e(x) is the natural tool. In all three relations the three-parton term should become an integral over the second momentum fraction.
- **Exchange symmetry of the four functions (1.3)**: carry the reflection results over to F_FT, G_FT, H_FU and H_FL, and count what remains independent. This leads directly to the Efremov-Teryaev-Qiu-Sterman correlator (2.4).
- **Three-gluon correlators (1.2)**: define them and apply the available classification of invariant transverse tensors. This would complete the twist-three list.
- **Power counting for structure functions (0.3, 0.4)**: state the operator-product-expansion hypotheses that identify F₂ and F_L with the summable families already treated. This would finish Layer 0 and open 4.1.
- **An operator definition of the double parton distribution (6.1)**: needed before the support statement, positivity (6.2) or a derivation of the sum rules (6.3) can begin.
