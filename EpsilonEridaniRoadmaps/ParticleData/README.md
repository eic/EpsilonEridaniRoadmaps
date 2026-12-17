# Roadmap: particle data tables as pinned, checked inputs to amplitude analysis

The measured properties of the known particles, held in the library as a finite table that
theorems can take as an argument: masses, widths, quantum numbers, resonance parameters and
two-body decay modes from one named edition of the *Review of Particle Physics*, together with the
arithmetic that turns such a table into the inputs of a partial-wave analysis — which channels
exist, in which order they open, which partial waves each admits, and which of a resonance's
quoted numbers are pole parameters.

What distinguishes this area from every other in the collection is that its primary object is not
derived. A mass is a number someone measured, and no proof in this library will ever establish it.
The roadmap is therefore organised around one question asked at every step: *what kind of
statement about a measured number can be a theorem?* There are exactly three kinds, and the
roadmap builds each.

- **A statement about the table.** A pinned edition is a finite list of exact decimal numbers. "In
  the 2026 table the nominal mass of this entry exceeds the sum of the nominal masses of those two"
  is a decidable proposition about rationals, proved by computation. It is true for ever, because
  it names its edition.
- **A statement about every value the table allows.** Each entry carries an interval, and "for
  every assignment of masses inside the quoted intervals, this channel opens below that one" is
  again decidable — a comparison of interval endpoints — and is the form in which a table can
  responsibly feed a theorem about real numbers. The roadmap calls such a statement *robust*.
- **A conditional theorem that the table discharges.** The amplitude theory of this collection is
  stated for arbitrary positive phase-space factors and arbitrary real symmetric K-matrices. The
  table supplies a specific channel family whose masses satisfy those hypotheses, so the general
  theorem acquires an instance that names real particles.

What is *not* a theorem, and is never stated as one, is that a quoted interval contains the true
value with some probability. The table's uncertainties are carried as interval half-widths with an
explicit multiplier, and no coverage claim is attached to them.

The final application is the particle-side bookkeeping of a partial-wave analysis, derived instead
of typed in. For a parent state and a pair of daughters taken from the table, the roadmap computes
the finite set of partial waves that angular momentum, parity, charge conjugation, isospin and
particle identity allow; it computes the threshold of every two-body channel, the order in which a
family of channels opens, and whether that order survives the quoted uncertainties; it hands the
resulting phase-space factors to the unitarity and K-matrix theorems that already exist; and it
keeps the Breit-Wigner parameters of a resonance apart from its pole parameters, with the theorem
that bounds how far apart two conventions for the former can be. None of this is an amplitude
analysis. It is what an amplitude analysis assumes before it begins, and at present every one of
these inputs enters `EpsilonEridani` as a hand-typed literal.

## Scope

Included:

- Exact decimal quantities with uncertainties: a value and an asymmetric pair of half-widths in
  `ℚ`, the interval they span at a stated multiplier, limits as a distinct kind of datum, and the
  propagation of intervals through the monotone operations the later layers use.
- The quantum-number record of a particle species: spin in doubled units, parity, charge
  conjugation, G-parity and isospin where each is defined, electric charge, baryon number and the
  flavour quantum numbers; its well-formedness predicate; the antiparticle involution; and the
  projection onto the existing `J^{PC}` record for self-conjugate mesons.
- The catalogue: a finite keyed family of species records with measured mass and width, the
  predicates that say a catalogue is internally consistent, and their decidability.
- The unit bridge from a catalogue's GeV to Physlib's dimensionful energy, and the lifetime of a
  state as a real-valued function of its width.
- The Particle Data Group's Monte Carlo particle numbering scheme as a decoder from an integer to
  partial quantum numbers, and the agreement between what the number encodes and what the
  catalogue lists.
- The Particle Data Group's fixed-column mass-and-width file format as a specified object: a row
  type, a printer, a parser, and their round-trip theorem, all over exact decimals.
- One pinned edition of the tables as Lean data, with the verbatim source lines carried alongside
  the structured rows and their agreement proved.
- Two-body channels built from catalogue entries: the general partial-wave label for constituents
  of arbitrary spin, the finite set of waves allowed in a transition, its emptiness as the
  statement that a transition is forbidden, and the count of independent couplings.
- Channel thresholds, the two-body breakup momentum, the set of channels open at a given energy,
  and the threshold order of a channel family in both its nominal and its robust form.
- The discharge, for a channel family drawn from the pinned catalogue, of the positivity
  hypotheses of the existing unitarity and K-matrix theorems.
- Resonance parameters as data: Breit-Wigner mass and width and pole position as separate fields
  that never coerce into one another, the classification of the pinned table's entries by whether
  the two agree, and the theorem bounding the difference between the two Breit-Wigner conventions
  in common use.
- Two-body decay modes with branching fractions: partial widths as interval products, conservation
  of the additive quantum numbers mode by mode, and the classification of listed modes by whether
  they are kinematically open at the nominal masses.

Not included. The partial-wave projection, unitarity, analyticity, the sheet structure, the
definition of a resonance as a pole, the K-matrix, barrier factors, cusps and line shapes are
Layer 4 of `QuarkoniaAndExotics`; this roadmap consumes that layer and supplies the channel
families and numbers it is silent about, and it defines no amplitude. The partial-wave expansion
of a wave function, spherical Bessel functions, Legendre polynomials and the two-nucleon channel
label are `LightNuclei`'s; this roadmap generalises the label to constituents of arbitrary spin
and uses nothing else from it. The two-body phase-space *measure* is Layer 0.3 of
`EventGeneration`. The attainability of a `J^{PC}` assignment by a quark-antiquark pair and the
notion of an exotic assignment are `QuarkoniaAndExotics` Layers 1.4 and 5.2; this roadmap applies
those predicates to catalogue entries and does not restate them. The electroweak parameters, their
tree-level relations and the weak mixing angle are `ElectroweakAndBSM`'s. Angular distributions,
Wigner rotation functions and the helicity formalism belong to no roadmap in the collection, and
this roadmap does not build them: it never integrates over an angle. Statistical statements about
measurements — likelihoods, coverage, averaging, scale factors as estimators, the combination of
correlated results — belong to the proposed `StatisticalInference` roadmap, which is not in the
collection; this roadmap carries uncertainties as data and gives them no probabilistic meaning.
States that are not flavour eigenstates are not catalogue entries: the neutral-kaon mass
eigenstates have no strangeness, the record of Layer 1 has no value to give them, and a channel
containing a neutral kaon is stated through the flavour eigenstates. Partial-wave data proper —
phase shifts, inelasticities and amplitude solutions as functions of
energy — are not published in the *Review of Particle Physics* and are not part of this roadmap.
The agreement between the `Float` constants of `EpsilonEridani.Generator` and the catalogue's
rationals is part of the specification–implementation boundary of `EventGeneration` Layer 6.
Network access is not part of this roadmap either: no declaration, tactic or build step contacts
a server.

This area owns no subsection of the Yellow Report's Chapter 7 — like `CollinearEvolution` and
`EventGeneration`, it is machinery the measurements are interpreted with rather than a
measurement. The subsection whose content it touches, 7.4.6 on spectroscopy, is owned by
`QuarkoniaAndExotics` and stays there.

