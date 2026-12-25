<!--epsiloneridani-status:v1 {"roadmap":"QuarkoniaAndExotics","to_sha":"183b7f1ded2c40f87f290370fbc2ed228b1936ee","ts":"2026-12-25T00:38:20+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"four-fermion operators and exhaustiveness (0.3), conditional existence and regulator independence of matching, potential NRQCD, worked examples","state":"partial"},{"id":"Layer 1","remaining":"bound-state spectrum (1.5), tensor-operator sum rule and perturbation of the actual Hamiltonian (1.6), wave function at the origin (1.7)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"angular basis, dispersion relation, sheets and poles, rest of the K-matrix (4.5), ambiguities, barrier factors, cusps, line shapes","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"1027be54523a2855d9d5ab19b23407a1d561a997594ac14efa4dbe0cf0d5ec70","roadmap":"QuarkoniaAndExotics","to_sha":"183b7f1ded2c40f87f290370fbc2ed228b1936ee"}-->
# Status: QuarkoniaAndExotics

This file documents the status of the QuarkoniaAndExotics roadmap up until `183b7f1` (2026-12-25T00:38:20+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 covers the colour, spin and symmetry content of the pair. Two spin-splitting predictions are proved, but there is no bound-state spectrum and no wave function at the origin. Layer 0 has power counting, matching uniqueness, the one-body Lagrangian and the coefficient flow, but no four-fermion operators, no matching existence and no potential NRQCD. Layer 4 has begun with unitarity and the K-matrix. Layers 2, 3 and 5 have not started.

### Named results

- **Parity and charge conjugation from the fields** — a pair in spin channel `S` with orbital parity `(−1)^L` has `P = (−1)^(L+1)` and `C = (−1)^(L+S)`, derived from the transformation of the Pauli fields for pair operators on finitely many positions. ([`map_pairOperator_eq_qqbar`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Quarkonium/NRQCD/ParityChargeConjugation.html#EpsilonEridani.QFT.Quarkonium.DiracField.map_pairOperator_eq_qqbar)).
- **The exotic `J^{PC}` list** — the assignments with `J ≤ 3` that no quark-antiquark pair can reach are exactly `0^{−−}`, `0^{+−}`, `1^{−+}`, `2^{+−}`, `3^{−+}`, decided from the attainability predicate ([`not_qqbarAttainable_and_J_le_three_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Quarkonium/NRQCD/QuantumNumbers.html#EpsilonEridani.QFT.Quarkonium.QuantumNumbers.not_qqbarAttainable_and_J_le_three_iff)).
- **The hyperfine ratio** — when a spin-singlet and a spin-triplet state share an orbital part, their spin-spin expectation values are in the ratio `−3 : 1` ([`inner_tmul_spinSpinOperator_tmul_eq_neg_three_mul`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QuantumMechanics/SpinHalf/SpinSpinOperator.html#EpsilonEridani.QuantumMechanics.SpinHalf.inner_tmul_spinSpinOperator_tmul_eq_neg_three_mul)).
- **Uniqueness of the matching coefficients** — two coefficient assignments that reproduce the same amplitudes through a given degree agree on every retained operator exactly when the matching matrix has full column rank at each degree ([`IsMatching.forall_eqOn_truncation_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Quarkonium/NRQCD/Matching.html#EpsilonEridani.QFT.Quarkonium.PowerCounting.IsMatching.forall_eqOn_truncation_iff)).
- **Unitarity of the K-matrix parametrisation** — for a Hermitian K-matrix and non-negative phase-space factors, the amplitude `K(1 − iρK)⁻¹` has a unitary S-matrix. Conversely, unitarity is equivalent to the amplitude's own K-matrix being Hermitian ([`sMatrix_kMatrixAmplitude_mem_unitaryGroup`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Amplitude/KMatrix.html#EpsilonEridani.QFT.Scattering.Amplitude.sMatrix_kMatrixAmplitude_mem_unitaryGroup), [`sMatrix_mem_unitaryGroup_iff_isHermitian_kMatrixOfAmplitude`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Amplitude/KMatrix.html#EpsilonEridani.QFT.Scattering.Amplitude.sMatrix_mem_unitaryGroup_iff_isHermitian_kMatrixOfAmplitude)).

### Notable definitions and infrastructure

- **The four colour-spin channels** ([`colorSpinProj`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Quarkonium/NRQCD/StateSpace.html#EpsilonEridani.QFT.Quarkonium.colorSpinProj)) are complete orthogonal idempotents on the full state space for any orbital factor. Each carries its colour Casimir and total spin `S(S+1)`, giving Layer 2 its index set.
- **The one-body NRQCD Lagrangian** ([`bilinearLagrangian`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Quarkonium/NRQCD/Bilinear.html#EpsilonEridani.QFT.Quarkonium.bilinearLagrangian)) covers the six one-body terms through velocity order four. The terms are graded by the existing power counting, so the degree-four truncation is an explicit finite list.
- **The coefficient flow** ([`constantRenormalizationGroup`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Renormalization/Group/ConstantGenerator.html#EpsilonEridani.QFT.PerturbationTheory.Renormalization.constantRenormalizationGroup)) evolves coefficients under a constant anomalous-dimension matrix. Its value at any one scale determines it in both directions. When the mixing is triangular, the flow [respects every truncation](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Quarkonium/NRQCD/RenormalizationGroup.html#EpsilonEridani.QFT.Quarkonium.PowerCounting.constantRenormalizationGroup_apply_comp_inclusion).

### Roadmap coverage

**Layer 0** is partial.
- Done: 0.1, 0.2 and 0.5, the last for a scale-independent anomalous-dimension matrix.
- 0.3 has the one-body bilinears through `v⁴`. It lacks the four-fermion operators, the definition of equivalence under graded field redefinitions, and exhaustiveness.
- 0.4 has uniqueness only.
- 0.6 has not started, and of the worked examples only the degree-four finiteness witness exists.

**Layer 1** is partial.
- Done: 1.1 (with an abstract orbital factor), 1.2, 1.3 and 1.4. Parity and charge conjugation are now derived rather than defined.
- 1.6 has the hyperfine ratio, the spin-orbit centre-of-gravity sum rule, and a first-order perturbation bound for finite-dimensional symmetric operators. It lacks the tensor operator and the perturbation theory for the actual Hamiltonian.
- 1.5 and 1.7 have not started.

**Layer 4** is partial.
- 4.2 is done except for the Herglotz property. It includes `Im T⁻¹ = −ρ`, the Argand circle, the unitarity bound and the phase shift modulo `π`.
- 4.5 has unitarity of the K-matrix parametrisation and its inverse. It lacks discreteness of the singular set, the bare-versus-dressed pole computation and the Fredholm formulation.
- 4.1, 4.3, 4.4 and 4.6–4.9 have not started.

**Layers 2, 3 and 5** have not started.

## The frontier

- **Completing spin-dependent corrections (1.6)** — the centre-of-gravity sum rule for the tensor operator, and the `³P_J` triad example built on the spin-orbit values that already exist. Carrying the first-order perturbation bound over to the quarkonium Hamiltonian waits on 1.5.
- **Exotic quantum numbers (5.2)** — the attainability predicate is decidable and now rests on derived `P` and `C`. Defining quantum-number exoticity as its failure is immediate. What remains is flavour exoticity and the two examples showing that the two notions are independent.
- **The Layer 0 examples** — tree-level matching of the electromagnetic current would be the first discharge of the uniqueness theorem. The one-loop octet anomalous dimension can now be solved with the existing flow.
- **The rest of the NRQCD basis (0.3)** — the four-fermion production operators by colour-spin channel, then equivalence under graded field redefinitions, which must exist before exhaustiveness can be stated.
- **The bound-state spectrum (1.5)** — discreteness from a compact resolvent and the variational bound. This needs a self-adjoint radial Hamiltonian, and none exists yet.
