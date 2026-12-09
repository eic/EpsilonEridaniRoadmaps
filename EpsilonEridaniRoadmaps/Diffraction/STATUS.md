<!--epsiloneridani-status:v1 {"roadmap":"Diffraction","to_sha":"a6f821854d265dd952ad3de65cef6bd1d5aff02b","ts":"2026-12-08T13:36:36+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"beta at most one and the exclusive edge, non-emptiness, the change of variables, the rapidity gap bound (0.3), and the elastic/dissociative partition (0.4)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"frozen-configuration hypothesis (5.3), impact-parameter kernel and slope theorem (5.4), monotonicity and A-scaling (5.5)","state":"partial"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"18b81389081727119021ce0f18c79d6eec75398402e9a3d9e9552f5259996f25","roadmap":"Diffraction","to_sha":"a6f821854d265dd952ad3de65cef6bd1d5aff02b"}-->
# Status: Diffraction

This file documents the status of the Diffraction roadmap up until `a6f8218` (2026-12-08T13:36:36+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started at both ends of the roadmap. The exact identity at the core of Layer 5, Good–Walker, is proved with its corollaries. Layer 0's kinematic identities and the `t` boundary are proved, but the rapidity gap and the elastic/dissociative partition are not. Layers 1–4 and 6, which hold the cross sections, the factorisation theorem, Regge factorisation and the dipole matching, have not begun.

### Named results

- **The Good–Walker identity** — for a square-integrable amplitude against a configuration probability measure, the incoherent diffractive cross section equals the variance of the amplitude, and coherent plus incoherent is exactly the total ([`incoherentCrossSection_eq_integral_norm_sub_integral_sq`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Diffractive/GoodWalker/Basic.html#EpsilonEridani.QFT.Scattering.Diffractive.GoodWalker.incoherentCrossSection_eq_integral_norm_sub_integral_sq), [`coherentCrossSection_add_incoherentCrossSection`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Diffractive/GoodWalker/Basic.html#EpsilonEridani.QFT.Scattering.Diffractive.GoodWalker.coherentCrossSection_add_incoherentCrossSection)).
- **Incoherent diffraction measures fluctuations** — the incoherent cross section vanishes exactly when the amplitude is almost everywhere independent of the target configuration ([`incoherentCrossSection_eq_zero_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Diffractive/GoodWalker/Basic.html#EpsilonEridani.QFT.Scattering.Diffractive.GoodWalker.incoherentCrossSection_eq_zero_iff)).
- **The momentum-fraction identity x = ξβ** — the Bjorken variable is exactly the fraction lost by the target times the parton's fraction of the exchange, with no mass or high-energy approximation ([`xBj_eq_xi_mul_beta`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Diffractive/Kinematics/Basic.html#EpsilonEridani.QFT.Scattering.DIS.Diffractive.Kinematics.xBj_eq_xi_mul_beta)); the companion β = Q²/(Q² + M_X² − t) is [`beta_eq_Q2_div`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Diffractive/Kinematics/Basic.html#EpsilonEridani.QFT.Scattering.DIS.Diffractive.Kinematics.beta_eq_Q2_div).
- **The momentum-transfer boundary** — at fixed light-cone fraction ξ and final mass M_Y, the accessible values of `t` are exactly the half-line below t_min, so `t ≤ 0` is a theorem of the two-body kinematics rather than a convention ([`setOf_tMom_eq_Iic_tMin`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Diffractive/Kinematics/MomentumTransferBound.html#EpsilonEridani.QFT.Scattering.DIS.Diffractive.Kinematics.setOf_tMom_eq_Iic_tMin)).
- **The elastic boundary is the GPD boundary** — for an intact target t_min = −ξ²M²/(1−ξ), and this is the off-forward boundary of generalised parton distributions at skewness η = ξ/(2−ξ) ([`tMinElastic_eq_tZero`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Diffractive/Kinematics/OffForwardBoundary.html#EpsilonEridani.QFT.Scattering.DIS.Diffractive.tMinElastic_eq_tZero)).

### Notable definitions and infrastructure

- **Diffractive invariants** ([`Invariants`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Diffractive/Kinematics/Invariants.html#EpsilonEridani.QFT.Scattering.DIS.Diffractive.Invariants)) package `P·q`, `Δ·q`, `Q²` and `t` with `x`, `ξ`, `β` and `absT`, and can be read off any exclusive event, so later layers can state results in the invariants without carrying four-momenta.
- **The relative transverse projection** ([`relativeTransverse`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/LinearAlgebra/BilinearForm/LightConeBasis.html#LinearMap.BilinForm.LightConeBasis.relativeTransverse)) takes the transverse part of a vector once its component along another is removed. It is what turns the `t` boundary into the statement that `t = t_min` exactly when Δ_T − ξP_T is null.
- **Variance lemmas for square-integrable vector-valued functions** ([second moment minus squared mean](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Probability/Moments/Variance.html#MeasureTheory.MemLp.integral_norm_sub_integral_sq)) were proved locally. The Good–Walker proof goes through these, not through the TauCeti moment library the README names.

### Roadmap coverage

**Layer 0** is partial. In 0.1, `x = ξβ`, the β–M_X relation and the formula for ξ from the diffractive mass are done. In 0.2, `β > 0`, `x ≤ ξ` given `β ≤ 1`, the `t` boundary with its elastic and massless-target cases, and `t ≤ 0` are done. Still missing from 0.2 are `β ≤ 1`, the exclusive edge, non-emptiness and the change-of-variables bijection; 0.3 (rapidity and the gap) and 0.4 (elastic/dissociative partition) are untouched. **Layer 5** is partial: 5.2 and the vanishing theorem of 5.5 are done, with the two-configuration and constant-amplitude examples. The frozen-configuration hypothesis (5.3), the impact-parameter transform and slope theorem (5.4), and the monotonicity and `A`-scaling results of 5.5 are not started. **Layers 1, 2, 3, 4 and 6** are untouched.

## The frontier

- **Finish the Layer 0.2 region** — prove `β ≤ 1` with the exclusive edge `β = 1 ⇔ M_X² = t = 0`, exhibit an inhabited configuration for every `Q² > 0` and small ξ, and give the `(x, Q², ξ, t) ↦ (β, Q², ξ, t)` bijection with its Jacobian.
- **The rapidity gap (0.3)** — define rapidity in the hadronic frame of Convention 7 and prove the two-sided gap–ξ bound with explicit error terms. Layer 1.4's gap/mass comparison needs it.
- **Target-elastic versus dissociative (0.4)** — define the cross section with the dissociation bound as data and prove additivity and monotonicity in `M_Y^max`. This is the first cross-section object and opens Layer 1.
- **The impact-parameter kernel and slope theorem (5.4)** — define the `J₀` kernel by its azimuthal integral, prove its four properties, and prove that the coherent `t`-slope is one quarter of the profile's second moment.
- **Rest of 5.5** — the monotonicity of incoherent diffraction under refinement of the configuration measure, and the independent-scatterer nucleus with its `A²` and `A` scalings, which Layer 6.3 builds on.