The edition-independent material belongs under `EpsilonEridani/Particles/Catalogue/`. The formats
and the pinned edition belong under `EpsilonEridani/Particles/PDG/`, with the edition's tables in
`EpsilonEridani/Particles/PDG/Edition2026/`. The channel material is amplitude-side and
channel-agnostic in the same sense as `QuarkoniaAndExotics` Layer 4, and belongs beside it under
`EpsilonEridani/QFT/Scattering/Amplitude/`, with the breakup momentum under
`EpsilonEridani/QFT/Scattering/Kinematics/`.

## Conventions and coordination with upstream

1. **A table is a value, never an assumption.** A catalogue is an ordinary term. It is never an
   axiom, never a typeclass instance, and never a `Prop`-valued field. A theorem that depends on
   measured numbers either takes a catalogue as an argument, with the properties it needs as
   hypotheses, or names the pinned edition in its statement. The trap: a "physical constant"
   introduced as an instance, after which every theorem silently depends on a measurement.

2. **Every table-dependent statement names its edition.** The pinned edition is the 2026 *Review
   of Particle Physics*, and declarations about it live in a namespace that says so. Exactly one
   edition is present in the library at a time; moving to a later edition replaces the tables and
   re-establishes every edition-specific statement in the same change. The trap: a theorem proved
   against one edition and read as a statement about nature, or about the next edition.

3. **Numbers are exact decimals.** Every tabulated number is a rational, obtained from the decimal
   string the source prints, and it is cast to `ℝ` only at the point of use. No `Float` appears
   in any data declaration or any statement, and no real literal stands in for a tabulated value.
   The trap: a value parsed through binary floating point, which is not the number the table
   prints and makes equality with the source unprovable.

4. **An uncertainty is an interval half-width with an explicit multiplier, and nothing more.** A
   measured quantity spans the interval `[value − k·errMinus, value + k·errPlus]` for a multiplier
   `k : ℚ` that is an argument of every statement using it. The roadmap attaches no confidence
   level and no distribution to that interval. The trap: "within errors" with an unstated `k`, or
   an interval statement read as a probability.

5. **Asymmetric errors stay asymmetric, and limits are not measurements.** The two half-widths are
   separate fields. An upper limit, a lower limit and an allowed range are constructors of a
   separate type and have no central value; the confidence level the source attaches to a limit is
   stored and never interpreted. The trap: symmetrising, or treating the number in "`< 3 × 10⁻⁸`"
   as a value with zero uncertainty.

6. **One unit: GeV, with `ħ = c = 1`.** Every mass and width in a catalogue is a rational number
   of GeV. A lifetime is not stored; it is derived from a width, and that derivation involves
   Planck's constant in electron-volt seconds, which is irrational, so it is a real-valued
   definition and never rational arithmetic. The bridge to Physlib's dimensionful energy is one
   stated map built on `DimEnergy.electronVolt`. The trap: MeV in one module and GeV in another,
   which is the present state of the library.

7. **Spins are in doubled units.** A spin is stored as the natural number `2J`, matching the
   `TriangleRule` of `LightNuclei` Layer 0.5, so that half-integer spins need no second type and
   the triangle condition is that predicate unchanged. The trap: a field named `J` that is an
   integer in one record and twice a half-integer in another.

8. **A quantum number that is not defined is absent, not defaulted.** Charge conjugation is
   defined only for a species that is its own antiparticle, G-parity only for a non-strange
   isospin multiplet, and so on. Each such field is an `Option`. The trap: a charged state given
   `C = +1` because the record needed a value, after which a selection rule is "proved" for it.

9. **Charge states are separate entries, and a multiplet is a relation between them.** The source
   tabulates one mass per charge state where the masses are measured separately. The catalogue
   keeps them as distinct entries, and "these entries form an isospin multiplet" is a predicate
   on a set of entries, not a merging of them. The trap: a single "pion mass".

10. **Entries are keyed by the Monte Carlo particle number.** The key of a catalogue entry is the
    integer of the Monte Carlo numbering scheme, the same integer that
    `EpsilonEridani.HepMC3.GenParticle.pdg` carries. An antiparticle is addressed by the negated
    key and is not a separate entry. The Particle Data Group identifier of an entry is recorded as
    provenance and is never inspected by a definition or a proof.

11. **Names are documentation.** This is Convention 4 of `QuarkoniaAndExotics`, adopted without
    change: a discovery name appears once, in the catalogue entry, as a field no theorem reads.
    The catalogue is the dictionary that convention asks for. The trap: a theorem about
    "`ψ(3770)`" that is really about a mass and a `J^{PC}`.

12. **Breit-Wigner parameters and pole parameters are different quantities.** This is Convention
    10 of `QuarkoniaAndExotics`. A catalogue entry has separate fields for the two, there is no
    function from one to the other, and any theorem relating them carries the hypotheses under
    which it holds. The trap: a single "mass" field filled from whichever number the source
    happened to print first.

13. **Nominal and robust statements are different statements, and each says which it is.** A
    nominal statement is about central values. A robust statement is quantified over every value
    in the intervals at a stated multiplier. A declaration's name and docstring say which it is,
    and a nominal statement is never used where a real-valued theorem needs a hypothesis about
    the true value. The trap: a threshold ordering established on central values and then used
    as if the ordering were known.

14. **The source text is carried with the data.** Every structured row of the pinned tables sits
    beside the verbatim line of the source it was read from, and the agreement between the two is
    a theorem proved by computation in the kernel. The trap: a transcribed table whose fidelity
    nothing checks.

## Existing upstream material used by the roadmap

Everything under this heading exists at the revisions this repository pins. Material that other
roadmaps supply, and that is newer than those revisions, is under the next heading and is cited
there as a dependency on a roadmap target, not as upstream material.

From EpsilonEridani:

- `EpsilonEridani.HepMC3.Basic` — `GenParticle.pdg`, the integer this roadmap's key is.
- `EpsilonEridani.Generator.Config` and `EpsilonEridani.Generator.Splitting` — the electron,
  proton and `Z` masses as `Float` literals in GeV. These are existing uses of tabulated values;
  their agreement with the catalogue is `EventGeneration` Layer 6, as the scope statement says.

From Physlib:

- `Physlib.Units.WithDim.Energy` — `DimEnergy` and `DimEnergy.electronVolt`, the target of the
  unit bridge of Convention 6.

From Mathlib: `Mathlib.Order.Interval.Basic` for `NonemptyInterval`, which is the interval type of
Layer 0, and `Mathlib.Algebra.Order.Interval.Basic` for its arithmetic; `Rat` and its ordered
field structure for every tabulated number; `Mathlib.Data.List.AList` for the catalogue, which is
an association list keyed by an integer; `Finset` for channel families and sets of partial-wave
labels, and `Sym2` for the unordered pair of daughters of a two-body channel or decay mode;
`Mathlib.Analysis.Real.Pi.Irrational` for the irrationality of the lifetime conversion;
`Mathlib.Algebra.Ring.Parity` and `ℤˣ` for signs, in the shape the existing `QuantumNumbers`
record already uses; `Mathlib.Analysis.SpecialFunctions.Sqrt` and
`Mathlib.Analysis.SpecialFunctions.Pow.Complex` for the breakup momentum and the pole of the
relativistic Breit-Wigner form.

