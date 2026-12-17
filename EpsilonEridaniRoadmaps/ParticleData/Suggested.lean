import Mathlib.Algebra.Order.Interval.Basic
import Mathlib.Algebra.Ring.Parity
import Mathlib.Analysis.Real.Pi.Irrational
import Mathlib.Analysis.SpecialFunctions.Pow.Complex
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Data.List.AList
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Sym.Sym2

/-!
# Particle data: representative target signatures

The mathematical roadmap is `README.md`. This file records definitions and theorem signatures
which can already be stated against the pinned API. It is not an exhaustive list of the results
in any layer.

The signatures below make five design choices explicit.

First, every tabulated number is a rational. `Decimal` is the printed form, a mantissa and a
decimal exponent, and `Measured` holds its value and its two uncertainty half-widths in `ℚ`. No
declaration mentions `Float`, and a real number appears only where an interval is read as a subset
of `ℝ`.

Second, an uncertainty is an interval half-width and the multiplier is an argument. Every
statement about "the quoted errors" takes `k : ℚ`, so that nothing is true "within errors" without
saying which errors, and `Measured.threeWay` has three outcomes, not two.

Third, a quantum number that is not defined is absent. Parity, charge conjugation, G-parity and
isospin are `Option`-valued fields of `QuantumRecord`, and `QuantumRecord.IsWellFormed` states
when each may be present, so that no selection rule can be derived from a default sign.

Fourth, a catalogue is a value. `Catalogue` is Mathlib's association list keyed by the Monte Carlo
particle number, every definition that uses measured numbers takes one as an argument, and nothing
here is an instance or an axiom.

Fifth, Breit-Wigner and pole parameters are separate fields of `ResonanceParameters`, with no map
between them.

Three interfaces of the roadmap are not prototyped here, because the declarations they consume
are targets of other roadmaps and are not available at the `EpsilonEridani` revision this
repository pins: the projection of a `QuantumRecord` onto the `QuantumNumbers` record of
`QuarkoniaAndExotics` Layer 1.4 (Layer 1.3), the generalisation of the two-nucleon `ChannelLabel`
of `LightNuclei` Layer 0.5 (Layer 3.1), and the corollaries of the unitarity and K-matrix theorems
of `QuarkoniaAndExotics` Layers 4.2 and 4.5 (Layer 3.5). For the same reason `Triangle` below
restates, in doubled units, the condition that the implementation takes from the `TriangleRule`
of `LightNuclei` Layer 0.5; it is here so that the label types can be written down, and it is not
a target.

`sorry` marks a target, not a defect: every occurrence below is a statement the roadmap asks a
contributor to prove, or a definition it asks a contributor to supply.
-/

namespace EpsilonEridaniRoadmaps.ParticleData

/-! ## Layer 0: measured quantities -/

/-- A decimal number as a source prints it: an integer mantissa and a decimal exponent. Two
decimals with different printed forms are different terms, and may have the same value. -/
structure Decimal where
  /-- The digits, with their sign. -/
  mantissa : ℤ
  /-- The power of ten multiplying the mantissa. -/
  exponent : ℤ
deriving DecidableEq, Repr

/-- The value `mantissa * 10 ^ exponent` of a decimal. -/
def Decimal.toRat (d : Decimal) : ℚ := d.mantissa * (10 : ℚ) ^ d.exponent

/-- A decimal is canonical when its mantissa has no trailing zero, zero being written `0e0`. -/
def Decimal.IsCanonical (d : Decimal) : Prop :=
  (d.mantissa = 0 → d.exponent = 0) ∧ (d.mantissa ≠ 0 → ¬ (10 : ℤ) ∣ d.mantissa)

/-- Every value of a decimal is the value of exactly one canonical decimal. -/
theorem Decimal.existsUnique_isCanonical (d : Decimal) :
    ∃! c : Decimal, c.IsCanonical ∧ c.toRat = d.toRat := sorry

/-- A quantity with a central value and asymmetric uncertainty half-widths, in a unit fixed by
the context: GeV for every mass and width of a catalogue. -/
structure Measured where
  /-- The central value. -/
  value : ℚ
  /-- The upward half-width. -/
  errPlus : ℚ
  /-- The downward half-width, as a nonnegative number. -/
  errMinus : ℚ
  errPlus_nonneg : 0 ≤ errPlus
  errMinus_nonneg : 0 ≤ errMinus

