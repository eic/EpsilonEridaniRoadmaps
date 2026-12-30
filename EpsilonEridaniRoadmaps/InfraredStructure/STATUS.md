<!--epsiloneridani-status:v1 {"roadmap":"InfraredStructure","to_sha":"96d4b8198217b53c4cd79024c28cb5c80c4e2c8a","ts":"2026-12-30T15:08:21+00:00"}-->
<!--epsiloneridani-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the one-loop massless vertex example: enumerating its admissible region assignments","state":"partial"},{"id":"Layer 1","remaining":"deformation and necessity beyond boxes, the two Feynman-integral forms, Coleman-Norton, pinch surfaces, non-sufficiency examples","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"dce04dff642cb4c260c1c13fd25ee39333eb34d83549d27a7840e7df2b98f60f","roadmap":"InfraredStructure","to_sha":"96d4b8198217b53c4cd79024c28cb5c80c4e2c8a"}-->
# Status: InfraredStructure

This file documents the status of the InfraredStructure roadmap up until `96d4b81` (2026-12-30T15:08:21+00:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/eic/EpsilonEridaniProgress for what that means.

## Where this roadmap stands

**At a glance.** The general theory of Layer 0 (light-cone kinematics, scalings and momentum regions) is in place, with one worked example missing. In Layer 1 the Landau equations are proved necessary for a singularity on box domains, but they have not yet been applied to a Feynman integral. Layers 2–7 have not begun.

### Named results

- **Necessity of the Landau equations on a box** — if a regulated integral over a real box has no analytic boundary value at a point, then nonnegative, nontrivial multipliers solve the Landau equations somewhere on the box, boundary faces included ([`exists_landau_multipliers_of_no_analytic_box_limit`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Analysis/ContourDeformation/Landau.html#EpsilonEridani.ContourDeformation.exists_landau_multipliers_of_no_analytic_box_limit)).
- **The deformation theorem on a box** — if a face-tangent vector field increases every denominator where it vanishes, the integral of a numerator over powers of the denominators has an analytic boundary value as the regulator is removed ([`exists_analyticAt_and_eventually_tendsto_box_integral_div_prod_pow`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Analysis/ContourDeformation/BoundaryValue.html#EpsilonEridani.ContourDeformation.exists_analyticAt_and_eventually_tendsto_box_integral_div_prod_pow)).
- **Analyticity under contour deformation in one variable** — a contour integral is analytic in its parameter at a point if the path can be deformed, endpoints fixed, to one that avoids the singularities there ([`analyticAt_curveIntegral_of_pathHomotopy`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Analysis/ContourDeformation/OneVariable.html#EpsilonEridani.ContourDeformation.analyticAt_curveIntegral_of_pathHomotopy)).
- **The mixed-denominator lemma** — for `p` and `k` bounded by given scalings, `(p + k)² - p²` is the eikonal term `2 p⁺ k⁻` up to a remainder of explicit order. For collinear `p` the eikonal term dominates when `k` is soft or ultrasoft and [fails to on the Glauber set](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Denominator.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.Scaling.not_collinearPlus_plus_add_minus_lt_eikonalRemainderExp_of_mem_glauber), hence Layer 6 ([`HasScalingLE.isBigO_bilinForm_add_self_sub_bilinForm_self_sub_two_mul_plus_mul_minus`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Denominator.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.HasScalingLE.isBigO_bilinForm_add_self_sub_bilinForm_self_sub_two_mul_plus_mul_minus)).
- **The volume of a momentum region** — in `d` dimensions the region with exponents `(a, b, c)` has volume of exact order `lam^(a + b + (d - 2) c)` ([`isTheta_measureReal_scalingRegion_minkowski`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Measure.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.isTheta_measureReal_scalingRegion_minkowski)).

### Notable definitions and infrastructure

- **Scalings** ([`Scaling`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Scaling.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.Scaling), [`HasScaling`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Scaling.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.HasScaling)) — exponent triples saying how the light-cone components of a momentum shrink, the language of later power counting.
- **Admissible region assignments** ([`RegionAssignment.IsAdmissible`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/QFT/PerturbationTheory/Infrared/Regions/Assignment.html#EpsilonEridani.QFT.PerturbationTheory.Infrared.RegionAssignment.IsAdmissible)) — a scaling for every line of a graph, compatible with momentum conservation at each vertex. Layer 2 will attach one of these to each reduced graph.
- **Admissible directions** ([`admissibleDirections`](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Analysis/ContourDeformation/VectorField.html#EpsilonEridani.admissibleDirections)) — the directions in which a contour can escape the vanishing denominators at a point. One exists [exactly when the Landau equations have no solution there](https://eic.github.io/EpsilonEridani/docs/EpsilonEridani/Mathematics/Analysis/ContourDeformation/VectorField.html#EpsilonEridani.admissibleDirections_nonempty_iff), the step supplied by the Gordan and Motzkin theorems of the alternative.

### Roadmap coverage

- **Layer 0 is partial, lacking only an example.**
  - Items 0.1–0.5 are done. For 0.3 this includes necessity, finiteness and decidability of admissibility, and recovery of all line scalings from an adapted loop basis.
  - The enumeration of admissible assignments for the one-loop massless vertex has not landed.
  - One README claim was corrected: no scaling, even soft or ultrasoft, is invariant under a boost whose rapidity grows like `log (1/lam)`, while every scaling is invariant under a fixed boost.
- **Layer 1 is partial.**
  - In 1.1 the one-variable theorem is done, and so is the local-to-global construction of vector fields on polyhedra. The several-variable theorem is proved for boxes, not for general compact domains with piecewise-smooth boundary.
  - In 1.2 the theorems of the alternative are done, and necessity holds for boxes.
  - Items 1.3–1.6 (the two forms, Coleman–Norton, pinch surfaces, non-sufficiency) and the worked examples have not landed.
- **Layers 2–7 are untouched.**

## The frontier

- **The one-loop vertex enumeration (Layer 0)** — list the admissible assignments with values in the five named scalings, and each line's virtuality.
- **The Coleman–Norton theorem (1.4)** — define the momentum-form equations and identify their physical solutions with classical spacetime pictures. The proof is linear algebra over the cycle space, which `FeynmanIntegrals` already supplies.
- **Deformation beyond boxes (1.1–1.2)** — extend the deformation and necessity theorems to other domains, first the simplex of Feynman parameters, which the parametric form in 1.3 needs. Only the vector fields exist there so far.
- **Equivalence of the parametric and momentum forms (1.3)** — match first-type solutions of the two sets of equations. This waits on the completion-of-the-square identity for the second Symanzik polynomial, still open in `FeynmanIntegrals`.
- **Reduced graphs (2.1)** — define the hard, jet and soft labelling of lines and its region assignment.