From TauCeti: nothing. The material is finite arithmetic and elementary real analysis; no TauCeti
module is cited, and that is a statement about the mathematics and not an oversight.

## Targets of other roadmaps this roadmap builds on

None of the following is upstream material at the pinned revisions. Each is a target of another
roadmap in the collection, cited as a dependency; the declaration names are those under which
`EpsilonEridani` realises the target, given so that a contributor can find it.

- `QuarkoniaAndExotics` Layer 1.4 — the `J^{PC}` record `QuantumNumbers` for an integer-spin,
  self-conjugate state, the attainability predicate `QuantumNumbers.QqbarAttainable` and its
  decision procedure. Layer 1 projects a catalogue entry onto this record where the projection is
  defined, and applies the predicate; it introduces no second `J^{PC}` type.
- `QuarkoniaAndExotics` Layer 4.2 — `phaseSpaceMatrix`, `sMatrix`, and the unitarity theorems
  `sMatrix_mem_unitaryGroup_iff` and its inverse forms, all stated for a family `ρ : n → ℝ` of
  positive phase-space factors over a finite channel index `n`. Layer 3 supplies such families.
- `QuarkoniaAndExotics` Layer 4.5 — `kMatrixAmplitude` and
  `sMatrix_kMatrixAmplitude_mem_unitaryGroup`, stated for nonnegative phase-space factors.
- `LightNuclei` Convention 7 and Layer 0.5 — the two-nucleon partial-wave label `ChannelLabel`,
  its parity and the Pauli predicate, and the triangle rule in doubled units, `TriangleRule`.
  Layer 3 generalises the label to constituents of arbitrary spin, re-expresses the two-nucleon
  label as the instance with two spin-`1/2` constituents, in place, and states every coupling
  condition through that predicate.
- `EventGeneration` Layer 0.3 — the invariant one-body measure. Used only to fix the
  normalisation in which the two-body phase-space factor of Layer 3 is quoted.
- `MesonStructure` Layer 1 — `PseudoscalarMeson` and the entries `piPlus` and `kPlus`, whose
  masses are real literals in MeV, and the light-quark masses its isospin statements quote in
  prose. Each is brought onto the catalogue as an ordinary refactor once the corresponding entry
  exists.

Genuine absences, and what the roadmap does instead:

- ⚠ **There is no decimal or fixed-precision number type upstream that remembers its printed
  form.** Mathlib's `Rat` forgets trailing zeros and the exponent a source used. Layer 0 therefore
  separates the two concerns: the mathematical value is a `Rat`, and the format layer carries a
  mantissa and a decimal exponent whose value is that `Rat`.
- ⚠ **There is no notion of a measured quantity upstream.** Physlib's units attach a dimension to
  a real number and say nothing about uncertainty. Layer 0 builds the measured quantity on
  `NonemptyInterval ℚ` and does not introduce a private interval type.
- ⚠ **There is no particle catalogue anywhere upstream.** Physlib's `Particles` tree contains the
  Standard Model representations and the quark-mixing matrix as algebraic objects, and no hadron.
  Layer 1 builds the species record.
- ⚠ **The triangle rule and the Clebsch-Gordan coefficients are absent from Physlib at the pinned
  revision.** The roadmap therefore takes the triangle rule from the `LightNuclei` target named
  above and cites no Physlib module for it. The coefficients themselves are not used: Layer 3
  states its wave count as a count of labels.
- ⚠ **There is no two-body kinematics for unequal masses in `EpsilonEridani`.** The triangle
  (Källén) function and the breakup momentum are absent. Layer 3 builds them, with their basic
  theory, as kinematics that later roadmaps may use.
- ⚠ **There is no helicity formalism upstream and none in the collection.** Layer 3 therefore
  states its wave count as a count of labels and of helicity pairs, and does not construct
  helicity amplitudes.

## Layer 0: measured quantities

References: Particle Data Group, *Review of Particle Physics* (2026), Introduction, sections on
the treatment of errors and on limits; E. R. Cohen and B. N. Taylor for the convention that a
quoted uncertainty is a half-width.

### 0.1 Decimal quantities

Define a decimal as an integer mantissa and an integer decimal exponent, with its value in `ℚ`.
Two decimals with the same value and different printed forms are different terms and have equal
values; the equivalence is the kernel of the value map, and it is decidable. Prove that the value
map is a surjection onto the rationals whose denominators divide a power of ten, that it is
multiplicative and additive on aligned exponents, and that the canonical form with no trailing
zero in the mantissa is unique.

### 0.2 Measured quantities and their intervals

Define a measured quantity as a value and two nonnegative half-widths in `ℚ`. Define its interval
at multiplier `k ≥ 0` as a `NonemptyInterval ℚ`, and its real interval as the corresponding
`Set.Icc` in `ℝ`. Prove: the interval is monotone in `k`; at `k = 0` it is the point; the value
lies in every interval; a symmetric quantity's interval is centred. Define the limit type of
Convention 5 — upper limit, lower limit, allowed range — as a separate inductive type with the
set of reals each constructor denotes.

```lean
/-- A quantity with a central value and asymmetric uncertainty half-widths. -/
structure Measured where
  value : ℚ
  errPlus : ℚ
  errMinus : ℚ
  errPlus_nonneg : 0 ≤ errPlus
  errMinus_nonneg : 0 ≤ errMinus

/-- The interval spanned at multiplier `k`. -/
def Measured.interval (x : Measured) (k : ℚ) (hk : 0 ≤ k) : NonemptyInterval ℚ := sorry
```

### 0.3 Robust statements

For a predicate `P` on `ℝ` and a measured quantity `x`, the robust form of `P` at multiplier `k`
is `∀ t ∈ x.realInterval k, P t`, and likewise for predicates of several quantities. Prove the
reductions that make robust statements decidable in the cases the roadmap uses:

- robust strict and weak order between two quantities is a comparison of endpoints;
- robust order between a quantity and a finite sum of quantities is a comparison of the endpoint
  with the sum of endpoints;
- for a predicate monotone in each argument, the robust form is equivalent to the predicate at one
  named corner of the box.

Define the three-way comparison of two measured quantities at multiplier `k`: robustly less,
robustly greater, or undetermined. Prove that the three cases are exclusive and exhaustive, that
the comparison is decidable, and that the undetermined case is exactly a nonempty intersection of
the two intervals. This trichotomy is the form in which every later layer reports an ordering.

### 0.4 Interval propagation

Prove the image of an interval, or a box of intervals, under each operation the later layers
apply to tabulated numbers: sum, difference, product of nonnegative quantities, square, and
quotient by a quantity whose interval excludes zero. Each is an equality of sets for the real
intervals, stated with Mathlib's interval arithmetic where it applies, and an inclusion is never
substituted for an equality where the equality holds. State and prove the one exception that
matters: for an expression in which a quantity appears twice, the image of the box is in general
a proper subset of the interval obtained by composing the single-operation rules, with an explicit
example. This is the dependency problem, and recording it as a theorem is what stops a later
contributor from treating composed bounds as sharp.

### Examples

- Two decimals with the same value and different printed forms, and their canonical form.
- A measured quantity with unequal half-widths, its intervals at `k = 1` and `k = 3`, and the
  containment between them.
