<!--epsiloneridani-status:v1 {"roadmap":"ParticleData","to_sha":"3b555487a6eca79067b720447a80c2607f2a6d2f","ts":"2026-12-30T19:28:40-05:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"parity-restricted helicity count, C, G-parity and isospin filters, breakup momentum, channel families and threshold orders, unitarity corollaries","state":"partial"},{"id":"Layer 4","remaining":"resonance parameter table, convention-shift classification of the catalogue, two-body decay modes and their classifications","state":"partial"}],"readme_sha":"af81b0e66f0cb57587ab88178cacd3291b41b8a2f5b0cecfb8fff0136ba98faf","roadmap":"ParticleData","to_sha":"3b555487a6eca79067b720447a80c2607f2a6d2f"}-->
# Status: ParticleData

This file documents the status of the ParticleData roadmap up until `3b55548` (2026-12-30T19:28:40-05:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 to 2 are done: exact measured quantities, the species and catalogue types, and the pinned 2026 edition with its checked properties. Layers 3 and 4 are partial. Partial-wave labels, the parity selection rule and the Breit-Wigner convention shift are in place, while thresholds, channel families, resonance data and decay modes have not begun.

### Named results

- **The pinned 2026 catalogue is well formed** — the join of the mass-and-width file, the quantum-number table and the flavour assignment has 279 entries and satisfies every consistency condition of the catalogue type ([`isWellFormed_catalogue`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/PDG/Edition2026/Catalogue.html#EpsilonEridani.Particles.PDG.Edition2026.isWellFormed_catalogue)).
- **The isospin mass splittings of the 2026 table** — for every pair in a complete multiplet, the quoted intervals either fix the sign of the splitting, as for [the pions](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/PDG/Edition2026/IsospinMultiplets.html#EpsilonEridani.Particles.PDG.Edition2026.filter_massThreeWay_eq_robustlyLess_isospinPairs), or leave it open, as for [the ρ(770)](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/PDG/Edition2026/IsospinMultiplets.html#EpsilonEridani.Particles.PDG.Edition2026.filter_massThreeWay_eq_undetermined_and_value_ne_isospinPairs).
- **The equality of the partial-wave and helicity counts** — for two particles of any spins with `2s₁ + 2s₂ + 2J` even, there are as many partial-wave labels as helicity pairs with `|λ₁ − λ₂| ≤ J` ([`card_labels_eq_card_helicityPairs`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Amplitude/PartialWaveLabel.html#EpsilonEridani.QFT.Scattering.Amplitude.PartialWaveLabel.card_labels_eq_card_helicityPairs)).
- **The exact criterion for the Breit-Wigner convention shift** — whether `Re √(M² − iMΓ) − M` exceeds a bound is equivalent to a polynomial inequality, decidable on rationals ([`lt_conventionShift_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Catalogue/BreitWigner.html#EpsilonEridani.Particles.Catalogue.BreitWigner.lt_conventionShift_iff)).
- **The irrationality of lifetimes** — a nonzero rational width never has a rational lifetime, which is why the catalogue stores widths and derives lifetimes ([`irrational_lifetime_ratCast`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Catalogue/Units.html#EpsilonEridani.Particles.Catalogue.irrational_lifetime_ratCast)).

### Notable definitions and infrastructure

- **Measured quantities.** [`Measured`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Catalogue/Measured/Basic.html#EpsilonEridani.Particles.Catalogue.Measured) holds a value with two half-widths, and its [three-way comparison](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Catalogue/Measured/Robust.html#EpsilonEridani.Particles.Catalogue.Measured.threeWay) returns less, greater or undetermined. Every ordering read off the table takes this form.
- **The mass-and-width format.** A [line parser](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/PDG/MassWidth.html#EpsilonEridani.Particles.PDG.MassWidth.parseLine) that the kernel can evaluate, with a [round-trip theorem](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/PDG/MassWidth.html#EpsilonEridani.Particles.PDG.MassWidth.parseLine_printLine), lets the library carry the [verbatim source lines](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/PDG/Edition2026/MassWidth/Table.html#EpsilonEridani.Particles.PDG.Edition2026.massWidthLines) beside the structured rows and prove that they agree.
- **Allowed waves over a catalogue.** The [general partial-wave label](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Amplitude/PartialWaveLabel.html#EpsilonEridani.QFT.Scattering.Amplitude.PartialWaveLabel) feeds a [parity-allowed wave set](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Particles/Catalogue/AllowedWaves.html#EpsilonEridani.Particles.Catalogue.Table.parityAllowedWaves) for three catalogue keys. It is defined only for massive daughters and known parities, so "undefined" is never confused with "forbidden". Results carry over from a small catalogue to a larger one.

### Roadmap coverage

- **Done: Layers 0, 1 and 2.** Layer 2 includes the format, both pinned tables, the agreement of the three charges, and the exhibited lists for missing entries, spin-decoder exceptions, multiplets and zero widths. No entry has a `J^{PC}` unattainable for a quark-antiquark pair. One departure from the text: a number also gets no entry when the source reports no single spin for it, and these numbers are listed separately. The worked examples of these layers are not established here as named results.
- **Partial: Layer 3.** The general label (3.1) is done. For allowed waves (3.2), parity and identical daughters are treated, but the parity-restricted helicity count and the charge-conjugation, G-parity and isospin filters are missing. Thresholds, channel families and the unitarity corollaries (3.3–3.5) are untouched.
- **Partial: Layer 4.** The table-independent half of 4.2 is done, including the third-order remainder bound and the instance where the leading term misleads. The classification of catalogue entries, the resonance parameters (4.1) and the decay modes (4.3) are untouched.

## The frontier

- **The triangle function and breakup momentum (3.3).** The factorisation, monotonicity and phase-space bounds are pure kinematics and need no table. Everything later in Layer 3 waits on them.
- **The remaining selection rules (3.2).** What remains is the closed-form count of parity-independent helicity pairs, and the charge-conjugation, G-parity and isospin filters. The labels and the parity filter they build on are in place.
- **Resonance parameters as data (4.1).** This needs a third pinned table of Breit-Wigner and pole parameters, then the partition of entries by whether the two masses, and the two widths, are robustly distinct.
- **The convention-shift classification (4.2).** The criterion and both monotonicities are proved, so what remains is the corner computation on each entry with a Breit-Wigner mass and width. Its input is the table of 4.1.
- **Channel families and unitarity (3.4–3.5).** These need the open sets, the robust threshold order, and positive phase-space factors for every allowed mass assignment. They depend on 3.3, as does the comparison of the `χ_c1(3872)` mass with its nearest open-charm threshold. The decay modes of 4.3 also need the thresholds, along with a fourth pinned table.
