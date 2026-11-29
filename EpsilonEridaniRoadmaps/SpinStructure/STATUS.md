<!--epsiloneridani-status:v1 {"roadmap":"SpinStructure","to_sha":"69125f1ef4d4ed9332d911e1a9cb6e1deeecdb5a","ts":"2026-11-29T03:01:33+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2 uniqueness of the g1/g2 tensor basis and IsG1G2Decomposition; 0.3 cross sections and A1/A2 relations; 0.4 positivity bounds","state":"partial"},{"id":"Layer 1","remaining":"1.2 parton-model g1 and densities; 1.3 flavour-mixing block bound; 1.4 chiral-odd transversity; 1.5 gluon transversity statement and evolution","state":"partial"},{"id":"Layer 2","remaining":"weighted moments; Bjorken correction series and measurement bridge; Burkhardt-Cottingham from dispersion; charge inverse problem","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"bc94d4cc38bc2ea0d6d960a098632832b90aa6b267f423ff8e98cdbbc39f8038","roadmap":"SpinStructure","to_sha":"69125f1ef4d4ed9332d911e1a9cb6e1deeecdb5a"}-->
# Status: SpinStructure

This file documents the status of the SpinStructure roadmap up until `69125f1` (2026-11-29T03:01:33+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** The first three layers have each begun. Polarised kinematics (0.1), the complex spin-density matrix (1.1), the axial-charge change of basis (2.1) and the charge-basis forms of the Bjorken and Ellis–Jaffe sum rules (2.2–2.3) are in. The tensor decomposition, the asymmetries, the parton-model `g₁`, the Burkhardt–Cottingham derivation and everything in Layers 3 and 4 have not begun.

### Named results

- **The Bjorken sum rule in the charge basis** — given the leading-twist decomposition for the proton and its isospin conjugate, the existing Bjorken sum rule holds exactly when the isovector charge `a₃` equals `|g_A/g_V|` at every scale ([`bjorkenSumRule_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/AxialCharges.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.bjorkenSumRule_iff)). `a₃` is still an input, not something derived.
- **The Ellis–Jaffe violation as strange polarisation** — if the measured `Γ₁ᵖ` differs from the Ellis–Jaffe value, then `Δs ≠ 0`, and a value below it forces `Δs < 0` ([`deltaS_ne_zero_of_firstMomentG1_ne`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/AxialCharges.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.deltaS_ne_zero_of_firstMomentG1_ne)). The hypothesis `Δs = 0` is shown to be the same as `a₀ = a₈`.
- **The axial-charge change of basis** — the charge-weighted flavour sum `½ Σ e_q² Δq` equals `(1/12) a₃ + (1/36) a₈ + (1/9) a₀`, and the proton-minus-neutron difference is `a₃/6` ([`partonFirstMomentG1_eq_axialCharges`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/AxialCharges.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.HelicityCharges.partonFirstMomentG1_eq_axialCharges)).
- **The Soffer bound for complex helicity amplitudes** — `2‖h₁‖ ≤ f₁ + Δq` at fixed `(x, Q²)`, from positive semidefiniteness alone and using neither parity nor time reversal ([`soffer_bound`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/PDF/SpinDensityC.html#EpsilonEridani.Particles.Parton.PDF.SpinDensityC.soffer_bound)). An explicit rank-one matrix saturates it.
- **Real spin densities are the time-reversal-invariant ones** — taking the real part and coercing back are inverse bijections between time-reversal-invariant complex matrices and the existing real `SpinDensity` ([`timeReversalInvariantEquiv`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/PDF/SpinDensityC.html#EpsilonEridani.Particles.Parton.PDF.SpinDensityC.timeReversalInvariantEquiv)). A matrix with imaginary transversity shows that the inclusion is proper.

### Notable definitions and infrastructure

- **Helicity-amplitude matrix** ([`SpinDensityC`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Parton/PDF/SpinDensityC.html#EpsilonEridani.Particles.Parton.PDF.SpinDensityC)) — the complex matrix that the T-odd entries and the twist-three work of Layer 3 require. It comes with parity and time-reversal predicates as explicit hypotheses.
- **Helicity charges** ([`HelicityCharges`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/AxialCharges.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.HelicityCharges)) — `Δu`, `Δd` and `Δs` as functions of `Q²`, carried as data together with the axial charges, isospin conjugation and a flavour-universal shift. Only `a₀` sees that shift, which is the first step toward the "no gluon in the non-singlet" statement.
- **Polarised kinematics** ([`PolarizedKinematics`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/DIS/Polarized/Kinematics.html#EpsilonEridani.QFT.Scattering.DIS.Polarized.PolarizedKinematics)) — the spin four-vector carried as data, with explicit longitudinal and transverse configurations. It also defines the target-mass factor `γ²`, proved positive on the physical region and vanishing in the Bjorken limit.

### Roadmap coverage

Layer 0 is partial. Polarised kinematics (0.1) is done. The uniqueness of the `g₁`, `g₂` tensor basis (0.2), the cross sections and asymmetries (0.3) and the positivity bounds (0.4) are untouched.

Layer 1 is partial. The complex matrix (1.1) is done, with the parity analogues, the norm form of the entrywise bound and the non-time-reversal-invariant example. Of 1.5, only the spin-half/spin-one helicity-counting lemma is in. Still missing are the helicity densities and the parton-model `g₁` as a structure function (1.2), the flavour-mixing block bound (1.3), chiral-oddness, the one-sided Soffer forms and the normalisation conversions (1.4), and the evolution statements.

Layer 2 is partial. 2.1 has the charges and the change of basis, but not yet the weighted moments `Γ_n` or the moment-compatibility lemmas. 2.3 is essentially done. 2.2 lacks the abstract correction series and the measurement bridge, and 2.4 and 2.5 are untouched.

Layers 3 and 4 are untouched.

## The frontier

- **The parton-model `g₁` (1.2)** — define `Δq̄`, `Δg` and `ΔΣ` over a flavour `Fintype`, and prove that a `StructureFunctions` `g₁` equals the charge-weighted density sum and satisfies `Polarized.Assumptions`. The charge-level first moment exists, but no theorem yet connects it to a structure function.
- **The `g₁`, `g₂` tensor basis and the asymmetries (0.2–0.4)** — the two-dimensionality theorem, `IsG1G2Decomposition`, and the relations between `A₁`/`A₂` and `g₁`/`g₂`. The `γ` facts these need are already in place. The cross sections need `σ_T` and `R` from `InclusiveStructureFunctions`.
- **Finishing the sum rules (2.2, 2.4, 2.5)** — the Bjorken correction as named-coefficient data, the bridge to truncated measured moments, the Burkhardt–Cottingham sum rule from a dispersion relation with its three hypotheses explicit, and the one-dimensional kernel of the charge inverse problem.
- **Transversity structure (1.3–1.5)** — the block positivity bound for flavour combinations, chiral-oddness against the Weyl modules, and turning the existing helicity-counting lemma into the statement that a spin-half target has no gluon transversity.
- **Layers 3 and 4** — twist three and the spin decompositions. Layer 4 first needs the nucleon matrix-element interface and the gauge-link interface that the roadmap says must be built here.