- Three measured quantities `a`, `b`, `c` for which `a < b + c` holds nominally and is
  undetermined at `k = 1`.
- The dependency example of 0.4.

### Dependencies

Mathlib only.

## Layer 1: quantum numbers, species, and the catalogue

References: Particle Data Group, *Review of Particle Physics* (2026), the reviews "Quark model",
"Naming scheme for hadrons" and "Monte Carlo particle numbering scheme".

### 1.1 The quantum-number record

Define the record of Convention 7 and 8: doubled spin; parity, charge conjugation and G-parity as
`Option`-valued signs in `ℤˣ`; doubled isospin as an `Option`-valued natural number; and the
additive quantum numbers — electric charge and baryon number in thirds as integers, and lepton
number, strangeness, charm, bottomness and topness as integers. Define the well-formedness
predicate, which collects the conditions under which the `Option`-valued fields may be present,
and prove that it is decidable:

- charge conjugation is present only if every additive quantum number vanishes;
- G-parity is present only if strangeness, charm, bottomness, topness and baryon number vanish and
  isospin is present;
- where charge conjugation, G-parity and isospin are all present, the doubled isospin is even and
  `G = C · (−1)^I`;
- spin and fermion number are compatible: the doubled spin is odd exactly when three times the
  baryon number plus the lepton number is odd.

Define the Gell-Mann–Nishijima relation as a predicate relating the charge of a hadronic charge
state, the third component of its isospin, and its flavour quantum numbers, and prove that within
an isospin multiplet of doubled isospin `2I` it admits exactly `2I + 1` charge states, with
consecutive charges.

### 1.2 Antiparticles

Define the antiparticle map on records: it negates every additive quantum number, preserves spin,
isospin, G-parity and charge conjugation where present, and multiplies the parity by `−1` exactly
when the doubled spin is odd. Prove that it is an involution, that it preserves well-formedness,
and that among well-formed records its fixed points are exactly those in which every additive
quantum number vanishes; exhibit an ill-formed record with vanishing additive quantum numbers that
is not a fixed point, so that the hypothesis is seen to be needed. A species is self-conjugate
when its record is a fixed point.

### 1.3 Projection onto the `J^{PC}` record

Define the partial map from a record to the `QuantumNumbers` record of `QuarkoniaAndExotics` Layer
1.4, defined exactly when the doubled spin is even and parity and charge conjugation are both
present. Prove that it is injective on the fields it reads, and transport `QqbarAttainable` along
it, so that "this catalogue entry has `J^{PC}` not attainable by a quark-antiquark pair" is a
decidable proposition about the entry.

### 1.4 Species and catalogues

A species is a quantum-number record; a mass, which is a measured quantity or absent; a width,
which is a measured quantity, a limit or absent; a name; and a provenance identifier. A catalogue
is a finite map from Monte Carlo particle numbers to species, realised as Mathlib's `AList` so
that lookup computes. Define, and prove decidable:

- well-formedness of a catalogue — every record well formed, every mass interval at `k = 1`
  inside the nonnegative rationals, no key zero, and no key the negative of a key. Zero is its
  own negative, so a species stored at key zero would be returned as its own antiparticle; the
  numbering scheme assigns zero to no particle;
- the lookup of an antiparticle through the negated key and the antiparticle map of 1.2, with the
  theorem that it is an involution on the keys it is defined on and preserves mass and width;
- the isospin-multiplet relation of Convention 9 between a set of entries: equal spin, parity,
  isospin and flavour content, and charges exhausting the `2I + 1` values of 1.1.

Prove that restriction of a well-formed catalogue to a subset of keys is well formed, and that
every definition in Layers 3 and 4 that takes a catalogue is monotone under restriction in the
sense appropriate to it. This is what lets a theorem be proved for a small channel family and
reused inside the full table.

### 1.5 The Monte Carlo numbering scheme

Define the *flavour assignment* of the numbering scheme: the partial map from a key to the
additive quantum numbers of 1.1 — charge and baryon number in thirds, lepton number, strangeness,
charm, bottomness and topness. It is defined on exactly the following keys:

- the quark codes 1 to 6: baryon number one third, charge `−1/3` or `2/3`, and for the four heavy
  flavours a flavour quantum number of magnitude one carrying the sign of the quark's charge —
  strangeness `−1`, charm `+1`, bottomness `−1`, topness `+1`;
- the lepton codes 11 to 16: lepton number one, and charge `−1` for the odd codes and zero for
  the even ones;
- the gauge and Higgs boson codes 21 to 25: every additive quantum number zero, except the charge
  `+1` of code 24;
- the ordinary meson and baryon codes: the sum of the quark values over the quark content the
  flavour digits denote, with the scheme's sign convention fixing which of a conjugate pair is the
  positive code;
- the negative of any of these: the negated values.

It is undefined on every other key, and on the codes 130 and 310 of the neutral-kaon mass
eigenstates. Their flavour digits denote a quark content of which the state is not an eigenstate:
strangeness is not defined for them, the record of 1.1 has no value to hold, and none is
supplied. Define also the decoder of the doubled spin through the last digit of a meson or baryon
code. Prove:

- the flavour assignment commutes with negation of the key, in agreement with the antiparticle
  map of 1.2;
- the spin and fermion-number compatibility of 1.1 holds on every key where both the flavour
  assignment and the spin decoder are defined, and for the quark and lepton codes with doubled
  spin one;
- the domain of the flavour assignment is decidable.

The flavour assignment is the only source of baryon number, lepton number and the four flavour
quantum numbers in this roadmap. No table lists them and no contributor types them: the pinned
catalogue of Layer 2 takes them from the key. The scheme has further documented special cases.
The roadmap does not enumerate them in advance: Layer 2 proves, for the pinned table, exactly
which entries agree with the spin decoder and which do not.

### 1.6 Units and lifetimes

Define the map from a rational number of GeV to Physlib's `DimEnergy` as that number of
`10⁹ · DimEnergy.electronVolt`, and prove it injective. This is the only place a catalogue number
acquires a dimension, and every statement elsewhere in the roadmap is about the rational.

Define the reduced Planck constant in GeV seconds from the exact values the International System
assigns to the Planck constant and the elementary charge, `ħ = h / (2π e)`, and prove that it is
irrational. Define the mean lifetime of a state of positive width `Γ` as `ħ / Γ`. Prove that it
is strictly antitone in the width, that the image of a width interval excluding zero is the
interval between the images of its endpoints taken in the opposite order, and that a nonzero
rational width never has a rational lifetime. The last statement is why Convention 6 stores the
width and derives the lifetime: a table of rational lifetimes and a table of rational widths
cannot both be exact.

### Examples

- The record of a charged pion, well formed with charge conjugation absent; the same record with
  `C = +1` inserted, proved ill formed.
- The antiparticle of a spin-`1/2` baryon record, with the parity flip, and the involution.
- A record with `J^{PC} = 1^{−+}`, projected by 1.3 and proved not attainable through the existing
  `QuantumNumbers.not_qqbarAttainable_one_neg_one_one`.
- A three-entry catalogue forming an isospin triplet with two distinct masses, and the multiplet
  predicate discharged.