namespace Measured

/-- The lower endpoint at multiplier `k`. -/
def lower (x : Measured) (k : ℚ) : ℚ := x.value - k * x.errMinus

/-- The upper endpoint at multiplier `k`. -/
def upper (x : Measured) (k : ℚ) : ℚ := x.value + k * x.errPlus

theorem lower_le_upper (x : Measured) {k : ℚ} (hk : 0 ≤ k) : x.lower k ≤ x.upper k := sorry

/-- The interval spanned at multiplier `k`, in Mathlib's interval type. -/
def interval (x : Measured) (k : ℚ) (hk : 0 ≤ k) : NonemptyInterval ℚ :=
  ⟨(x.lower k, x.upper k), x.lower_le_upper hk⟩

/-- The same interval as a set of real numbers. -/
def realInterval (x : Measured) (k : ℚ) : Set ℝ := Set.Icc (x.lower k : ℝ) (x.upper k : ℝ)

theorem value_mem_realInterval (x : Measured) {k : ℚ} (hk : 0 ≤ k) :
    (x.value : ℝ) ∈ x.realInterval k := sorry

theorem realInterval_subset_of_le (x : Measured) {k k' : ℚ} (hk : 0 ≤ k) (h : k ≤ k') :
    x.realInterval k ⊆ x.realInterval k' := sorry

/-- The robust form of a relation between two measured quantities: it holds for every pair of
values in their intervals at multiplier `k`. -/
def Robust₂ (x y : Measured) (k : ℚ) (P : ℝ → ℝ → Prop) : Prop :=
  ∀ s ∈ x.realInterval k, ∀ t ∈ y.realInterval k, P s t

/-- Robust strict order is a comparison of endpoints. -/
theorem robust₂_lt_iff (x y : Measured) {k : ℚ} (hk : 0 ≤ k) :
    Robust₂ x y k (· < ·) ↔ x.upper k < y.lower k := sorry

/-- The outcome of comparing two measured quantities at a multiplier. -/
inductive ThreeWay
  /-- Every allowed value of the first lies below every allowed value of the second. -/
  | robustlyLess
  /-- Every allowed value of the first lies above every allowed value of the second. -/
  | robustlyGreater
  /-- The two intervals meet. -/
  | undetermined
deriving DecidableEq, Repr

/-- The three-way comparison at multiplier `k`. -/
def threeWay (x y : Measured) (k : ℚ) : ThreeWay :=
  if x.upper k < y.lower k then .robustlyLess
  else if y.upper k < x.lower k then .robustlyGreater
  else .undetermined

theorem threeWay_eq_robustlyLess_iff (x y : Measured) {k : ℚ} (hk : 0 ≤ k) :
    x.threeWay y k = .robustlyLess ↔ Robust₂ x y k (· < ·) := sorry

/-- The undetermined case is exactly a nonempty intersection of the two intervals. -/
theorem threeWay_eq_undetermined_iff (x y : Measured) {k : ℚ} (hk : 0 ≤ k) :
    x.threeWay y k = .undetermined ↔ (x.realInterval k ∩ y.realInterval k).Nonempty := sorry

/-- The sum of two measured quantities, with half-widths added. -/
def add (x y : Measured) : Measured where
  value := x.value + y.value
  errPlus := x.errPlus + y.errPlus
  errMinus := x.errMinus + y.errMinus
  errPlus_nonneg := add_nonneg x.errPlus_nonneg y.errPlus_nonneg
  errMinus_nonneg := add_nonneg x.errMinus_nonneg y.errMinus_nonneg

/-- The interval of a sum is exactly the set of sums: for a sum the endpoint rule is sharp. -/
theorem image2_add_realInterval (x y : Measured) {k : ℚ} (hk : 0 ≤ k) :
    Set.image2 (· + ·) (x.realInterval k) (y.realInterval k) = (x.add y).realInterval k := sorry

/-- The dependency problem: for an expression in which a quantity occurs twice, composing the
single-operation endpoint rules gives a strictly larger set than the true image. Here the
expression is `t - t`, whose image is `{0}`. -/
theorem image_sub_self_ssubset (x : Measured) {k : ℚ} (hk : 0 < k) (hx : 0 < x.errPlus) :
    (fun t : ℝ => t - t) '' x.realInterval k ⊂
      Set.image2 (· - ·) (x.realInterval k) (x.realInterval k) := sorry

