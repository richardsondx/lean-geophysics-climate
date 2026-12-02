# lean-geophysics-climate

[![Lean](https://github.com/richardsondx/lean-geophysics-climate/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-geophysics-climate/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Geophysics and climate dynamics in Lean. The library builds the recorded problem-level layer of geophysics and climate: the axial dipole field is recorded as k * m / r^3, the Rayleigh number is recorded as k * dT * h^3, the climate response is recorded as lam * F, the geothermal gradient is recorded as q / k, and the reversal rate is recorded as n / t. It proves dipole field positivity and the factor 8 distance falloff, Rayleigh number positivity and the factor 8 depth growth, climate response positivity, doubling, and additivity, geothermal gradient positivity, and reversal rate positivity and doubling. It states the geodynamo class, the climate sensitivity class, and the mantle plume class as recorded schema forms with named parameters. No dynamo, sensitivity, or plume result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: geomagnetic algebra, convection scaling, and climate response algebra, with the dynamics layer as recorded schema forms. Physlib holds zero files on geophysics and climate. This pilot builds the missing problem-level layer only, which Physlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on geophysics, the geodynamo, climate sensitivity, mantle convection, geomagnetism, radiative forcing, and seismology. The plasma library of this program holds a dynamo onset class for the spherical dynamo bench area. This library records the geodynamo class of the Earth core. The two classes are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: geophysics 0 files in Physlib, 0 in Mathlib. Geodynamo 0 and 0. Climate sensitivity 0 and 0. Mantle convection 0 and 0. Geomagnetic 0 and 0. Radiative forcing 0 and 0. Seismology 0 and 0. No Physlib or Mathlib file holds a core field, a convection number, or a climate response law.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `dipoleField_pos` in [lean/GeophysicsClimate.lean](lean/GeophysicsClimate.lean): the dipole field value is positive at positive data. The positivity of k, of m, and of r are hypotheses of the theorem.
- `dipoleField_double_r` in [lean/GeophysicsClimate.lean](lean/GeophysicsClimate.lean): doubling the distance divides the dipole field value by 8. The distance is nonzero, a hypothesis of the theorem.
- `rayleighNumber_pos` in [lean/GeophysicsClimate.lean](lean/GeophysicsClimate.lean): the Rayleigh number is positive at positive data. The positivity of k, of dT, and of h are hypotheses of the theorem.
- `rayleighNumber_double_h` in [lean/GeophysicsClimate.lean](lean/GeophysicsClimate.lean): doubling the layer depth multiplies the Rayleigh number by 8.
- `climateResponse_pos` in [lean/GeophysicsClimate.lean](lean/GeophysicsClimate.lean): the climate response is positive at positive data. The positivity of lam and of F are hypotheses of the theorem.
- `climateResponse_double_F` in [lean/GeophysicsClimate.lean](lean/GeophysicsClimate.lean): doubling the forcing doubles the climate response.
- `climateResponse_add` in [lean/GeophysicsClimate.lean](lean/GeophysicsClimate.lean): the climate response is additive over forcings.
- `geoGradient_pos` in [lean/GeophysicsClimate.lean](lean/GeophysicsClimate.lean): the geothermal gradient is positive at positive data. The positivity of q and of k are hypotheses of the theorem.
- `reversalRate_pos` in [lean/GeophysicsClimate.lean](lean/GeophysicsClimate.lean): the reversal rate is positive at positive data. The positivity of n and of t are hypotheses of the theorem.
- `reversalRate_double_n` in [lean/GeophysicsClimate.lean](lean/GeophysicsClimate.lean): doubling the reversal count doubles the reversal rate. The time span is nonzero, a hypothesis of the theorem.

Three statements sit in the same file, stated and not proved:

- `GeodynamoStatement`: a recorded schema form of the geodynamo class, Commons PC-000810. `GeodynamoPower` is a parameter that marks a power value as the power source value of the early geodynamo. The schema says a positive power value exists in the recorded class.
- `ClimateSensitivityStatement`: a recorded schema form of the climate sensitivity class, Commons PC-000814. `ClimateSensitivity` is a parameter that marks a temperature value as the equilibrium warming for a doubling of atmospheric carbon dioxide. The schema says a positive sensitivity value exists in the recorded class.
- `MantlePlumeStatement`: a recorded schema form of the mantle plume class, Commons PC-000824. `PlumeGeometry` is a parameter that marks a width value as the width of a deep mantle plume under a volcanic hotspot. The schema says a positive plume width exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded geomagnetic class: dipole field positivity and the factor 8 distance falloff, reversal rate positivity and doubling.
- The convection scaling class: Rayleigh number positivity and the factor 8 depth growth.
- The climate response class: positivity, doubling in the forcing, and additivity over forcings.
- The geothermal gradient positivity fact.
- Recorded schema forms, in Lean, of the geodynamo class, the climate sensitivity class, and the mantle plume class.

## What this project does not claim

- It does not date the inner core and it does not name the geodynamo power source.
- It does not give a climate sensitivity value. That value is a GAP item.
- It does not fix any mantle plume geometry.
- It does not build a core, a mantle, or a climate system.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build GeophysicsClimate
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/GeophysicsClimate.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on geophysics, the geodynamo, climate sensitivity, mantle convection, geomagnetism, radiative forcing, and seismology. Mathlib holds none of these topics. This project builds the recorded problem-level class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-y7.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-geophysics-climate,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-geophysics-climate: Geophysics and climate dynamics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-geophysics-climate}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