- The decoder applied to the key of the proton and to the key of a vector meson, recovering spin
  and flavour content.
- A width interval and the lifetime interval it maps to, with the endpoints exchanged.

### Dependencies

Layer 0. From Physlib: `DimEnergy.electronVolt`. From `QuarkoniaAndExotics`: Layer 1.4 for the
`J^{PC}` record and the attainability predicate, which are consumed and not modified.

## Layer 2: the published formats and the pinned edition

References: Particle Data Group, *Review of Particle Physics* (2026); the file
`mass_width_2026.txt` and its header; the documentation of the Particle Data Group's programmatic
interface and database schema.

### 2.1 The mass-and-width file format

The Particle Data Group publishes masses, widths and Monte Carlo numbers as a text file of
fixed-width lines, each holding up to four Monte Carlo numbers for the charge states of one mass
entry, a mass with its two errors, a width with its two errors, and a name with its charges, at
column positions stated in the file's header. Define the row type of this format, with every
number a decimal in the sense of 0.1, and define a printer and a parser between rows and lines.
The parser is written by structural recursion on the characters of a line, so that the kernel can
evaluate it. Prove:

- the round trip: parsing the printed form of a row returns that row, for every row whose fields
  fit their column widths, with the fitting condition stated explicitly;
- the printed line has exactly the length the header states, and each field occupies exactly its
  stated columns;
- a line beginning with the comment character parses to no row;
- a blank mass or width field parses to an absent value and never to zero.

This is the same division of labour as `EpsilonEridani.HepMC3`: the format is a specified object
with a theorem about it, separate from the content it carries. Unlike that module it never
touches `Float`, because the format's numbers are decimal strings.

### 2.2 From rows to catalogue entries

Define the map from a row to the catalogue entries it denotes: one entry for each Monte Carlo
number on the line on which the flavour assignment of 1.5 is defined, each with the line's mass
and width and the charge its column position assigns. A number on which the flavour assignment
is undefined is given no entry, because its record could not be completed without inventing a
value. Prove that the charges assigned to a line's entries are distinct, and that the entries of
distinct lines have distinct keys under a stated decidable condition on the file.

### 2.3 The pinned tables

The 2026 mass-and-width file is carried in the library twice: as the list of its verbatim data
lines, and as the list of rows. The first is the source and the second is what definitions use.
Prove, by kernel computation, that parsing the first gives the second. The lines are split across
modules so that each such proof covers a bounded number of lines and each module stays within the
library's file-length limit. The module documentation records the file name, the edition, the
generation date printed in the file's header, the SHA-256 digest of the published file, and the
attribution its licence requires.

The quantum numbers of Layer 1 are not in that file. They are carried in a second table, keyed by
Monte Carlo number, whose source is the particle table of the 2026 database file
`pdg-2026.0.sqlite` restricted to the keys of the mass-and-width file: for each key, the spin,
parity, charge conjugation, G-parity, isospin and charge as the database prints them. The verbatim
printed strings are carried beside the structured records, and the map from strings to records is
a parser with the same kernel-checked agreement as above. A quantum number the database leaves
empty parses to an absent field; a string the parser does not recognise fails the proof and is
never mapped to a default.

The six remaining fields of the record — baryon number, lepton number, strangeness, charm,
bottomness and topness — are in neither table. They are the values of the flavour assignment of
1.5 at the key, and nothing else: no column is read for them and no literal is written.

The pinned catalogue is the join of the two tables with the flavour assignment. It is a single
definition, in the edition's
namespace, of the type Layer 1 defines.

### 2.4 Checked properties of the pinned catalogue

Each of the following is a theorem about the pinned catalogue, proved by computation:

- it is well formed in the sense of 1.4;
- the three charges of every entry agree: the one the database lists, the one the name column of
  the mass-and-width file assigns, and the one the flavour assignment of 1.5 derives from the key;
- the Monte Carlo numbers of the mass-and-width file that are given no entry, because the flavour
  assignment is undefined on them, exhibited as a finite list;
- the set of entries on which the spin decoder of 1.5 and the listed spin agree, and the
  complementary set, both exhibited explicitly — so that the scheme's special cases are a derived
  finite list and not folklore;
- the set of entries whose `J^{PC}` is not attainable by a quark-antiquark pair, exhibited;
- for every isospin multiplet the table lists in full, the multiplet predicate of 1.4, and the
  three-way comparison of 0.3 between the masses of its members at `k = 1`, so that the table's
  statement about each isospin mass splitting — resolved or not — is a theorem;
- every width that is present is nonnegative, and the entries with zero tabulated width are
  exactly an exhibited list.

### Examples

- One line of the file for a meson with a single charge state and one for a line with three,
  printed, parsed, and mapped to entries.
- A line with a blank width, parsed to an absent value.
- The proton's entry: its key, its record, its mass as a rational number of GeV with its interval,
  and its well-formedness.
- The charged and neutral `ρ(770)` as distinct entries with distinct masses, and the multiplet
  predicate for the triplet.

### Dependencies

Layers 0 and 1.

## Layer 3: two-body channels from a catalogue

References: M. Jacob and G. C. Wick, *Ann. Phys.* 7 (1959) 404; S. U. Chung, *Spin formalisms*,
CERN 71-8; J. D. Richman, *An experimenter's guide to the helicity formalism*, CALT-68-1148;
E. Byckling and K. Kajantie, *Particle Kinematics*, Wiley (1973); Particle Data Group, review
"Kinematics".

### 3.1 The general partial-wave label

Generalise the two-nucleon `ChannelLabel` of `LightNuclei` Layer 0.5 to two constituents of
arbitrary doubled spins `2s₁` and `2s₂`: a label is a doubled channel spin `2S`, an orbital
angular momentum `L` and a doubled total angular momentum `2J`, subject to `TriangleRule (2s₁)
(2s₂) (2S)` and `TriangleRule (2S) (2L) (2J)`. Prove that for fixed constituent spins and fixed
`J` the set of labels is finite, exhibit it as a `Finset`, and prove its cardinality: it is the
sum over the admissible `S` of `2·min(S, J) + 1`. Prove that, when `2s₁ + 2s₂ + 2J` is even, this
number equals the number of pairs of helicities `(λ₁, λ₂)`, with `|λᵢ| ≤ sᵢ` in integer steps,
satisfying `|λ₁ − λ₂| ≤ J`. The hypothesis is needed: when `2s₁ + 2s₂ + 2J` is odd no `S`
satisfies both triangle rules and the label set is empty, while the helicity pairs are not — two
spin-zero constituents and `J = 1/2` give no label and the pair `(0, 0)`. Re-express the
two-nucleon `ChannelLabel` as the case `2s₁ = 2s₂ = 1`, and move the theorems of that module that
do not use the restriction to the general label.

### 3.2 The waves a transition allows

For a parent record and two daughter records, define the set of labels allowed in the transition
parent → daughters under an interaction that conserves parity: those of 3.1 with the parent's
spin as `J` whose orbital angular momentum satisfies `P_parent = P₁ · P₂ · (−1)^L`. The definition
requires all three parities to be present; where one is absent the set is not defined, and no
default is supplied. Prove:

- the set is a decidable finite set, computed by a terminating search bounded by
  `L ≤ J + s₁ + s₂`;
