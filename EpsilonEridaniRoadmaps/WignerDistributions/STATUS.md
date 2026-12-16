<!--epsiloneridani-status:v1 {"roadmap":"WignerDistributions","to_sha":"d3933d8168eae35079d524c24ecfcdb87d34ee9d","ts":"2026-12-15T13:27:10+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"link-path datum with reversal (0.3), quark and gluon correlators with hermiticity, parity, T (0.4-0.5), regularity bundle (0.6), Gaussian model","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Jacobian identity of 2.4, both reductions, collinear corner, commuting square, kernel characterisation","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"1047de250c6002e2fd1bc5cd57eb5ac90bcfbc2c73f4d601dbc6788e0712d7a4","roadmap":"WignerDistributions","to_sha":"d3933d8168eae35079d524c24ecfcdb87d34ee9d"}-->
# Status: WignerDistributions

This file documents the status of the WignerDistributions roadmap up until `d3933d8` (2026-12-15T13:27:10+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Two parts of Layer 0 are in place: the light-front frame with its transverse boosts, and the GTMD kinematic variables with their physical domain. The azimuthal average of Layer 2 has also landed. No correlator, GTMD amplitude, Wigner transform or orbital-angular-momentum object exists yet, so Layers 1 and 3–5 have not begun.

### Named results

- **Realisability of GTMD kinematics**: a value `(x, ξ, kT, ΔT)` comes from a parton momentum and two on-shell hadrons of mass `M` with positive plus momenta exactly when `|ξ| < 1` ([`exists_ofMomenta_eq_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Kinematics.html#EpsilonEridani.Particles.Parton.GTMD.Kinematics.exists_ofMomenta_eq_iff)).
- **The minimal-momentum-transfer bound**: the momentum transfer `t = −(4ξ²M² + ΔT²)/(1 − ξ²)` is defined from the variables. For on-shell momenta it is proved equal to the invariant `(p' − p)²` ([`tMom_ofMomenta_eq_minkowskiProduct_sub_self`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Kinematics.html#EpsilonEridani.Particles.Parton.GTMD.Kinematics.tMom_ofMomenta_eq_minkowskiProduct_sub_self)). It satisfies `t ≤ t₀(ξ)`, with equality exactly when `ΔT = 0` ([`tMom_eq_tZero_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Kinematics.html#EpsilonEridani.Particles.Parton.GTMD.Kinematics.tMom_eq_tZero_iff)).
- **Boost invariance of the orbital weight**: the oriented area between two relative transverse momenta is unchanged by light-front transverse boosts and by rotations of the transverse plane. This is what will make `(bT × kT)_z` a legitimate weight in Layer 4 ([`areaForm_relativeTransverse_transverseBoost`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Relativity/Tensors/RealTensor/Vector/LightFront.html#EpsilonEridani.LightFront.areaForm_relativeTransverse_transverseBoost)).
- **Boost invariance of the GTMD variables**: the kinematics read off from four-momenta do not change under transverse boosts, provided the average hadron momentum has non-zero plus component ([`ofMomenta_transverseBoost`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Kinematics.html#EpsilonEridani.Particles.Parton.GTMD.Kinematics.ofMomenta_transverseBoost)).
- **The azimuthal average forgets odd structure**: averaging a vector-argument TMD over the circle kills anything odd in the transverse momentum on that circle. This is the general mechanism by which the magnitude-argument TMD type cannot see `F₁₄` ([`azimuthalAverage_eq_zero_of_odd_on_circle`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Average.html#EpsilonEridani.Particles.Parton.GTMD.azimuthalAverage_eq_zero_of_odd_on_circle)).

### Notable definitions and infrastructure

- **The GTMD kinematics** ([`GTMD.Kinematics`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Kinematics.html#EpsilonEridani.Particles.Parton.GTMD.Kinematics)) uses the roadmap's argument order. Its physical domain is a separate predicate, tied to the existing GPD physical region by [`isPhysical_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Kinematics.html#EpsilonEridani.Particles.Parton.GTMD.Kinematics.isPhysical_iff), and the subsets `ξ = 0` and `ΔT = 0` have names. The skewness and `t` are proved to agree with those of the GPD off-forward kinematics, so the later reduction to GPDs starts from shared variables. The domain uses `|ξ| < 1`, not the README's `|ξ| ≤ 1`, and realisability is the justification.
- **Transverse boosts and relative transverse momentum** ([`transverseBoost`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Relativity/Tensors/RealTensor/Vector/LightFront.html#EpsilonEridani.LightFront.transverseBoost), [`relativeTransverse`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Relativity/Tensors/RealTensor/Vector/LightFront.html#Lorentz.Vector.relativeTransverse)) form a Galilean group that fixes `p⁺`. Exactly one boost reaches the frame of a given hadron momentum, which is what makes transverse position a good variable.
- **The azimuthal average** ([`azimuthalAverage`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Average.html#EpsilonEridani.Particles.Parton.GTMD.azimuthalAverage)) maps two-vector-argument TMDs into the existing magnitude-argument type. It carries the split physical and analytic assumptions across to the full TMD assumption bundle ([`tmdAssumptions_azimuthalAverage`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/GTMD/Average.html#EpsilonEridani.Particles.Parton.GTMD.tmdAssumptions_azimuthalAverage)).

### Roadmap coverage

**Layer 0 is partial.**

- 0.1 (the light-front frame and the invariance of the area form) and 0.2 (the kinematics) are done.
- For 0.3, explicit U(1) gauge links of separable abelian potentials were added. This material does not establish the roadmap's own link-path datum with its reversal involution.
- 0.4–0.6 (the quark and gluon correlators and their regularity bundle) have not started, and neither have the Layer 0 examples.

**Layer 2 is partial.** Two of the three items in 2.4 hold in general form: the average yields a TMD density satisfying the assumption bundle, and odd functions average to zero. Still missing are the Jacobian identity with `TMD.integrateTransverse`, both reductions, the collinear corner, the commuting square and the kernel characterisation.

**Layers 1, 3, 4 and 5 have not started.**

## The frontier

- **The quark correlator (0.4).** Define the helicity-matrix-valued off-forward correlator on the new kinematics, taking an explicit link path. Then prove hermiticity, parity and time reversal for it. All of Layer 1 waits on this. The roadmap suggests doing the scalar target first.
- **The link path as data (0.3).** Fix the inductive type with the two staples and the straight line, together with its reversal involution. It may be possible to reuse the existing TMD gauge-link material, but this report cannot confirm that.
- **The Jacobian half of 2.4.** Show that averaging and then applying `TMD.integrateTransverse` equals Lebesgue integration over the transverse plane, so that the hand-written `2π k_T` is exactly the circle measure.
- **The regularity bundle (0.6).** This must include continuity in `ΔT` at `ΔT = 0`, without which `TauCeti.bochner`, and with it all of Layer 3, is unavailable.
- **The Gaussian light-front model.** The acceptance examples of Layers 1–4 are meant to be discharged in this model, so it should be built in Layer 0 as soon as the correlator exists.
