<!--epsiloneridani-status:v1 {"roadmap":"WignerDistributions","to_sha":"183b7f1ded2c40f87f290370fbc2ed228b1936ee","ts":"2026-12-25T00:38:20+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"regularity bundle (0.6), gluon parity, staple-origin statements of 0.3, free-quark and Gaussian model examples","state":"partial"},{"id":"Layer 1","remaining":"spin-1/2 decomposition and count of sixteen, F14 normalisation, T-classification, gluon families, polynomiality, positivity bounds","state":"partial"},{"id":"Layer 2","remaining":"both reductions, collinear corner, commuting square, kernel characterisation; F14 application of 2.4","state":"partial"},{"id":"Layer 3","remaining":"impact-parameter marginal, Hermite negativity example, transverse Hudson theorem; application to actual GTMD amplitudes","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"1047de250c6002e2fd1bc5cd57eb5ac90bcfbc2c73f4d601dbc6788e0712d7a4","roadmap":"WignerDistributions","to_sha":"183b7f1ded2c40f87f290370fbc2ed228b1936ee"}-->
# Status: WignerDistributions

This file documents the status of the WignerDistributions roadmap up until `183b7f1` (2026-12-25T00:38:20+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0's light-front frame, kinematics and quark correlator are in place, together with its three discrete symmetries. The gluon correlators are defined, and Layer 3's central positivity criterion is proved for a scalar function of the kinematics. Layers 1, 2 and 3 are each partial. The regularity bundle, the models, the spin-½ amplitudes and all of Layers 4 and 5 have not begun.

### Named results

- **The positivity criterion for Wigner distributions**: at fixed `x` and `kT`, an integrable zero-skewness GTMD is continuous and positive definite in `ΔT` exactly when its transverse Wigner transform is a non-negative density that transforms back to the GTMD. ([`continuous_and_isPositiveDefiniteSub_zeroSkewnessProfile_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Wigner.html#EpsilonEridani.Particles.Parton.GTMD.continuous_and_isPositiveDefiniteSub_zeroSkewnessProfile_iff)). It rests on an [L¹ form of Bochner's theorem](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Analysis/Bochner/BochnerTheoremExtensions.html#TauCeti.continuous_and_isPositiveDefiniteSub_iff_fourier_nonneg_and_fourierInv_fourier_eq).
- **Space-time reflection of the quark correlator**: reflecting the background and states conjugates the helicity matrix and carries a link path to its reverse. Together with hermiticity, this gives the transpose relation that plays the role of time reversal ([`regularQuarkCorrelatorMatrix_spaceTimeReflection_eq_transpose`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Correlator/SpaceTimeReflection.html#EpsilonEridani.Particles.Parton.GTMD.regularQuarkCorrelatorMatrix_spaceTimeReflection_eq_transpose)).
- **The leading-twist structures exhaust the twist-two content**: the part of any Dirac structure that the good light-front components see lies in a four-dimensional space. For two independent transverse directions, that space is spanned by `γ⁺`, `γ⁺γ⁵` and two transversity structures ([`span_leadingTwistProjections_eq_range_leadingTwistPart`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/LeadingTwist.html#EpsilonEridani.Particles.Parton.GTMD.span_leadingTwistProjections_eq_range_leadingTwistPart)).
- **The spin-zero leading-twist decomposition**: vector, axial and tensor projections with the right behaviour under transverse isometries are given by four amplitudes of the scalar invariants. These amplitudes are unique wherever `kT` and `ΔT` are not collinear ([`exists_spinZero_leadingTwist_amplitudes`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/SpinZero.html#EpsilonEridani.Particles.Parton.GTMD.exists_spinZero_leadingTwist_amplitudes)).
- **Realisability of GTMD kinematics**: a value `(x, ξ, kT, ΔT)` comes from a parton momentum and two on-shell hadrons with positive plus momenta exactly when `|ξ| < 1` ([`exists_ofMomenta_eq_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Kinematics.html#EpsilonEridani.Particles.Parton.GTMD.Kinematics.exists_ofMomenta_eq_iff)).

### Notable definitions and infrastructure

- **The unintegrated off-forward quark correlator** ([`regularQuarkCorrelator`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Correlator/Basic.html#EpsilonEridani.Particles.Parton.GTMD.regularQuarkCorrelator)) is the object every later layer is about. It takes an explicit link path with finite-cutoff staples and comes as a helicity matrix. The [Weizsäcker–Williams](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Correlator/Gluon/Basic.html#EpsilonEridani.Particles.Parton.GTMD.weizsaeckerWilliamsCorrelator) and [dipole](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Correlator/Gluon/Basic.html#EpsilonEridani.Particles.Parton.GTMD.dipoleCorrelator) gluon correlators are two definitions on the same kinematics, as 0.5 asks.
- **The transverse Wigner transform** ([`wignerTransform`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Wigner.html#EpsilonEridani.Particles.Parton.GTMD.wignerTransform)) is the Fourier transform in `ΔT` of the zero-skewness profile, and it ignores every value at `ξ ≠ 0`. Its linearity lets differences along two link paths transform termwise, as Layer 4 will need.
- **The azimuthal average** ([`azimuthalAverage`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Average.html#EpsilonEridani.Particles.Parton.GTMD.azimuthalAverage)) maps vector-argument TMDs into the upstream magnitude-argument type. It kills functions that are odd on the circle, and [composing it with `TMD.integrateTransverse`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Average.html#EpsilonEridani.Particles.Parton.GTMD.integrateTransverse_azimuthalAverage) is Lebesgue integration over the disc.

### Roadmap coverage

- **Layer 0 is partial.**
  - 0.1, 0.2 and 0.4 are done. In 0.4, time reversal is proved in its combined space-time-reflection form, for finite-cutoff staples.
  - 0.5 has hermiticity, gauge invariance and space-time reflection for both gluon correlators. Gluon parity is not visible in the supplied material.
  - For 0.3, link paths with reversal exist and are used, but the roadmap's statements about the origin of the staples are not established.
  - 0.6 has not started, and neither have the free-quark and Gaussian examples.
- **Layer 1 is partial.**
  - 1.1 is done.
  - 1.2 is done only for the spin-zero target.
  - Of 1.4, only the reflection signs of the four projections exist.
  - 1.3 and 1.5–1.7 have not started.
- **Layer 2 is partial.** 2.4 is done in general form. Applying it to `F₁₄` waits for that amplitude. 2.1–2.3, 2.5 and 2.6 have not started.
- **Layer 3 is partial.**
  - 3.1, 3.2 and 3.4 hold for an abstract scalar GTMD function.
  - 3.3 has only the transverse-position marginal.
  - 3.5 and 3.6 have not started.
  - 3.7 is an open question by design.
- **Layers 4 and 5 are untouched.**

## The frontier

- **The regularity bundle (0.6).** Integrability and continuity in `ΔT` of the actual correlator are needed before the Layer 3 criterion or the forward reduction can be applied to anything physical.
- **The spin-½ decomposition (1.2–1.4).** This needs the sixteen-amplitude basis with uniqueness, the normalisation of `F₁₄`, and the T-classification obtained by pushing the reflection signs through that basis.
- **Negativity, exhibited (3.5).** Build the first-excited Hermite model and show its Wigner distribution is negative at the origin. Neither this model nor the Gaussian one exists yet.
- **The impact-parameter marginal (3.3).** Prove that the `kT` marginal is non-negative because the `kT`-integrated amplitude is a diagonal matrix element.
- **The two reductions and the commuting square (2.1–2.5).** They wait on the regularity bundle and, for the induced amplitude relations, on Layer 1.
