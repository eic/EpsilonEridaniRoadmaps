<!--epsiloneridani-status:v1 {"roadmap":"SpinStructure","to_sha":"f3e6cd54c504e20d9103970d37ecb5d35f5991e5","ts":"2026-12-22T18:33:36+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.3 depolarisation-weighted lepton cross-section differences and the small-gamma singularity lemma","state":"partial"},{"id":"Layer 1","remaining":"1.2 singlet and non-singlet combinations; 1.3 flavour-mixing block bound; 1.4 chiral-odd transversity and one-sided forms; 1.5 gluon transversity and evolution","state":"partial"},{"id":"Layer 2","remaining":"2.1 weighted moments; 2.2 Bjorken correction series and measurement bridge; 2.4 Burkhardt-Cottingham from a dispersion relation","state":"partial"},{"id":"Layer 3","remaining":"3.2 TwistTwoDominance; evolution of d2; 3.4 h_L, h_T and the ELT sum rule","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"bc94d4cc38bc2ea0d6d960a098632832b90aa6b267f423ff8e98cdbbc39f8038","roadmap":"SpinStructure","to_sha":"f3e6cd54c504e20d9103970d37ecb5d35f5991e5"}-->
# Status: SpinStructure

This file documents the status of the SpinStructure roadmap up until `f3e6cd5` (2026-12-22T18:33:36+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the antisymmetric tensor and its asymmetries, is done apart from the lepton-level cross-section differences. Layers 1–3 are partial: the parton-model `g₁`, the charge inverse problem and the core of the Wandzura–Wilczek/`d₂` story are in. The Burkhardt–Cottingham dispersion derivation, transversity beyond the Soffer bound, the ELT sum rule and Layer 4 have not begun.

### Named results

- **Uniqueness of the `g₁`, `g₂` decomposition.** A spin-linear hadronic tensor that is axially covariant, alternating and current-conserving has exactly one pair of structure-function values. Besides the roadmap's hypotheses, this needs a non-null vector orthogonal to `p`, `q` and `S` ([`existsUnique_eq_fromG1G2_of_axialCovariance`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/Tensor/Uniqueness.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.existsUnique_eq_fromG1G2_of_axialCovariance)). The excluded candidate `ε(v, w, p, S)` is shown to fail conservation.
- **The Soffer–Teryaev bound.** Positivity of the forward Compton matrix gives `A₂² ≤ R(1 + A₁)/2` ([`sq_A2_le`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/Positivity.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.PhotonFrame.sq_A2_le)). The same argument gives `|A₁| ≤ 1`, `|A₂| ≤ √R` and a bound on `g₂`.
- **The proton spin problem as a kernel.** Proton and neutron first moments determine the axial charges only up to the line `(a₀, a₃, a₈) = (1, 0, −4)` ([`ker_axialChargeMomentMap`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/ChargeInverseProblem.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.ker_axialChargeMomentMap)). Adding `a₈` resolves the ambiguity; adding `a₃` does not.
- **The Cortes–Pire–Ralston moment relation.** For every `n`, `∫₀¹ xⁿ g₂^WW = −(n/(n+1)) ∫₀¹ xⁿ g₁` ([`integral_pow_mul_g2WW`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/SumRules.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.integral_pow_mul_g2WW)).
- **The Ellis–Jaffe violation as strange polarisation.** A measured `Γ₁ᵖ` that misses the Ellis–Jaffe value forces `Δs ≠ 0`, and a value below it forces `Δs < 0` ([`deltaS_ne_zero_of_firstMomentG1_ne`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/AxialCharges.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.deltaS_ne_zero_of_firstMomentG1_ne)).

### Notable definitions and infrastructure

- **The photon frame** ([`PhotonFrame`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/PhotonAbsorption.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.PhotonFrame)) is a target rest frame with the photon along the third axis. In it, the four absorption cross sections are explicit contractions of the tensor, and `A₁` and `A₂` are expressed in terms of `g₁` and `g₂` and inverted when `F₁ ≠ 0` and `γ ≠ 0`.
- **The parton-model structure functions** ([`partonModel`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/PartonModel.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.partonModel)) define `g₁` as `½ Σ e_q² (Δq + Δq̄)`, with the charges as data. The polarised assumptions are [discharged from spin-density families](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/PartonModel.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.assumptions_partonModel_helicityPdfOfSpinDensity).
- **The reduced matrix element `d₂`** ([`d2`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/TwistThree.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.d2)) is defined as a moment of the remainder `ḡ₂`. It is proved equal to `∫ x² (2g₁ + 3g₂)` and to vanish on the Wandzura–Wilczek family, and an explicit pair has `d₂ = 1/2`.

### Roadmap coverage

- **Layer 0 is partial, but nearly done.** Done:
  - the kinematics (0.1);
  - the tensor basis and its uniqueness (0.2);
  - the four cross sections and the asymmetry relations with their inversion (0.3);
  - all the positivity bounds (0.4).

  The supplied declarations do not include the depolarisation-weighted lepton cross-section differences or the separate small-`γ` lemma of 0.3.
- **Layer 1 is partial.** The complex matrix (1.1) is done. The parton-model `g₁` (1.2) is done, but `ΔΣ` and the non-singlet combinations are not. Positivity (1.3) exists per flavour only. Of transversity (1.4) there is only the Soffer bound, and of 1.5 only the helicity-counting lemma.
- **Layer 2 is partial.** The Ellis–Jaffe sum rule (2.3) and the charge inverse problem (2.5) are done. In 2.1 the charges and the change of basis are in, but not the weighted moments `Γ_n`. The Bjorken sum rule (2.2) lacks the correction series and the measurement bridge. Burkhardt–Cottingham (2.4) is proved only for the Wandzura–Wilczek and parton-model families.
- **Layer 3 is partial.** 3.1 is done, and one milestone was replaced: the roadmap asked for the remainder to inherit physical support, but that is [false](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/TwistThree.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.not_hasPhysicalSupport_twistThreeRemainder_modelStructureFunctions), and an iff takes its place. In 3.3 everything except the evolution of `d₂` is done. 3.2 and 3.4 are untouched.
- **Layer 4 is untouched.**

## The frontier

- **Closing Layer 0.3.** What remains: the cross-section differences as depolarisation-weighted combinations of `A₁` and `A₂`, and the lemma that `g₂` extraction becomes singular as `γ → 0`.
- **Burkhardt–Cottingham from a dispersion relation (2.4).** The `HasDispersionRelation` structure needs to be built, and the sum rule derived from it with three named hypotheses: superconvergence, endpoint convergence at `x = 0`, and no `δ(x)` term.
- **Twist-two dominance (3.2) and the evolution of `d₂`.** A `TwistTwoDominance` hypothesis structure whose moment identities reproduce the Cortes–Pire–Ralston relation. Evolution needs anomalous dimensions from `MultiPartonCorrelations`.
- **Densities and transversity (1.2–1.5).** Still needed: `ΔΣ` and the non-singlet combinations over a flavour `Fintype`, the block positivity bound, chiral-oddness against the Weyl modules, and the statement that a spin-half target has no gluon transversity.
- **The ELT sum rule (3.4) and Layer 4.** Layer 4 first needs the nucleon matrix-element interface and the gauge-link interface, which the roadmap says must be built here.
