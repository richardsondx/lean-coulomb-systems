# lean-coulomb-systems

[![Lean](https://github.com/richardsondx/lean-coulomb-systems/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-coulomb-systems/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Coulomb systems in Lean. The library builds the recorded pair energy class of Coulomb systems: a pair of charges q1 and q2 at distance r is recorded by the pair energy c * q1 * q2 / r, with the Coulomb factor kept as a recorded constant c. It proves that the pair energy is symmetric in the two charges, positive for two charges of the same sign, negative for two charges of opposite sign, halved when the distance doubles, and doubled when one charge doubles. It proves the recorded neutrality of jellium, total charge zero by construction of the class, and one bound step at the recorded level in the Lieb-Oxford shape. It states the Lieb-Thirring kinetic energy bound class, the jellium and uniform electron gas ground state class, and the Lieb-Oxford bound class as recorded schema forms with named parameters. No Lieb-Thirring inequality and no electron gas correlation energy is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded pair class: two charges, a distance, and a recorded Coulomb factor, with the bound and ground state side as recorded schema forms. Mathlib holds no Lieb-Thirring inequality, no Lieb-Oxford bound, and no jellium ground state. This pilot builds that recorded class, which Mathlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds the Coulomb constant and the hydrogen Coulomb potential. A constant and a potential are not a Coulomb systems theory. Physlib holds zero files on jellium, the electron gas, Lieb-Thirring, and Lieb-Oxford. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: jellium 0 files in Physlib, 0 in Mathlib. Electron gas 0 and 0. Lieb-Thirring 0 and 0. Lieb-Oxford 0 and 0. Coulomb 3 and 0. Gell-Mann 3 and 0. Uniform electron 0 and 0. The Coulomb hits in Physlib are the Coulomb constant in Electromagnetism/Basic.lean, the hydrogen Coulomb potential in QuantumMechanics/Hydrogen/Basic.lean, and one prose mention of the 1/r Coulomb potential in a Hilbert space file. A constant and a potential are not a Coulomb systems theory. The Gell-Mann hits are the generalized Gell-Mann matrices of the special unitary Lie algebra, namesakes, not the Gell-Mann and Brueckner electron gas work. The Araki-Lieb-Thirring trace inequality for Hermitian matrices sits in Physlib's ForMathlib file QuantumInfo/ForMathlib/HermitianMat/Rpow.lean; it is a matrix trace inequality, not the fermion kinetic bound, and it is not Coulomb systems coverage. No Physlib or Mathlib file holds a Lieb-Thirring inequality, a Lieb-Oxford bound, a jellium ground state, or an electron gas correlation energy.

## What Lean has checked

Seven named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `pairEnergy_symm` in [lean/CoulombSystems.lean](lean/CoulombSystems.lean): the pair energy is symmetric in the two charges. The distance is nonzero, a hypothesis of the theorem.
- `pairEnergy_pos_of_same_sign` in [lean/CoulombSystems.lean](lean/CoulombSystems.lean): the pair energy of two positive charges, with a positive Coulomb factor at a positive distance, is positive.
- `pairEnergy_neg_of_opposite_sign` in [lean/CoulombSystems.lean](lean/CoulombSystems.lean): the pair energy of a positive charge and a negative charge, with a positive Coulomb factor at a positive distance, is negative.
- `pairEnergy_scale_dist` in [lean/CoulombSystems.lean](lean/CoulombSystems.lean): doubling the distance halves the pair energy. The distance is nonzero, a hypothesis of the theorem.
- `pairEnergy_double_charge` in [lean/CoulombSystems.lean](lean/CoulombSystems.lean): doubling one charge doubles the pair energy. The distance is nonzero, a hypothesis of the theorem.
- `netCharge_eq_zero` in [lean/CoulombSystems.lean](lean/CoulombSystems.lean): the recorded neutrality of jellium, the total charge of N electrons plus the uniform positive background is zero.
- `totalEnergy_lower` in [lean/CoulombSystems.lean](lean/CoulombSystems.lean): the Lieb-Oxford shape at the recorded level, a total K + X with 0 at most K and -C * M * d at most X is at least -C * M * d. The density factor d is a recorded parameter, and no fractional power is built.

Three statements sit in the same file, stated and not proved:

- `LiebThirringStatement`: a recorded schema form of the Lieb-Thirring kinetic energy bound class, Lieb and Thirring 1975, the D37 discovery class. `KineticBound` is a parameter that marks a kinetic energy the bound controls. The schema says a nonnegative constant exists for the class.
- `JelliumGroundStateStatement`: a recorded schema form of the jellium and uniform electron gas ground state class, the Gell-Mann and Brueckner 1957 correlation energy class, the D17, D28, D31, and D34 discovery area. `IsGroundEnergy` is a parameter that marks a ground state energy per particle at a density. The schema says such an energy exists at each positive density.
- `LiebOxfordStatement`: a recorded schema form of the Lieb-Oxford bound class, Lieb and Oxford 1981. `IsIndirectEnergy` is a parameter that marks an indirect exchange-correlation energy, and `d` is a recorded density factor. The schema says a nonnegative constant C exists with -C * d at most each such energy.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded pair energy class: its symmetry in the charges, its sign for charges of the same sign and of opposite sign, its distance scaling law, and its charge scaling law.
- The recorded neutrality of jellium: electrons plus the uniform positive background give total charge zero.
- One bound step at the recorded level in the Lieb-Oxford shape, from a lower bound on one part and nonnegativity of the other.
- Recorded schema forms, in Lean, of the Lieb-Thirring bound class, the jellium ground state class, and the Lieb-Oxford bound class.

## What this project does not claim

- It does not prove the Lieb-Thirring inequality. The bound class is stated as a recorded schema form only.
- It does not compute the electron gas correlation energy. The Gell-Mann and Brueckner class is stated as a recorded schema form only.
- It does not prove the Lieb-Oxford bound. The bound class is stated as a recorded schema form only, and the bound step proved here is recorded algebra in that shape.
- No fractional density power is built. The density factor is a recorded parameter.
- The pair energy is a recorded class. No field operator is built, and no many-body Hamiltonian is built.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build CoulombSystems
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/CoulombSystems.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on jellium, the electron gas, Lieb-Thirring, Lieb-Oxford, and the uniform electron gas. Mathlib holds zero files on every audit term in this set. The Physlib Coulomb hits are the Coulomb constant and the hydrogen potential, with one prose mention of the 1/r potential. The Physlib Gell-Mann hits are Lie algebra matrices, namesakes. The Araki-Lieb-Thirring trace inequality for Hermitian matrices sits in Physlib's ForMathlib file QuantumInfo/ForMathlib/HermitianMat/Rpow.lean; it is a matrix trace inequality, not the fermion kinetic bound, and it is not Coulomb systems coverage. This project builds the recorded pair class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-x3.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-coulomb-systems,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-coulomb-systems: Coulomb systems, jellium, and Lieb-Thirring classes in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-coulomb-systems}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