end Measured

/-- A limit, which has no central value. The confidence level a source attaches to it is stored
and is not interpreted. -/
inductive Limit where
  /-- The quantity is at most `bound`. -/
  | upper (bound : ℚ) (confidence : Option ℚ)
  /-- The quantity is at least `bound`. -/
  | lower (bound : ℚ) (confidence : Option ℚ)
  /-- The quantity lies between `lo` and `hi`. -/
  | range (lo hi : ℚ) (confidence : Option ℚ)

/-- The set of real numbers a limit allows. -/
def Limit.toSet : Limit → Set ℝ
  | .upper b _ => Set.Iic (b : ℝ)
  | .lower b _ => Set.Ici (b : ℝ)
  | .range lo hi _ => Set.Icc (lo : ℝ) (hi : ℝ)

/-! ## Layer 1: quantum numbers, species, and the catalogue -/

/-- The quantum numbers of a particle species. Spin and isospin are in doubled units; electric
charge and baryon number are in thirds, so that quarks need no second type. -/
structure QuantumRecord where
  /-- Twice the spin. -/
  twoJ : ℕ
  /-- The parity, where it is defined. -/
  parity : Option ℤˣ
  /-- The charge-conjugation eigenvalue, where it is defined. -/
  chargeConj : Option ℤˣ
  /-- The G-parity, where it is defined. -/
  gParity : Option ℤˣ
  /-- Twice the isospin, where it is defined. -/
  twoI : Option ℕ
  /-- Three times the electric charge, in units of the positron charge. -/
  charge3 : ℤ
  /-- Three times the baryon number. -/
  baryon3 : ℤ
  /-- The lepton number. -/
  lepton : ℤ
  strangeness : ℤ
  charm : ℤ
  bottomness : ℤ
  topness : ℤ
deriving DecidableEq

namespace QuantumRecord

/-- Every additive quantum number vanishes. -/
def IsNeutral (q : QuantumRecord) : Prop :=
  q.charge3 = 0 ∧ q.baryon3 = 0 ∧ q.lepton = 0 ∧ q.strangeness = 0 ∧ q.charm = 0 ∧
    q.bottomness = 0 ∧ q.topness = 0

/-- The conditions under which the `Option`-valued quantum numbers may be present, and the
compatibility of spin with fermion number. -/
def IsWellFormed (q : QuantumRecord) : Prop :=
  (q.chargeConj.isSome → q.IsNeutral) ∧
  (q.gParity.isSome → q.twoI.isSome ∧ q.baryon3 = 0 ∧ q.lepton = 0 ∧ q.strangeness = 0 ∧
    q.charm = 0 ∧ q.bottomness = 0 ∧ q.topness = 0) ∧
  (∀ c ∈ q.chargeConj, ∀ g ∈ q.gParity, ∀ i ∈ q.twoI, Even i ∧ g = c * (-1) ^ (i / 2)) ∧
  (Odd q.twoJ ↔ Odd (q.baryon3 + q.lepton))

instance : DecidablePred IsWellFormed := sorry

/-- The quantum numbers of the antiparticle: additive quantum numbers are negated, and the parity
changes sign exactly for half-integer spin. -/
def anti (q : QuantumRecord) : QuantumRecord :=
  { q with
    parity := q.parity.map fun p => if q.twoJ % 2 = 1 then -p else p
    charge3 := -q.charge3
    baryon3 := -q.baryon3
    lepton := -q.lepton
    strangeness := -q.strangeness
    charm := -q.charm
    bottomness := -q.bottomness
    topness := -q.topness }

theorem anti_anti (q : QuantumRecord) : q.anti.anti = q := sorry

theorem isWellFormed_anti {q : QuantumRecord} (h : q.IsWellFormed) : q.anti.IsWellFormed := sorry

/-- A well-formed record is its own antiparticle exactly when it is neutral. -/
theorem anti_eq_self_iff {q : QuantumRecord} (h : q.IsWellFormed) :
    q.anti = q ↔ q.IsNeutral := sorry

/-- A charged record carrying a charge-conjugation eigenvalue is not well formed. -/
theorem not_isWellFormed_of_charge3_ne_zero {q : QuantumRecord} (hq : q.charge3 ≠ 0)
    (hC : q.chargeConj.isSome) : ¬ q.IsWellFormed := sorry

