<!--epsiloneridani-status:v1 {"roadmap":"Diffraction","to_sha":"f3e6cd54c504e20d9103970d37ecb5d35f5991e5","ts":"2026-12-22T18:33:36+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"xi at most one (0.2), monotone decrease of the gap in M_X at fixed W (0.3), y-independence of xi, beta, t (0.1)","state":"partial"},{"id":"Layer 1","remaining":"operator/Fredholm form of t-integration (1.2), positivity, R^D and two-y separation (1.3), selection functionals, agreement region and gap survival (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"frozen-configuration hypothesis (5.3), Fourier reduction, slope corollary and Gaussian example (5.4), monotonicity under refinement (5.5)","state":"partial"},{"id":"Layer 6","remaining":"dipole matching (6.1), dipole-built distributions (6.2), suppression factor as a ratio and black-disc A^{4/3} bound (6.3)","state":"partial"}],"readme_sha":"18b81389081727119021ce0f18c79d6eec75398402e9a3d9e9552f5259996f25","roadmap":"Diffraction","to_sha":"f3e6cd54c504e20d9103970d37ecb5d35f5991e5"}-->
# Status: Diffraction

This file documents the status of the Diffraction roadmap up until `f3e6cd5` (2026-12-22T18:33:36+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Diffractive kinematics (Layer 0) is nearly finished, and the four-fold cross section of Layer 1 is in place. Good–Walker nuclear diffraction (Layer 5) has its central identity, the slope theorem and the independent-scatterer nucleus. Layers 1 and 5 are still partial. Layer 6 has only the abstract part of its suppression bound, and Layers 2, 3 and 4 have not begun.

### Named results

- **The Good–Walker identity** — for a square-integrable amplitude against a configuration probability measure, the incoherent diffractive cross section is the variance of the amplitude, and coherent plus incoherent is exactly the total ([`incoherentCrossSection_eq_integral_norm_sub_integral_sq`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Diffractive/GoodWalker/Basic.html#EpsilonEridani.QFT.Scattering.Diffractive.GoodWalker.incoherentCrossSection_eq_integral_norm_sub_integral_sq)).
- **The gap–ξ bound** — on the physical region, the rapidity gap lies between `ln(1/ξ) − c₁` and `ln(1/ξ) + c₂`, with both error terms explicit. It assumes a frame and lower bounds on the particles' transverse masses ([`rapidityGap_mem_Icc_log_inv_xi_of_mem_physicalRegion`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Diffractive/Kinematics/RapidityGap/XiBound.html#EpsilonEridani.QFT.Scattering.DIS.Diffractive.Kinematics.rapidityGap_mem_Icc_log_inv_xi_of_mem_physicalRegion)).
- **The four-fold cross section as prefactor times reduced cross section** — `d⁴σ/dβ dQ² dξ dt` is the standard kinematic factor times `σ_r^{D(4)} = F₂^{D(4)} − (y²/Y₊) F_L^{D(4)}`. This is proved for a massless target and, with a target-mass correction, in general ([`dSigmaD4_eq_mul_reducedCrossSectionD4`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Diffractive/CrossSection.html#EpsilonEridani.QFT.Scattering.DIS.Diffractive.dSigmaD4_eq_mul_reducedCrossSectionD4)).
- **The independent-scatterer nucleus** — for `A` identical independent nucleons in eikonal form, the coherent cross section is `‖1 − (1 − ⟨a⟩)^A‖²` and the incoherent one is `T^A − C^A`. Their dilute limits scale as `A²` and `A`, and under unitarity both stay below their impulse-approximation values ([`coherentCrossSection_pi_one_sub_prod_eq_pow`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Diffractive/GoodWalker/IndependentScatterers.html#EpsilonEridani.QFT.Scattering.Diffractive.GoodWalker.coherentCrossSection_pi_one_sub_prod_eq_pow), [`coherentCrossSection_pi_one_sub_prod_le`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Diffractive/GoodWalker/IndependentScatterers.html#EpsilonEridani.QFT.Scattering.Diffractive.GoodWalker.coherentCrossSection_pi_one_sub_prod_le)).
- **The forward slope theorem** — for a radial profile with non-zero zeroth moment, the squared amplitude has logarithmic `t`-slope `M₂/(2M₀)` at `t = 0`; the README's "one quarter" is the amplitude's slope ([`hasDerivWithinAt_log_sq_impactParameterTransform_sqrt_neg`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Diffractive/ImpactParameter/Slope.html#EpsilonEridani.QFT.Scattering.Diffractive.hasDerivWithinAt_log_sq_impactParameterTransform_sqrt_neg)).

### Notable definitions and infrastructure

- **The cross section with a dissociation bound** ([`massBoundedCrossSection`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Diffractive/DissociationBound.html#EpsilonEridani.QFT.Scattering.DIS.Diffractive.massBoundedCrossSection)) takes `M_Y^max` as explicit data. With the elastic/dissociative partition and the elastic fraction, it makes every later cross section say which target final states it admits.
- **The restricted hadronic tensor** ([`hadronicTensorD4`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Diffractive/HadronicTensor.html#EpsilonEridani.QFT.Scattering.DIS.Diffractive.hadronicTensorD4)) integrates the hadronic tensor over the admitted target-side configurations. It inherits covariance, conservation and symmetry, so `F₂^{D(4)}` and `F_L^{D(4)}` are its projections, additive over mass bands.
- **The impact-parameter transform** ([`impactParameterTransform`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Diffractive/ImpactParameter/Transform.html#EpsilonEridani.QFT.Scattering.Diffractive.impactParameterTransform)) is built on Mathlib's Bessel `J₀` rather than defined from scratch, and carries the slope theorem.

### Roadmap coverage

**Layer 0** is partial. 0.4 is done. 0.2 is done except `ξ ≤ 1`: the `ξ → x` limit now gives `β → 1`, and the bijection to `(β, Q², ξ, t)` has Jacobian `|ξ|⁻¹`. 0.3 is done except the monotonicity of the gap in `M_X` at fixed `W`. In 0.1, `y`-independence is not established here.

**Layer 1** is partial. 1.1 is done. 1.2 has its elementary results and the slope converse, but only for bare `t`-profiles and with no operator or Fredholm framing. 1.3 has `F_L^{D(4)}` written exactly in terms of `F₁^{D(4)}` and `F₂^{D(4)}`. Its positivity, `R^D` and the two-`y` separation are not proved; `0 ≤ F_L ≤ F₂` appears only as a hypothesis. 1.4 has only the two examples separating gap and mass selection.

**Layer 5** is partial. 5.2 is done, and 5.5 is done except monotonicity under refinement. 5.4 has the kernel, the slope theorem and forward maximality, but lacks the Fourier reduction, the coherent-versus-incoherent slope corollary and the Gaussian example. 5.3 is untouched.

**Layer 6** is partial in substance only: 6.3's dilute limit and "suppression factor at most one" are proved, but in the Good–Walker setting with a generic nucleon amplitude. 6.1, 6.2, the suppression factor as a ratio and the black-disc bound are untouched.

**Layers 2, 3 and 4** are untouched.

## The frontier

- **Finish Layer 0** — prove `ξ ≤ 1` and that the gap decreases in `M_X` at fixed `W`.
- **Selection functionals (1.4)** — define both selections as functionals, prove they agree where `c₁`, `c₂` decide, bound their difference by the dissociative band, and define gap survival.
- **The longitudinal part (1.3)** — derive `F₂^{D(4)} ≥ 0` and `0 ≤ F_L^{D(4)} ≤ F₂^{D(4)}` from positivity of the restricted tensor on physical polarisations. Then define `R^D` and solve the two-`y` system. The `t`-integration results can now be restated for `F₂^{D(4)}`.
- **Coherent versus incoherent slopes (5.4) and refinement monotonicity (5.5)** — reduce the slope comparison to second moments of nuclear and nucleon profiles, check a Gaussian, and prove refinement cannot decrease incoherent diffraction.
- **Black-disc suppression (6.3)** — define the suppression factor as a ratio, connect the independent-scatterer bound to a dipole amplitude with `N ≤ 1`, and prove the `A^{4/3}` scaling from an explicit radius hypothesis.
