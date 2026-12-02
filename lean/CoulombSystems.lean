import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# lean-coulomb-systems, Tier 1 pilot

This library builds the recorded pair energy class of
Coulomb systems in Lean, and states the Lieb-Thirring
kinetic energy bound class, the jellium and uniform
electron gas ground state class, and the Lieb-Oxford bound
class as recorded schema forms in the same file.

The proved layer is elementary real algebra. A pair of
charges q1 and q2 at distance r is recorded by the pair
energy c * q1 * q2 / r, with the Coulomb factor kept as a
recorded constant c. For this class this file proves that
the pair energy is symmetric in the two charges, that it
is positive for two charges of the same sign, that it is
negative for two charges of opposite sign, that doubling
the distance halves the pair energy, and that doubling one
charge doubles the pair energy. It proves the recorded
neutrality of jellium: N electrons of charge -e in a
uniform positive background of charge e * N give total
charge zero by construction of the class. It proves one
bound step at the recorded level: a total K + X with
0 at most K and -C * M * d at most X is at least
-C * M * d, the Lieb-Oxford shape with a recorded density
factor and no fractional power.

The stated layer records the full claims. The
Lieb-Thirring kinetic energy bound class of Lieb and
Thirring 1975, the jellium and uniform electron gas ground
state class of the Gell-Mann and Brueckner 1957 correlation
energy work, and the Lieb-Oxford bound class of Lieb and
Oxford 1981 are stated as recorded schema forms with named
parameters. Each one is labelled a recorded schema form in
its docstring. No Lieb-Thirring inequality, no electron
gas correlation energy, and no Lieb-Oxford bound is proved
here. That layer is the GAP step.

Physlib holds zero files on jellium, the electron gas,
Lieb-Thirring, and Lieb-Oxford. Its Coulomb hits are the
Coulomb constant in Electromagnetism/Basic.lean and the
hydrogen Coulomb potential in
QuantumMechanics/Hydrogen/Basic.lean, with one prose
mention of the 1/r Coulomb potential in a Hilbert space
file. A constant and a potential are not a Coulomb systems
theory. Its Gell-Mann hits are the generalized Gell-Mann
matrices of the special unitary Lie algebra, namesakes,
not the Gell-Mann and Brueckner electron gas work. The
Araki-Lieb-Thirring trace inequality for Hermitian
matrices sits in Physlib's ForMathlib file
QuantumInfo/ForMathlib/HermitianMat/Rpow.lean; it is a
matrix trace inequality, not the fermion kinetic bound,
and it is not Coulomb systems coverage. Mathlib
holds zero files on every audit term in this set. The
audit is in the expansion run workspace, file
evidence/audit-x3.txt.

The OpenRSI problem classes this library records: the
Coulomb systems and atoms subfield of Mathematical
physics, 11 Commons problems, PC-000580, PC-000582,
PC-000587, PC-000588, PC-000589, PC-000591, PC-000594,
PC-000595, PC-000596, PC-000597, and PC-000618. This file
covers the Lieb-Thirring D37 discovery class, the
Gell-Mann-Brueckner electron gas class of the D17, D28,
D31, and D34 discovery area, and the Lieb-Oxford class at
the level above. The bench ids in this area include
lieb-oxford-finite-n and frontier-lieb-thirring-3d.

This file proves the first theorems of the recorded pair
class. It states recorded schema forms of the bound and
ground state classes. It does not prove them. GAP.md names
each gap.
-/

namespace CoulombSystems

/-- The recorded pair energy of two charges q1 and q2 at
distance r, with the Coulomb factor kept as a recorded
constant c: c * q1 * q2 / r. -/
noncomputable def pairEnergy (c q1 q2 r : ℝ) : ℝ := c * q1 * q2 / r

/-- The recorded total charge of jellium: N electrons of
charge -e plus the uniform positive background of charge
e * N. The recorded neutrality of jellium: the total
charge is zero by construction of the class. -/
def netCharge (e : ℝ) (N : ℕ) : ℝ := -(e * (N : ℝ)) + e * (N : ℝ)

/-- A recorded schema form of the Lieb-Thirring kinetic
energy bound class, Lieb and Thirring 1975, the D37
discovery class. `KineticBound` is a parameter:
`KineticBound C K` marks K as a kinetic energy that the
bound with constant C controls, in the sense that the
kinetic energy of fermions is at least a constant times a
density term. The schema says a nonnegative constant C
exists for the class. The inequality itself, with its
density term and its fractional power, is not built here.
That layer is the GAP step. This file does not prove this
statement. -/
def LiebThirringStatement
    (KineticBound : ℝ → ℝ → Prop) : Prop :=
  ∃ C : ℝ, 0 ≤ C ∧ ∀ K : ℝ, KineticBound C K → 0 ≤ K