end QuantumRecord

/-- The tabulated width of a species: a measurement or a limit. -/
inductive Width where
  | measured (w : Measured)
  | limit (l : Limit)

/-- Breit-Wigner and pole parameters of a resonance, in GeV. Each pair is present or absent as a
whole, and there is no map from one pair to the other. -/
structure ResonanceParameters where
  /-- The Breit-Wigner mass and width. -/
  breitWigner : Option (Measured × Measured)
  /-- The real part, and minus twice the imaginary part, of the pole position in `√s`. -/
  pole : Option (Measured × Measured)

/-- A catalogue entry. The name and the identifier are documentation and provenance: no
definition inspects them. -/
structure Species where
  numbers : QuantumRecord
  /-- The mass in GeV. -/
  mass : Option Measured
  /-- The width in GeV. -/
  width : Option Width
  resonance : ResonanceParameters
  name : String
  pdgIdentifier : String

/-- The antiparticle of a catalogue entry: the same mass and width, the conjugate quantum
numbers. -/
def Species.anti (s : Species) : Species := { s with numbers := s.numbers.anti }

/-- A catalogue: a finite map from Monte Carlo particle numbers to species. -/
abbrev Catalogue : Type := AList fun _ : ℤ => Species

namespace Catalogue

/-- Look up a key, addressing an antiparticle by the negated key. -/
def find (c : Catalogue) (key : ℤ) : Option Species :=
  match c.lookup key with
  | some s => some s
  | none => (c.lookup (-key)).map Species.anti

/-- A catalogue is well formed when every record is, every mass is nonnegative throughout its
interval at multiplier one, no key is zero, and no key is the negative of a key. Zero is its own
negative, so a species stored there would be returned by `find` as its own antiparticle. -/
def IsWellFormed (c : Catalogue) : Prop :=
  (∀ key ∈ c.keys, ∀ s ∈ c.lookup key, s.numbers.IsWellFormed ∧ ∀ m ∈ s.mass, 0 ≤ m.lower 1) ∧
  ∀ key ∈ c.keys, key ≠ 0 ∧ -key ∉ c.keys

instance : DecidablePred IsWellFormed := sorry

/-- In a well-formed catalogue the negated key of a stored species finds its antiparticle. -/
theorem find_neg_of_lookup (c : Catalogue) (hc : c.IsWellFormed) {key : ℤ} {s : Species}
    (h : c.lookup key = some s) : c.find (-key) = some s.anti := sorry

/-- The antiparticle lookup preserves the mass. -/
theorem mass_find_neg (c : Catalogue) (hc : c.IsWellFormed) (key : ℤ) :
    (c.find (-key)).map Species.mass = (c.find key).map Species.mass := sorry

/-- The nominal threshold of a two-body channel, as a measured quantity. -/
def threshold (c : Catalogue) (a b : ℤ) : Option Measured := do
  let sa ← c.find a
  let sb ← c.find b
  let ma ← sa.mass
  let mb ← sb.mass
  pure (ma.add mb)

end Catalogue

/-- The doubled spin the Monte Carlo numbering scheme encodes in the last decimal digit of an
ordinary hadron's number, `n_J = 2J + 1`. -/
def schemeTwoJ (key : ℤ) : Option ℕ :=
  if key.natAbs % 10 = 0 then none else some (key.natAbs % 10 - 1)

/-- The additive quantum numbers of a record: charge and baryon number in thirds, lepton number,
strangeness, charm, bottomness and topness. -/
structure Additive where
  charge3 : ℤ
  baryon3 : ℤ
  lepton : ℤ
  strangeness : ℤ
  charm : ℤ
  bottomness : ℤ
  topness : ℤ
deriving DecidableEq

/-- Negation of every additive quantum number. -/
def Additive.neg (a : Additive) : Additive :=
  ⟨-a.charge3, -a.baryon3, -a.lepton, -a.strangeness, -a.charm, -a.bottomness, -a.topness⟩

/-- The additive quantum numbers a record carries. -/
def QuantumRecord.additive (q : QuantumRecord) : Additive :=
  ⟨q.charge3, q.baryon3, q.lepton, q.strangeness, q.charm, q.bottomness, q.topness⟩

