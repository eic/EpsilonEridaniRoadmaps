<!--epsiloneridani-status:v1 {"roadmap":"InfraredStructure","to_sha":"b8eedbe75f5d3256b65627f287f0e51562f57fbb","ts":"2026-12-18T16:48:06+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"region assignments on a graph (0.3), the measure-volume bound (0.4), and the one-loop vertex enumeration example","state":"partial"},{"id":"Layer 1","remaining":"contour-deformation theorem, necessity of the Landau equations, the two forms, Coleman-Norton, pinch surfaces, non-sufficiency examples","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"dce04dff642cb4c260c1c13fd25ee39333eb34d83549d27a7840e7df2b98f60f","roadmap":"InfraredStructure","to_sha":"b8eedbe75f5d3256b65627f287f0e51562f57fbb"}-->
# Status: InfraredStructure

This file documents the status of the InfraredStructure roadmap up until `b8eedbe` (2026-12-18T16:48:06+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 0 (light-cone kinematics, scalings, the denominator expansion and logarithmic remainders) is done; region assignments on a graph and the scaling of the integration measure are still missing. In Layer 1 only the theorem of alternatives has landed. Nothing from Layers 2–7 is in the evidence.

### Named results

- **Gordan's theorem** — for finitely many vectors in a real inner-product space, either some direction has positive inner product with all of them, or a nontrivial nonnegative combination vanishes. This is the alternative through which the Landau equations become necessary for a singularity ([`exists_forall_inner_pos_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/LinearAlgebra/Alternative/Basic.html#EpsilonEridani.exists_forall_inner_pos_iff)).
- **Motzkin's transposition theorem** — the same alternative with the direction confined to a polyhedral cone, needed at boundary points of the integration domain ([`exists_forall_apply_nonneg_and_forall_apply_pos_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/LinearAlgebra/Alternative/Basic.html#EpsilonEridani.exists_forall_apply_nonneg_and_forall_apply_pos_iff)).
- **The mixed-denominator lemma** — for `p` and `k` bounded by given scalings, `(p + k)² - p²` is the eikonal term `2 p⁺ k⁻` up to a remainder of explicit order. That term dominates for soft and ultrasoft `k` and fails to dominate on the Glauber set, which is why the roadmap needs a separate Glauber layer ([`HasScalingLE.isBigO_bilinForm_add_self_sub_bilinForm_self_sub_two_mul_plus_mul_minus`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Denominator.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.HasScalingLE.isBigO_bilinForm_add_self_sub_bilinForm_self_sub_two_mul_plus_mul_minus), [Glauber failure](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Denominator.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.Scaling.not_collinearPlus_plus_add_minus_lt_eikonalRemainderExp_of_mem_glauber)).
- **Disjointness of scalings** — no momentum depending on `lam` has two different exact scalings. This is the general form of the disjointness statement in `TransverseMomentumDistributions` ([`HasScaling.unique`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Scaling.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.HasScaling.unique)).
- **The action of boosts on scalings** — a boost whose factor grows like `lam^(-r)` sends a momentum of scaling `(a, b, c)` to one of scaling `(a - r, b + r, c)`. So a rapidity of `log (1/lam)` turns collinear into soft, while the virtuality exponent and the Glauber set are unchanged ([`hasScaling_boost_iff`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Boost.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.hasScaling_boost_iff), [`virtExp_boost`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Boost.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.Scaling.virtExp_boost)).

### Notable definitions and infrastructure

- **Scalings and the two scaling predicates** ([`Scaling`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Scaling.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.Scaling), [`HasScaling`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Scaling.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.HasScaling)) — exponent triples ordered as a lattice, together with exact-order and upper-bound predicates and an addition law. Every later power-counting statement will take these as its arguments.
- **The eikonal remainder exponent** ([`eikonalRemainderExp`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Denominator.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.Scaling.eikonalRemainderExp)) — one number that decides, for any pair of scalings, whether the eikonal approximation of a denominator is valid. Layers 5 and 6 will consume it.
- **Remainders with logarithms** ([`ApproximatesToOrderLog`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Analysis/Asymptotics/ApproximatesToOrder/Log.html#EpsilonEridani.ApproximatesToOrderLog)) — `O(lam^n |log lam|^m)` remainders. They reduce to the existing pure-power predicate and are closed under sums and logarithmically bounded factors. Coefficients are unique, and the logarithm power is sharp.

### Roadmap coverage

- **Layer 0 is partial.**
  - Done: 0.1 (light-cone decomposition, Doppler action of axis boosts, rapidity as a half-logarithm, the on-shell relation), 0.2 and 0.5.
  - 0.4 has the denominator half but not the measure-volume bound.
  - 0.3 has only the momentum-conservation inequality at a single vertex ([`HasScaling.inf'_erase_le_of_sum_eq_zero`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Scaling.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.HasScaling.inf'_erase_le_of_sum_eq_zero)). No region assignment on a graph exists yet.
  - One README statement was replaced by a different formal one. Under a boost growing like `log (1/lam)`, the Lean development proves that *no* scaling is invariant, including soft and ultrasoft, while every scaling is invariant under a fixed boost.
- **Layer 1 is partial.** Only 1.2's theorem of alternatives has landed. The contour-deformation theorem, the necessity theorem, Coleman–Norton, pinch surfaces and the non-sufficiency examples have not.
- **Layers 2–7 are untouched.**

## The frontier

- **Region assignments on a graph (0.3)** — define assignments of scalings to the lines of a routed graph and their admissibility, then prove necessity, finiteness and decidability. The single-vertex inequality is already there, and the graphs and momentum routings will come from `FeynmanIntegrals` Layer 0. The one-loop vertex enumeration example depends on this step.
- **Measure scaling (0.4)** — prove the volume bound `O(Q^d lam^(a + b + (d - 2) c))` for the region `HasScalingLE (a, b, c)`. This finishes Layer 0.4.
- **One-variable contour deformation (1.1)** — prove analyticity of `∫_γ f(w, z) dw` under a holomorphic deformation, from Mathlib's homotopy form of Cauchy's theorem and differentiation under the integral.
- **Several-variable deformation and the necessity of the Landau equations (1.1–1.2)** — prove the displaced-contour theorem, the partition-of-unity step from local to global, and then necessity as its contrapositive through Gordan's and Motzkin's theorems, which are now ready.
- **The Glauber failure of the soft approximation (6.1)** — the denominator-level obstruction is proved. What remains is turning it into a failure of the soft approximation for an actual graph, which needs Layer 5's approximators.