/-- A recorded schema form of the jellium and uniform
electron gas ground state class, the Gell-Mann and
Brueckner 1957 correlation energy class, the D17, D28,
D31, and D34 discovery area. `IsGroundEnergy` is a
parameter: `IsGroundEnergy rho E` marks E as the ground
state energy per particle of jellium at density rho in
the thermodynamic limit. The schema says such a ground
state energy exists at each positive density. The
thermodynamic limit and the correlation energy are not
built here. That layer is the GAP step. This file does
not prove this statement. -/
def JelliumGroundStateStatement
    (IsGroundEnergy : ℝ → ℝ → Prop) : Prop :=
  ∀ rho : ℝ, 0 < rho → ∃ E : ℝ, IsGroundEnergy rho E

/-- A recorded schema form of the Lieb-Oxford bound class,
Lieb and Oxford 1981. `IsIndirectEnergy` is a parameter:
`IsIndirectEnergy X` marks X as an indirect
exchange-correlation energy of a Coulomb system. `d` is a
recorded density factor. The schema says a nonnegative
constant C exists with -C * d at most X for each such X.
The density factor is a recorded parameter. No fractional
power is built. The bound itself, with its density
integral, is not built here. That layer is the GAP step.
This file does not prove this statement. -/
def LiebOxfordStatement
    (IsIndirectEnergy : ℝ → Prop) (d : ℝ) : Prop :=
  ∃ C : ℝ, 0 ≤ C ∧ ∀ X : ℝ, IsIndirectEnergy X → -C * d ≤ X

/-- The pair energy is symmetric in the two charges. The
distance is nonzero, a hypothesis of the theorem. -/
theorem pairEnergy_symm {c q1 q2 r : ℝ} (hr : r ≠ 0) :
    pairEnergy c q1 q2 r = pairEnergy c q2 q1 r := by
  rw [pairEnergy, pairEnergy]
  ring

/-- The pair energy of two charges of the same sign, both
positive, with a positive Coulomb factor at a positive
distance, is positive. -/
theorem pairEnergy_pos_of_same_sign {c q1 q2 r : ℝ}
    (hc : 0 < c) (hq1 : 0 < q1) (hq2 : 0 < q2) (hr : 0 < r) :
    0 < pairEnergy c q1 q2 r :=
  div_pos (mul_pos (mul_pos hc hq1) hq2) hr

/-- The pair energy of two charges of opposite sign, the
first positive and the second negative, with a positive
Coulomb factor at a positive distance, is negative. -/
theorem pairEnergy_neg_of_opposite_sign {c q1 q2 r : ℝ}
    (hc : 0 < c) (hq1 : 0 < q1) (hq2 : q2 < 0) (hr : 0 < r) :
    pairEnergy c q1 q2 r < 0 := by
  have h1 : 0 < c * q1 := mul_pos hc hq1
  have h2 : c * q1 * q2 < 0 := mul_neg_of_pos_of_neg h1 hq2
  exact div_neg_of_neg_of_pos h2 hr

/-- Doubling the distance halves the pair energy. The
distance is nonzero, a hypothesis of the theorem. -/
theorem pairEnergy_scale_dist {c q1 q2 r : ℝ} (hr : r ≠ 0) :
    pairEnergy c q1 q2 (2 * r) = pairEnergy c q1 q2 r / 2 := by
  rw [pairEnergy, pairEnergy]
  field_simp

/-- Doubling one charge doubles the pair energy. The
distance is nonzero, a hypothesis of the theorem. -/
theorem pairEnergy_double_charge {c q1 q2 r : ℝ} (hr : r ≠ 0) :
    pairEnergy c (2 * q1) q2 r = 2 * pairEnergy c q1 q2 r := by
  rw [pairEnergy, pairEnergy]
  ring

/-- The recorded neutrality of jellium: the total charge
of N electrons plus the uniform positive background is
zero. -/
theorem netCharge_eq_zero (e : ℝ) (N : ℕ) :
    netCharge e N = 0 := by
  rw [netCharge]
  ring

/-- The Lieb-Oxford shape at the recorded level: a lower
bound on the total from a lower bound on one part and
nonnegativity of the other. Given a recorded kinetic
energy K with 0 at most K, a recorded density factor d, a
constant C with 0 at most C, a particle count term M with
0 at most M, and a recorded exchange-correlation energy X
with -C * M * d at most X, the total K + X is at least
-C * M * d. The density factor is a recorded parameter.
No fractional power is built. -/
theorem totalEnergy_lower {K C M d X : ℝ}
    (hK : 0 ≤ K) (hC : 0 ≤ C) (hM : 0 ≤ M)
    (hX : -C * M * d ≤ X) :
    -C * M * d ≤ K + X := by
  linarith

end CoulombSystems

#print axioms CoulombSystems.pairEnergy_symm
#print axioms CoulombSystems.pairEnergy_pos_of_same_sign
#print axioms CoulombSystems.pairEnergy_neg_of_opposite_sign
#print axioms CoulombSystems.pairEnergy_scale_dist
#print axioms CoulombSystems.pairEnergy_double_charge
#print axioms CoulombSystems.netCharge_eq_zero
#print axioms CoulombSystems.totalEnergy_lower