/-- The flavour assignment of the Monte Carlo numbering scheme: the additive quantum numbers of a
quark, lepton, gauge or Higgs boson code, and of an ordinary meson or baryon code through its
quark content. It is the only source of baryon number, lepton number and the four flavour quantum
numbers of a pinned catalogue. It is `none` on every other key, and on the neutral-kaon mass
eigenstates, which are not strangeness eigenstates. -/
def schemeAdditive (key : ℤ) : Option Additive := sorry

theorem schemeAdditive_neg (key : ℤ) :
    schemeAdditive (-key) = (schemeAdditive key).map Additive.neg := sorry

/-- The strange quark: charge `-1/3`, baryon number `1/3`, strangeness `-1`. -/
theorem schemeAdditive_three : schemeAdditive 3 = some ⟨-1, 1, 0, -1, 0, 0, 0⟩ := sorry

/-- The electron: charge `-1`, lepton number `1`. -/
theorem schemeAdditive_eleven : schemeAdditive 11 = some ⟨-3, 0, 1, 0, 0, 0, 0⟩ := sorry

/-- The neutral-kaon mass eigenstates are given no additive quantum numbers. -/
theorem schemeAdditive_neutralKaon : schemeAdditive 130 = none ∧ schemeAdditive 310 = none :=
  sorry

/-- The reduced Planck constant in GeV seconds, `ħ = h / (2π e)`, from the exact values the
International System assigns to the Planck constant and the elementary charge. -/
noncomputable def hbarGeVSecond : ℝ :=
  6.62607015e-34 / (2 * Real.pi * 1.602176634e-19) / 1e9

theorem irrational_hbarGeVSecond : Irrational hbarGeVSecond := sorry

/-- The mean lifetime in seconds of a state whose width is `Γ` GeV. -/
noncomputable def lifetime (Γ : ℝ) : ℝ := hbarGeVSecond / Γ

theorem strictAntiOn_lifetime : StrictAntiOn lifetime (Set.Ioi 0) := sorry

/-- A nonzero rational width never has a rational lifetime. -/
theorem irrational_lifetime {Γ : ℚ} (h : Γ ≠ 0) : Irrational (lifetime Γ) := sorry

/-! ## Layer 2: the mass-and-width format -/

/-- One data line of the mass-and-width file: up to four Monte Carlo numbers, a mass and a width
each with two errors, and the name with its charges. A blank field is an absent value. -/
structure MassWidthRow where
  ids : List ℕ
  mass : Option Decimal
  massErrPlus : Option Decimal
  massErrMinus : Option Decimal
  width : Option Decimal
  widthErrPlus : Option Decimal
  widthErrMinus : Option Decimal
  name : String
  charges : List ℤ
deriving DecidableEq

/-- The printed line of a row, at the column positions the file's header states. -/
def MassWidthRow.print (r : MassWidthRow) : String := sorry

/-- The parser, by structural recursion on the characters of a line. -/
def parseMassWidthRow (line : String) : Option MassWidthRow := sorry

/-- A documentation line parses to no row. -/
theorem parseMassWidthRow_eq_none_of_comment (line : String) (h : line.startsWith "*" = true) :
    parseMassWidthRow line = none := sorry

/-- The printed line has the length the header states. -/
theorem MassWidthRow.length_print (r : MassWidthRow) (h : parseMassWidthRow r.print = some r) :
    r.print.length = 128 := sorry

/-! ## Layer 3: two-body channels -/

/-- The triangle condition on three doubled angular momenta. The implementation uses
`PhyslibAlpha.Sl2.TriangleRule`; see the module documentation. -/
def Triangle (a b c : ℕ) : Prop := c ≤ a + b ∧ a ≤ b + c ∧ b ≤ a + c ∧ Even (a + b + c)

instance (a b c : ℕ) : Decidable (Triangle a b c) := by unfold Triangle; infer_instance

/-- A partial-wave label for two constituents of doubled spins `twoS₁` and `twoS₂` coupled to
doubled total angular momentum `twoJ`: a doubled channel spin and an orbital angular momentum. -/
structure WaveLabel (twoS₁ twoS₂ twoJ : ℕ) where
  twoS : ℕ
  L : ℕ
  triangle_spin : Triangle twoS₁ twoS₂ twoS
  triangle_orbital : Triangle twoS (2 * L) twoJ
deriving DecidableEq