- all its members have orbital angular momenta of the same parity, so consecutive allowed `L`
  differ by two;
- when `2s₁ + 2s₂ + 2J` is even, its cardinality equals the number of helicity pairs of 3.1 that
  are independent under the parity relation between `(λ₁, λ₂)` and `(−λ₁, −λ₂)`, with the count
  stated in closed form in the two cases distinguished by the sign `P_parent · P₁ · P₂ · (−1)^(J −
  s₁ − s₂)`;
- **identical daughters.** When the two daughters are the same species, only labels with `L + S`
  of the parity fixed by their statistics survive: `L + S` even for bosons and for fermions alike
  once the exchange sign of the spin coupling is included. State the rule through the exchange
  sign in the manner of `ChannelLabel.exchangeSign`, and prove that for two identical spin-zero
  daughters it reduces to `L` even;
- **charge conjugation and G-parity.** Where the parent and the two-daughter state carry a
  defined charge conjugation or G-parity, the further conditions these impose, as decidable
  filters, with the charge conjugation of a particle-antiparticle pair in a label given by
  `(−1)^(L+S)`;
- **isospin.** The triangle rule on the three doubled isospins, as a filter of the same kind.

A transition is *forbidden by* a named set of conservation laws when the allowed set under those
laws is empty. Prove that a spin-zero state of negative parity has no allowed wave into two
spin-zero states of negative parity, for any `L`, and that a vector state has none into two
identical spin-zero states. The labels of 3.1 describe massive constituents, each with its full
set of `2s + 1` spin projections; a massless constituent is outside the definition, and no
statement of this layer is applied to one. A catalogue entry is *massive* when its mass is
present and its interval at `k = 1` lies in the positive rationals, which is decidable. The wave
set of a channel or a decay mode over a catalogue is defined only where both constituents are
massive and the three parities are present; elsewhere it is undefined, which is a different
outcome from empty, and no transition is called forbidden on the strength of it.

### 3.3 Thresholds and the breakup momentum

Define the triangle function `λ(x, y, z) = x² + y² + z² − 2xy − 2yz − 2zx` and prove its
symmetry, its factorisation `λ(s, m₁², m₂²) = (s − (m₁ + m₂)²)(s − (m₁ − m₂)²)`, its sign in each
of the three regions the two roots delimit, and its reduction in the equal-mass and massless
cases. Define the breakup momentum `q(s) = √λ(s, m₁², m₂²) / (2√s)` for `s` at or above
threshold and prove: it vanishes exactly at threshold; it is strictly increasing in `s` above
threshold; it is strictly decreasing in each mass at fixed `s`; and the energies
`√(m₁² + q²) + √(m₂² + q²)` sum to `√s`. Define the two-body phase-space factor `ρ(s) = 2q/√s` in
the normalisation in which it tends to one at high energy, prove it is positive above threshold,
zero at threshold, at most one, and equal to one only when both masses vanish, and state its
relation to the mass of the two-body
phase-space measure.

For a channel whose constituents are catalogue entries, define the nominal threshold as the sum
of the nominal masses and the threshold as a measured quantity through the interval sum of 0.4.

### 3.4 Channel families, the open set, and the threshold order

A channel family over a catalogue is a finite indexed set of unordered pairs of keys, each a
`Sym2 ℤ`. Define the
set of channels open at an energy, nominally and robustly; prove that each is monotone in the
energy, that the robustly open set is contained in the nominally open set, and that the two
differ only on channels whose threshold interval contains the energy. Define the nominal threshold
order of a family as a linear preorder on its index, and the robust threshold order through the
three-way comparison of 0.3. Prove that the robust order is a strict partial order, that it is
contained in the nominal one, and that it is linear exactly when no two threshold intervals meet.
A pair of channels left undetermined is reported as such; the trichotomy of 0.3 is the result
type.

### 3.5 Discharging the hypotheses of the amplitude theory

For a channel family over a catalogue and an energy at which every channel of the family is
robustly open, prove that the family of phase-space factors `ρ : n → ℝ` built from *any* masses
in the catalogue's intervals satisfies `∀ i, 0 < ρ i`. This is the hypothesis of
`sMatrix_mem_unitaryGroup_iff` and its inverse forms, and of
`sMatrix_kMatrixAmplitude_mem_unitaryGroup`, the theorems of `QuarkoniaAndExotics` Layers 4.2 and
4.5; state the resulting corollaries for the family. They
say that a real symmetric K-matrix on the channels of the family yields a unitary S-matrix at
that energy, for every mass assignment the table allows. Prove the companion statement at an
energy where some channels are robustly closed: restricting the family to its robustly open
channels gives positive factors on the restricted index, and the restriction is the family the
amplitude theorems apply to.

State the sheet count as an instance: a family with `n` channels has the `2^n` sheets of
`QuarkoniaAndExotics` Layer 4.4, and the threshold order of 3.4 is the order in which the
branch points are met along the real axis.

### Examples

- The label set for a spin-one parent and two spin-zero daughters: one label, `L = 1`.
- The label set for a spin-two parent of positive parity and two vector daughters, enumerated,
  with the count checked against the helicity count.
- A pseudoscalar parent and two pseudoscalar daughters: the allowed set under parity conservation
  is empty.
- From the pinned catalogue: the allowed waves of the entry for `ρ(770)⁰` into a charged-pion
  pair, with the identical-particle filter proved not to apply and the charge-conjugation filter
  proved to hold.
- From the pinned catalogue: a three-channel family of two-meson channels with a common set of
  conserved quantum numbers, its nominal threshold order, its robust threshold order at `k = 1`,
  and the corollary of 3.5 at an energy above the highest.
- From the pinned catalogue: the three-way comparison, at `k = 1`, between the mass of the entry
  for `χ_c1(3872)` and the threshold of the neutral open-charm channel nearest to it, with
  whichever of the three outcomes the computation returns stated as the theorem.

### Dependencies

Layers 0, 1 and 2. From `QuarkoniaAndExotics`: Layer 4.2 and 4.5 for the theorems whose hypotheses
3.5 discharges, and Layer 4.4 for the sheet count. From `LightNuclei`: Convention 7 and Layer 0.5
for the label this layer generalises. From `EventGeneration`: Layer 0.3 for the two-body
phase-space measure whose mass 3.3 relates `ρ` to.

## Layer 4: resonance parameters and decay modes

References: Particle Data Group, *Review of Particle Physics* (2026), the review "Resonances" and
the notes on pole positions in the baryon and meson listings; A. Bohm and Y. Sato, *Phys. Rev.* D71
(2005) 085018, and S. Willenbrock and G. Valencia, *Phys. Lett.* B259 (1991) 373, for the relation
between Breit-Wigner conventions.

### 4.1 Resonance parameters as data

