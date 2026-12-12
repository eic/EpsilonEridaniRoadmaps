<!--epsiloneridani-status:v1 {"roadmap":"EventGeneration","to_sha":"75f6311ebea5b045f6cc2ced920a1d762aae06a5","ts":"2026-12-12T08:08:51-05:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"full restricted-group invariance, n-body measure and factorisation, RAMBO, variate space, configurations, DIS phase space, observables","state":"partial"},{"id":"Layer 1","remaining":"geometric trial count, effective sample size and negative weights, multi-channel, CLT, empirical measure, hard-process sampler","state":"partial"},{"id":"Layer 2","remaining":"Poisson emission process, the veto chain's law, the pure-jump shower process, termination","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"9d41873aef8a87e50118469f6d023afe2bd0ccd4cdb569c8cfbf94849c48e165","roadmap":"EventGeneration","to_sha":"75f6311ebea5b045f6cc2ced920a1d762aae06a5"}-->
# Status: EventGeneration

This file documents the status of the EventGeneration roadmap up until `75f6311` (2026-12-12T08:08:51-05:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the core of Layer 1 is proved: inverse transform, acceptance–rejection, importance sampling and the strong law for the estimator. Layer 2 has the Sudakov emission law with its sampler and the Fubini identification, but not the veto chain. Layer 0 has only the one-body phase-space measure, and Layers 3 to 6 have not begun.

### Named results

- **The law of acceptance–rejection** — for any bound c, the accepted variate follows the normalised clipped target min(f, cg). It is f exactly when f ≤ cg almost everywhere, so a bound that is too small biases the sample without any visible sign ([`AcceptReject.acceptedLaw_eq_smul_withDensity_min`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Probability/AcceptReject.html#EpsilonEridani.AcceptReject.acceptedLaw_eq_smul_withDensity_min)).
- **Optimality of importance sampling** — the proposal |f|/∫|f| gives the weight the smallest variance among admissible proposals, attaining (∫|f|)² − (∫f)², and a version for observables comes with it ([`ImportanceSampling.variance_weight_optimalProposal_le_variance_weight`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Probability/ImportanceSampling.html#EpsilonEridani.ImportanceSampling.variance_weight_optimalProposal_le_variance_weight)).
- **The inverse-transform method** — a quantile function of F, applied to a uniform variate on [0, 1], has the law whose distribution function is F ([`IsQuantileFunction.hasLaw`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Probability/InverseTransform.html#EpsilonEridani.IsQuantileFunction.hasLaw)).
- **The scale sampler draws from the Sudakov emission law** — for a positive kernel with an invertible primitive Γ, u ↦ Γ⁻¹(Γ(T) + log u) has density K(t)·Δ(t, T) below T. This is the real-valued specification of the generator's `nextScale` ([`QFT.Shower.hasLaw_emissionLaw_of_hasDerivAt`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Shower/EmissionScale.html#EpsilonEridani.QFT.Shower.hasLaw_emissionLaw_of_hasDerivAt)).
- **The Fubini identification** — the Lebesgue integral of f(p₀)⋯f(pₙ₋₁) over the ordered region of ℝⁿ equals the iterated `orderedProdIntegral`, and so equals (∫f)ⁿ/n!. This closes one of the two gaps the Sudakov module names ([`OrderedSimplex.setIntegral_orderedRegion_eq_orderedProdIntegral`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/OrderedSimplexIntegral.html#EpsilonEridani.OrderedSimplex.setIntegral_orderedRegion_eq_orderedProdIntegral)).

### Notable definitions and infrastructure

- **The Sudakov emission law** ([`QFT.Shower.emissionLaw`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Shower/EmissionScale.html#EpsilonEridani.QFT.Shower.emissionLaw)) — the measure with density K(t) times the Sudakov factor below the hard scale. Its distribution function is the Sudakov factor, and it is a probability measure when the integrated kernel diverges. The veto-chain theorem will be stated as a claim about this law.
- **The one-body phase-space measure** ([`PhaseSpace.oneBodyMeasure`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/Scattering/Kinematics/PhaseSpace.html#EpsilonEridani.QFT.Scattering.Kinematics.PhaseSpace.oneBodyMeasure)) — the measure d^dp/(2E) on spatial momenta. It is preserved by axis boosts and rotations, massless case included, and the induced map on the mass shell composes correctly for orthochronous transformations.
- **The acceptance–rejection trial law** ([`AcceptReject.trialLaw`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Probability/AcceptReject.html#EpsilonEridani.AcceptReject.trialLaw)) — a proposal together with an independent uniform variate, as one product measure. Acceptance is an event in it, which makes the acceptance probability ∫⁻ min(f, cg)/c a measure-theoretic statement.

### Roadmap coverage

**Layer 1 is partial.** The inverse transform and its scale-sampling instance are done, but the kernel-randomisation form is not. Acceptance–rejection's law, acceptance probability, failure mode and worked examples are done, but the geometric trial count is not. Importance sampling has unbiasedness, variance and the optimum, but not the effective sample size, the negative-weight price or multi-channel sampling. The estimator is unbiased and satisfies the strong law, but there is no central limit theorem and no weighted empirical measure, and the hard-process sampler (1.5) is untouched. **Layer 2 is partial.** The emission law is done in distribution-function form only, with no Poisson process behind it, and the Fubini identification (2.3) is done. The veto chain (2.2), the pure-jump process (2.4) and termination (2.5) are untouched. **Layer 0 is partial.** Only the one-body measure of 0.3 has landed, with invariance under boosts and rotations but not yet assembled for the whole restricted group. **Layers 3, 4, 5 and 6 are untouched.**

## The frontier

- **The veto algorithm's law (2.2)** — prove that the accepted scale of the veto chain has law `emissionLaw K T` for every overestimate G ≥ K. The scale sampler, the Fubini identification and the existing `vetoSeries_eq_exp_neg` are all in place. What remains is to build the chain as an Ionescu-Tulcea trajectory and the first acceptance as a stopping time.
- **The Sudakov factor as a survival probability (2.1)** — build the inhomogeneous Poisson process on (−∞, T] and show that its first emission scale has the emission law.
- **Full Lorentz invariance and the n-body measure (0.3)** — extend one-body invariance from axis boosts and rotations to the restricted Lorentz group through the boost–rotation decomposition. Then define dΦₙ on the momentum-conservation hyperplane, prove the two-body formula, and go on toward RAMBO flatness.
- **The rest of Layer 1** — the geometric number of trials in acceptance–rejection, the effective sample size and the exact (1 − 2ε)² negative-weight price, multi-channel unbiasedness, and the central limit theorem for the cross-section estimator.
- **The hard-process sampler (1.5)** — this needs the deep-inelastic phase space and Jacobian of Layer 0.4, which have not been started.