/-- The labels as a finite set of pairs `(twoS, L)`. -/
def waveLabels (twoS₁ twoS₂ twoJ : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.range (twoS₁ + twoS₂ + 1)) ×ˢ (Finset.range (twoJ + twoS₁ + twoS₂ + 1))).filter
    fun p => Triangle twoS₁ twoS₂ p.1 ∧ Triangle p.1 (2 * p.2) twoJ

theorem mem_waveLabels {twoS₁ twoS₂ twoJ : ℕ} (p : ℕ × ℕ) :
    p ∈ waveLabels twoS₁ twoS₂ twoJ ↔ Triangle twoS₁ twoS₂ p.1 ∧ Triangle p.1 (2 * p.2) twoJ :=
  sorry

/-- Pairs of doubled helicities `(twoλ₁, twoλ₂)`, each offset to a natural number by the doubled
spin, with `|λ₁ - λ₂| ≤ J`. -/
def helicityPairs (twoS₁ twoS₂ twoJ : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.range (twoS₁ + 1)) ×ˢ (Finset.range (twoS₂ + 1))).filter fun p =>
    ((2 * (p.1 : ℤ) - twoS₁) - (2 * (p.2 : ℤ) - twoS₂)).natAbs ≤ twoJ

/-- There are as many partial-wave labels as helicity pairs. -/
theorem card_waveLabels_eq_card_helicityPairs (twoS₁ twoS₂ twoJ : ℕ)
    (h : Even (twoS₁ + twoS₂ + twoJ)) :
    (waveLabels twoS₁ twoS₂ twoJ).card = (helicityPairs twoS₁ twoS₂ twoJ).card := sorry

/-- The waves allowed in a parity-conserving transition. It is defined only when the three
parities are present. -/
def allowedWaves (parent d₁ d₂ : QuantumRecord) : Option (Finset (ℕ × ℕ)) := do
  let p ← parent.parity
  let p₁ ← d₁.parity
  let p₂ ← d₂.parity
  pure ((waveLabels d₁.twoJ d₂.twoJ parent.twoJ).filter fun w => p = p₁ * p₂ * (-1) ^ w.2)