Extend the species of 1.4 with resonance parameters in the sense of Convention 12: a pair of
measured quantities for the Breit-Wigner mass and width, and a pair for the real part and minus
twice the imaginary part of the pole position in `√s`, each pair present or absent as a whole. The
pinned edition's values are the summary values of the 2026 database file for the properties its
listings designate as Breit-Wigner and as pole parameters, carried in a third table with the same
source-beside-data discipline as 2.3. Where the source quotes an estimate as a range with a
central value, the endpoints of the range are the endpoints of the interval at `k = 1`. Define,
for an entry with both pairs present, the three-way comparison of 0.3 between the Breit-Wigner
mass and the pole mass and between the Breit-Wigner width and the pole width. Prove, for the
pinned catalogue, the exhibited partition of the entries with both pairs into those for which the
two masses are robustly distinct at `k = 1` and those for which they are undetermined, and
likewise for the widths. Each member of the first part is a catalogue-level witness that
Convention 12 is not pedantry.

### 4.2 Two Breit-Wigner conventions

A Breit-Wigner mass `M` and width `Γ` are quoted against a denominator that is either
`M − √s − iΓ/2` or `M² − s − iMΓ`. Their poles in `√s` are `M − iΓ/2` and `√(M² − iMΓ)` on the
branch with positive real part. Prove:

- the second pole has real part strictly greater than `M` and imaginary part strictly between
  `−Γ/2` and zero, for `M, Γ > 0`;
- the *convention shift* `δ(M, Γ) = Re √(M² − iMΓ) − M` is compared with a nonnegative number
  exactly and without approximating a square root: for `M > 0` and `u ≥ 0`, `δ(M, Γ) > u` if and
  only if `(2(M + u)² − M²)² < M²(M² + Γ²)`, a polynomial inequality that is decidable on
  rationals;
- `δ` is strictly increasing in `Γ`, and strictly decreasing in `M` on `Γ ≤ M`;
- `δ(M, Γ) < Γ²/(8M)` for `Γ > 0`: the leading term is a strict upper bound of the shift;
- the expansion `√(M² − iMΓ) = M − iΓ/2 + Γ²/(8M) + R`, with an explicit bound on `|R|` by a
  constant multiple of `Γ³/M²`, valid for `Γ ≤ M`, as a statement about the two complex numbers.

This layer defines no amplitude: the single-channel Breit-Wigner form and its pole are
`QuarkoniaAndExotics` Layer 4.9, and the statements here are about the two complex numbers. Then
classify the pinned catalogue. For an entry with a Breit-Wigner mass and width, let `u` be the
larger of the two half-widths of the mass at `k = 1`. The shift *robustly exceeds* the mass
uncertainty when `δ(M, Γ) > u` for every `M` in the mass interval and every `Γ` in the width
interval, and *robustly does not exceed* it when `δ(M, Γ) ≤ u` for every such pair. Where the
upper endpoint of the width interval is at most the lower endpoint of the mass interval, the two
monotonicities reduce each statement to the exact criterion at one corner of the box — the upper
mass and the lower width for the first, the lower mass and the upper width for the second — and
the classification is a computation. Prove the exhibited three-way partition of those entries
into robustly exceeding, robustly not exceeding, and undetermined, and exhibit separately the
entries whose intervals do not satisfy the endpoint condition, which are given no classification.
The set of entries for which the shift robustly exceeds the quoted mass uncertainty is the set
for which the convention must be known before the number can be used.

The leading term `Γ²/(8M)` is never the quantity compared. Because it strictly exceeds the
shift, an interval for it lying above `u` certifies nothing: for `M = 1 ± 0.11` and `Γ = 1` it
lies above `0.11` throughout, while the shift at the central values is below `0.0987`. Prove this
instance, so that the trap is a theorem.

### 4.3 Decay modes

A two-body decay mode is a parent key, an unordered pair of daughter keys — a negative key
addressing an antiparticle — and a branching fraction that is a measured quantity or a limit. The
two-body modes of the 2026 database file whose daughters are both catalogue entries are carried in
a fourth table, with the same source-beside-data discipline. Modes with generic or
inclusive products are not two-body modes and are not in it. Define and prove decidable, for a
mode over a catalogue:

- conservation of electric charge, baryon number and lepton number, and conservation of each
  flavour quantum number;
- the *wave test* under each named conservation law. Its domain is the modes whose two daughters
  are massive in the sense of 3.2 and whose three parities are present; on that domain its outcome
  is that the allowed-wave set of 3.2 is nonempty or that it is empty. A mode with a massless
  daughter — a radiative mode, for instance — or with a parity absent is outside the domain, and
  the test says nothing about it;
- the partial width as the interval product of the branching fraction and the total width, where
  both are measured quantities;
- the *kinematic comparison* at the parent's nominal mass. Its domain is the modes for which the
  parent's mass and both daughters' masses are present; on that domain its outcome is the
  three-way comparison of 0.3 between the daughters' threshold of 3.3 and the parent's mass. A
  mode with a mass absent is outside the domain: it is neither open nor closed, and an absent
  mass never classifies a mode as closed.

Prove for the pinned table:

- every mode whose branching fraction is a measured quantity conserves charge, baryon number and
  lepton number, and the modes that violate one of them form an exhibited set, each member
  carrying a limit;
- the exhibited set of modes that violate each flavour quantum number, which contains every
  flavour-changing weak decay the table lists;
- the exhibited partition of the modes into those inside and those outside the domain of the wave
  test, and, among those inside, the exhibited set of modes whose allowed-wave set under parity
  conservation is empty. These are the modes *forbidden under parity conservation*: each is a
  certificate that the decay violates parity. The set is not the table's list of parity-violating
  decays. A mode with a nonempty parity-conserving wave set may proceed through parity-violating
  amplitudes as well — `Λ → p π⁻` has an allowed parity-conserving `P` wave and a
  parity-violating `S` wave — and the quantum numbers of a catalogue do not determine which
  amplitudes occur;
- the exhibited partition of the modes into those inside and those outside the domain of the
  kinematic comparison, and, among those inside, the exhibited set of modes that are not
  nominally open at the parent's nominal mass, each with its three-way comparison. Each member of
  that set is a case in which a width-independent line shape is known in advance to be
  inadequate; the line shapes that handle it are `QuarkoniaAndExotics` Layer 4.9.

### Examples

- An entry of the pinned catalogue with Breit-Wigner and pole parameters both present, with the
  three-way comparison of its two masses and of its two widths at `k = 1` discharged.
- The convention shift of 4.2 for one broad and one narrow entry of the pinned catalogue, with
  the exact criterion against the mass uncertainty discharged at the two corners for each.
- The instance `M = 1 ± 0.11`, `Γ = 1`, in which the leading term exceeds the mass uncertainty
  throughout the interval and the shift does not.
- A strong two-body mode of the pinned table with its conservation laws discharged, its unique
  allowed wave identified through 3.2, and its partial width as an interval.
- A weak two-body mode of the pinned table with strangeness non-conservation proved, and a
  two-pion mode of a kaon with the empty parity-conserving wave set proved.
- A radiative two-body mode of the pinned table, shown to be outside the domain of the wave test.
- The exhibited set of modes of the pinned table that are not nominally open at the parent's
  nominal mass, with the three-way comparison of each member, and the exhibited set of modes for
  which the comparison is undefined because a mass is absent.

### Dependencies

Layers 0 to 3. From `QuarkoniaAndExotics`: Conventions 4 and 10, Layer 4.4 for the definition of
a pole position, and Layer 4.9 for the Breit-Wigner and Flatté forms, all consumed.

## Dependency graph