/-- All allowed orbital angular momenta have the same parity. -/
theorem even_add_of_mem_allowedWaves {parent d₁ d₂ : QuantumRecord} {s : Finset (ℕ × ℕ)}
    (hs : allowedWaves parent d₁ d₂ = some s) {w w' : ℕ × ℕ} (hw : w ∈ s) (hw' : w' ∈ s) :
    Even (w.2 + w'.2) := sorry

/-- A spin-zero state of negative parity has no parity-conserving wave into two spin-zero states
of negative parity. -/
theorem allowedWaves_eq_empty_of_pseudoscalars {parent d₁ d₂ : QuantumRecord}
    (h : parent.twoJ = 0) (h₁ : d₁.twoJ = 0) (h₂ : d₂.twoJ = 0)
    (hp : parent.parity = some (-1)) (hp₁ : d₁.parity = some (-1)) (hp₂ : d₂.parity = some (-1)) :
    allowedWaves parent d₁ d₂ = some ∅ := sorry

/-- The triangle function. -/
def kallen (x y z : ℝ) : ℝ := x ^ 2 + y ^ 2 + z ^ 2 - 2 * x * y - 2 * y * z - 2 * z * x

theorem kallen_sq_sq (s m₁ m₂ : ℝ) :
    kallen s (m₁ ^ 2) (m₂ ^ 2) = (s - (m₁ + m₂) ^ 2) * (s - (m₁ - m₂) ^ 2) := sorry

/-- The breakup momentum of a two-body state of invariant mass squared `s`. -/
noncomputable def breakupMomentum (s m₁ m₂ : ℝ) : ℝ :=
  Real.sqrt (kallen s (m₁ ^ 2) (m₂ ^ 2)) / (2 * Real.sqrt s)

theorem breakupMomentum_eq_zero_iff {s m₁ m₂ : ℝ} (h₁ : 0 ≤ m₁) (h₂ : 0 ≤ m₂)
    (hs : (m₁ + m₂) ^ 2 ≤ s) (hs' : 0 < s) :
    breakupMomentum s m₁ m₂ = 0 ↔ s = (m₁ + m₂) ^ 2 := sorry

theorem strictMonoOn_breakupMomentum {m₁ m₂ : ℝ} (h₁ : 0 ≤ m₁) (h₂ : 0 ≤ m₂)
    (h : 0 < m₁ + m₂) :
    StrictMonoOn (fun s => breakupMomentum s m₁ m₂) (Set.Ici ((m₁ + m₂) ^ 2)) := sorry

/-- The energies of the two constituents add up to `√s`. -/
theorem sqrt_add_sqrt_breakupMomentum {s m₁ m₂ : ℝ} (h₁ : 0 ≤ m₁) (h₂ : 0 ≤ m₂)
    (hs : (m₁ + m₂) ^ 2 ≤ s) (hs' : 0 < s) :
    Real.sqrt (m₁ ^ 2 + breakupMomentum s m₁ m₂ ^ 2) +
      Real.sqrt (m₂ ^ 2 + breakupMomentum s m₁ m₂ ^ 2) = Real.sqrt s := sorry

/-- The two-body phase-space factor, normalised to tend to one at high energy. -/
noncomputable def phaseSpaceFactor (s m₁ m₂ : ℝ) : ℝ := 2 * breakupMomentum s m₁ m₂ / Real.sqrt s

theorem phaseSpaceFactor_pos {s m₁ m₂ : ℝ} (h₁ : 0 ≤ m₁) (h₂ : 0 ≤ m₂)
    (hs : (m₁ + m₂) ^ 2 < s) : 0 < phaseSpaceFactor s m₁ m₂ := sorry

theorem phaseSpaceFactor_le_one {s m₁ m₂ : ℝ} (h₁ : 0 ≤ m₁) (h₂ : 0 ≤ m₂)
    (hs : (m₁ + m₂) ^ 2 < s) : phaseSpaceFactor s m₁ m₂ ≤ 1 := sorry

/-- The robust discharge of the positivity hypothesis: if a channel's threshold is robustly below
`√s`, every pair of masses the catalogue allows gives a positive phase-space factor. -/
theorem phaseSpaceFactor_pos_of_robust {a b : Measured} {k : ℚ} (hk : 0 ≤ k)
    (ha : 0 ≤ a.lower k) (hb : 0 ≤ b.lower k) {s : ℝ}
    (hs : (((a.add b).upper k : ℚ) : ℝ) ^ 2 < s) :
    ∀ m₁ ∈ a.realInterval k, ∀ m₂ ∈ b.realInterval k, 0 < phaseSpaceFactor s m₁ m₂ := sorry

/-! ## Layer 4: resonance parameters and decay modes -/

open Complex in
/-- The pole in `√s` of the denominator `M² - s - i M Γ`, on the branch with positive real
part. -/
noncomputable def relativisticPole (M Γ : ℝ) : ℂ := ((M : ℂ) ^ 2 - I * M * Γ) ^ (1 / 2 : ℂ)

theorem lt_re_relativisticPole {M Γ : ℝ} (hM : 0 < M) (hΓ : 0 < Γ) :
    M < (relativisticPole M Γ).re := sorry

theorem im_relativisticPole_mem_Ioo {M Γ : ℝ} (hM : 0 < M) (hΓ : 0 < Γ) :
    (relativisticPole M Γ).im ∈ Set.Ioo (-Γ / 2) 0 := sorry

open Complex in
/-- The two Breit-Wigner conventions assign poles that differ by `Γ² / (8 M)` in the real part,
up to a remainder of third order. -/
theorem norm_relativisticPole_sub_le {M Γ : ℝ} (hM : 0 < M) (hΓ : 0 < Γ) (h : Γ ≤ M) :
    ‖relativisticPole M Γ - ((M : ℂ) - I * (Γ / 2) + (Γ ^ 2 / (8 * M) : ℝ))‖ ≤
      3 * Γ ^ 3 / (8 * M ^ 2) := sorry

/-- The shift of the pole mass between the two Breit-Wigner conventions. -/
noncomputable def conventionShift (M Γ : ℝ) : ℝ := (relativisticPole M Γ).re - M

/-- The shift is compared with a nonnegative number exactly, by a polynomial inequality: no square
root is approximated, and on rationals the comparison is decidable. -/
theorem lt_conventionShift_iff {M Γ u : ℝ} (hM : 0 < M) (hu : 0 ≤ u) :
    u < conventionShift M Γ ↔ (2 * (M + u) ^ 2 - M ^ 2) ^ 2 < M ^ 2 * (M ^ 2 + Γ ^ 2) := sorry

/-- The leading term is a strict upper bound of the shift, so an interval for the leading term
lying above an uncertainty does not certify that the shift exceeds it. -/
theorem conventionShift_lt {M Γ : ℝ} (hM : 0 < M) (hΓ : 0 < Γ) :
    conventionShift M Γ < Γ ^ 2 / (8 * M) := sorry

theorem strictMonoOn_conventionShift {M : ℝ} (hM : 0 < M) :
    StrictMonoOn (conventionShift M) (Set.Ici 0) := sorry

/-- On `Γ ≤ M` the shift is strictly decreasing in the mass. -/
theorem conventionShift_lt_conventionShift {M₁ M₂ Γ : ℝ} (hΓ : 0 < Γ) (h₁ : Γ ≤ M₁)
    (h : M₁ < M₂) : conventionShift M₂ Γ < conventionShift M₁ Γ := sorry

/-- For `M = 1 ± 0.11` and `Γ = 1` the leading term exceeds the mass uncertainty at every mass
in the interval, and the shift at the central values does not. -/
theorem conventionShift_one_one :
    conventionShift 1 1 < 0.11 ∧ ∀ M ∈ Set.Icc (0.89 : ℝ) 1.11, 0.11 < 1 ^ 2 / (8 * M) := sorry

/-- A species is massive when its mass is present and positive throughout its interval at
multiplier one. The partial-wave labels describe massive constituents only. -/
def Species.IsMassive (s : Species) : Prop := ∃ m ∈ s.mass, 0 < m.lower 1

instance (s : Species) : Decidable s.IsMassive := sorry

/-- A two-body decay mode: a parent, an unordered pair of daughters, and a branching fraction
that is a measurement or a limit. A negative key addresses an antiparticle. -/
structure TwoBodyMode where
  parent : ℤ
  daughters : Sym2 ℤ
  fraction : Measured ⊕ Limit

/-- A mode conserves an additive quantum number when the daughters' values sum to the
parent's. -/
def TwoBodyMode.Conserves (c : Catalogue) (m : TwoBodyMode) (f : QuantumRecord → ℤ) : Prop :=
  ∃ p ∈ c.find m.parent, ∃ a b : ℤ, m.daughters = s(a, b) ∧
    ∃ sa ∈ c.find a, ∃ sb ∈ c.find b, f p.numbers = f sa.numbers + f sb.numbers

instance (c : Catalogue) (m : TwoBodyMode) (f : QuantumRecord → ℤ) :
    Decidable (m.Conserves c f) := sorry

/-- The wave test: the parity-conserving waves of a mode. It is `none` outside its domain, which
is the modes with both daughters massive and the three parities present; `none` and `some ∅` are
different outcomes, and only the second says the mode is forbidden under parity conservation. -/
def TwoBodyMode.allowedWaves (c : Catalogue) (m : TwoBodyMode) : Option (Finset (ℕ × ℕ)) := sorry

theorem TwoBodyMode.allowedWaves_eq_none_of_not_isMassive (c : Catalogue) (m : TwoBodyMode)
    {a b : ℤ} (h : m.daughters = s(a, b)) {sa : Species} (ha : sa ∈ c.find a)
    (hm : ¬ sa.IsMassive) : m.allowedWaves c = none := sorry

/-- The kinematic comparison at multiplier `k` between the daughters' threshold and the parent's
mass. It is `none` when the parent's mass or a daughter's mass is absent: an absent mass never
classifies a mode as closed. -/
def TwoBodyMode.kinematicComparison (c : Catalogue) (m : TwoBodyMode) (k : ℚ) :
    Option Measured.ThreeWay := sorry

theorem TwoBodyMode.kinematicComparison_eq_none_of_threshold_eq_none (c : Catalogue)
    (m : TwoBodyMode) (k : ℚ) {a b : ℤ} (h : m.daughters = s(a, b))
    (ht : c.threshold a b = none) : m.kinematicComparison c k = none := sorry

theorem TwoBodyMode.kinematicComparison_eq_none_of_mass_eq_none (c : Catalogue)
    (m : TwoBodyMode) (k : ℚ) {p : Species} (hp : p ∈ c.find m.parent) (h : p.mass = none) :
    m.kinematicComparison c k = none := sorry

end EpsilonEridaniRoadmaps.ParticleData