```text
Layer 0  measured quantities, intervals, robust statements
   │
   ▼
Layer 1  quantum numbers, species, catalogue, numbering scheme, units and lifetimes
   │                                   ▲
   │                                   └── QuarkoniaAndExotics 1.4 (attainability, consumed)
   ▼
Layer 2  mass-and-width format; pinned 2026 tables; checked properties
   │
   ▼
Layer 3  general partial-wave label ◄── LightNuclei (two-nucleon label, generalised in place)
         allowed waves; thresholds; breakup momentum; channel families
         hypotheses discharged ──► QuarkoniaAndExotics 4.2, 4.4, 4.5 (consumed)
         phase-space factor    ──► EventGeneration 0.3 (measure, consumed)
   │
   ▼
Layer 4  Breit-Wigner and pole parameters; convention shift; decay modes
         ──► QuarkoniaAndExotics 4.9 (line shapes, consumed)
```

Layers 0 and 1 use no physics beyond the definitions. The edition's tables are held by Layers 2
and 4, in the edition's namespace; every definition outside that namespace is stated for an
arbitrary catalogue and then instantiated.

## Acceptance examples

These are the specific statements whose presence certifies the roadmap.

1. The three-way comparison of two measured quantities at a multiplier is decidable, its cases are
   exclusive and exhaustive, and the undetermined case is exactly a nonempty intersection of
   intervals.
2. The image of a box of intervals under a product of nonnegative quantities is the interval of
   the endpoint products, and there is an explicit expression with a repeated argument for which
   composed interval bounds are not sharp.
3. Well-formedness of a quantum-number record is decidable; a charged record carrying a
   charge-conjugation eigenvalue is ill formed.
4. The antiparticle map is an involution preserving well-formedness, and its fixed points among
   well-formed records are those with vanishing additive quantum numbers.
5. The projection onto `QuantumNumbers` is defined exactly on even doubled spin with parity and
   charge conjugation present, and attainability transported along it is decidable.
6. The reduced Planck constant in GeV seconds is irrational, and a nonzero rational width has an
   irrational lifetime.
7. Parsing the printed form of a mass-and-width row returns the row, under the stated fitting
   condition, and a blank field parses to an absent value.
8. Parsing the verbatim data lines of the 2026 mass-and-width file gives the structured rows, by
   kernel computation, and likewise for the quantum-number table.
9. The pinned 2026 catalogue is well formed.
10. On every entry of the pinned catalogue the listed charge, the charge of the name column and
    the charge of the flavour assignment agree; the numbers of the file given no entry, and the
    entries on which the spin decoder and the listed spin disagree, are exhibited finite sets.
11. For constituent spins `s₁`, `s₂` and total `J` with `2s₁ + 2s₂ + 2J` even, the number of
    partial-wave labels equals the number of helicity pairs with `|λ₁ − λ₂| ≤ J`, and with parity
    conservation the number of allowed labels equals the number of parity-independent helicity
    pairs; with `2s₁ + 2s₂ + 2J` odd there is no label.
12. A pseudoscalar has no parity-conserving wave into two pseudoscalars; a vector has none into
    two identical spin-zero particles.
13. `λ(s, m₁², m₂²) = (s − (m₁ + m₂)²)(s − (m₁ − m₂)²)`; the breakup momentum vanishes exactly at
    threshold and is strictly increasing above it; `0 < ρ(s) ≤ 1` above threshold, with equality
    only for two massless constituents.
14. The robust threshold order of a channel family is a strict partial order contained in the
    nominal order, and is linear exactly when no two threshold intervals meet.
15. For a channel family of the pinned catalogue and an energy at which all its channels are
    robustly open, every mass assignment within the intervals gives phase-space factors for which
    a real symmetric K-matrix yields a unitary S-matrix.
16. The three-way comparison between the mass of the pinned entry for `χ_c1(3872)` and its nearest
    neutral open-charm threshold is computed, and its outcome is the statement.
17. For `M > 0` and `u ≥ 0`, `Re √(M² − iMΓ) − M > u` if and only if
    `(2(M + u)² − M²)² < M²(M² + Γ²)`; the shift is strictly below `Γ²/(8M)` for `Γ > 0`; and
    `√(M² − iMΓ) = M − iΓ/2 + Γ²/(8M) + R` with `|R|` bounded by a constant multiple of `Γ³/M²`
    for `Γ ≤ M`.
18. The entries of the pinned catalogue whose Breit-Wigner and pole masses are robustly distinct
    at `k = 1` form an exhibited set.
19. Every two-body mode of the pinned table with a measured branching fraction conserves charge,
    baryon number and lepton number. Among the modes with massive daughters and the three parities
    present, those forbidden under parity conservation are an exhibited set; among the modes with
    the three masses present, those not nominally open at the parent's nominal mass are an
    exhibited set; the modes outside each domain are exhibited and are given no classification.

## A direction this roadmap does not open

This section is not a specification and contributors must not work from it.

An amplitude analysis of data needs more than this roadmap supplies in two directions. On the
theory side it needs the angular structure for particles with spin — Wigner rotation functions,
helicity amplitudes, and the recoupling between helicity and partial-wave bases — which no
roadmap in the collection contains. On the data side it needs measured partial waves, phase
shifts and Dalitz-plot densities as functions of energy, which the *Review of Particle Physics*
does not publish and which live in other archives under other licences, and it needs the
statistical vocabulary for comparing an amplitude to them, which is the proposed
`StatisticalInference` roadmap's. Each of these is a roadmap of its own, to be written and
reviewed as one.

## References

- Particle Data Group (F. Takahashi et al.), *Review of Particle Physics*, *Int. J. Mod. Phys.* A
  41 (2026) 2630011, doi:10.1142/S0217751X26300115. Reviews: "Quark model", "Naming scheme for
  hadrons", "Monte Carlo particle numbering scheme", "Kinematics", "Resonances". Data published
  under the Creative Commons Attribution 4.0 International licence.
- Particle Data Group, `mass_width_2026.txt`, "Masses, widths, and MC ID numbers from 2026
  edition of RPP", <https://pdg.lbl.gov/2026/mcdata/mass_width_2026.txt>.
- Particle Data Group, programmatic access to PDG data and the database file `pdg-2026.0.sqlite`,
  <https://pdg.lbl.gov/2026/api/index.html>; schema documentation,
  <https://pdgapi.lbl.gov/doc/schema.html>.
- M. Jacob and G. C. Wick, "On the general theory of collisions for particles with spin", *Ann.
  Phys.* 7 (1959) 404.
- S. U. Chung, *Spin formalisms*, CERN Yellow Report 71-8 (1971).
- J. D. Richman, *An experimenter's guide to the helicity formalism*, CALT-68-1148 (1984).
- E. Byckling and K. Kajantie, *Particle Kinematics*, Wiley (1973).
- S. Willenbrock and G. Valencia, "On the definition of the Z-boson mass", *Phys. Lett.* B259
  (1991) 373.
- A. Bohm and Y. Sato, "Relativistic resonances: their masses, widths, lifetimes, superposition,
  and causal evolution", *Phys. Rev.* D71 (2005) 085018.
- R. E. Moore, R. B. Kearfott and M. J. Cloud, *Introduction to Interval Analysis*, SIAM (2009),
  for the dependency problem of Layer 0.4.
