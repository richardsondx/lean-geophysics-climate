import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-geophysics-climate, Tier 1 pilot

This library builds the recorded problem-level layer of
geophysics and climate dynamics in Lean: the recorded
dipole field falloff, the Rayleigh number scaling of
mantle convection, the recorded climate response law,
the geothermal gradient, and the reversal rate algebra.
It states the geodynamo class, the climate sensitivity
class, and the mantle plume class as recorded schema
forms in the same file.

The proved layer is elementary real algebra. The axial
dipole field is recorded as k * m / r^3, and this file
proves its positivity and its factor 8 fall when the
distance doubles. The Rayleigh number is recorded as
k * dT * h^3, with k the recorded combined coefficient,
and this file proves its positivity and its factor 8
growth when the layer depth doubles. The climate
response is recorded as lam * F, sensitivity times
forcing, and this file proves its positivity, its
doubling in the forcing, and its additivity over
forcings. The geothermal gradient is recorded as
q / k, heat flow over conductivity, and this file
proves its positivity. The reversal rate is recorded
as n / t, and this file proves its positivity and its
doubling in the count.

The stated layer is the dynamics layer. The geodynamo
class (Commons PC-000810, with the reversal rate area
PC-000809), the climate sensitivity class (Commons
PC-000814), and the mantle plume class (Commons
PC-000824) are stated as recorded schema forms with
named parameters. Each one is labelled a recorded
schema form in its docstring. No dynamo, sensitivity,
or plume result of that layer is proved here. That
layer is the GAP step. The dynamo class also sits in
the plasma library of this program at statement level,
for the spherical dynamo bench area. This library
records the geodynamo class of the Earth core. The two
classes are separate.

Physlib holds zero files on geophysics, the
geodynamo, climate sensitivity, mantle convection,
geomagnetism, radiative forcing, and seismology.
Mathlib holds none of these topics. The audit is in
the expansion run workspace, file evidence/audit-y7.txt.

The OpenRSI problem classes this library records: the
interdisciplinary Commons field, 12 problems, with
PC-000809 (geomagnetic reversal rates), PC-000810 (the
age of the inner core and the power source of the
early geodynamo), PC-000814 (equilibrium climate
sensitivity), PC-000815 (the low cloud optical depth
feedback), PC-000822 (Snowball Earth ocean extent),
PC-000823 (radiogenic heat and secular cooling),
PC-000824 (mantle plume geometries), and PC-000833
(ice nucleating aerosol) as the named area ids.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the dynamics classes. It does not prove them.
GAP.md names each gap.
-/

namespace GeophysicsClimate

/-- The recorded axial dipole field value: k * m / r^3,
with recorded constant k, dipole moment m, and distance
r. -/
noncomputable def dipoleField (k m r : ℝ) : ℝ :=
  k * m / r ^ 3

/-- The recorded Rayleigh number value: k * dT * h^3,
with recorded combined coefficient k, temperature
contrast dT, and layer depth h. -/
def rayleighNumber (k dT h : ℝ) : ℝ := k * dT * h ^ 3

/-- The recorded climate response: lam * F, with
sensitivity parameter lam and radiative forcing F. -/
def climateResponse (lam F : ℝ) : ℝ := lam * F

/-- The recorded geothermal gradient: q / k, with heat
flow q and conductivity k. -/
noncomputable def geoGradient (q k : ℝ) : ℝ := q / k

/-- The recorded reversal rate: n / t, with reversal
count n and time span t. -/
noncomputable def reversalRate (n t : ℝ) : ℝ := n / t

/-- A recorded schema form of the geodynamo class,
Commons PC-000810. `GeodynamoPower` is a parameter:
`GeodynamoPower P` marks the power value P as the
power source value of the early geodynamo. The schema
says a positive power value exists in the recorded
class. The dynamo itself, the field generation in the
liquid outer core, is not built here. That layer is
the GAP step. This file does not prove this statement. -/
def GeodynamoStatement (GeodynamoPower : ℝ → Prop) :
    Prop :=
  ∃ P : ℝ, GeodynamoPower P ∧ 0 < P

/-- A recorded schema form of the climate sensitivity
class, Commons PC-000814. `ClimateSensitivity` is a
parameter: `ClimateSensitivity dT` marks the
temperature value dT as the equilibrium warming for a
doubling of atmospheric carbon dioxide. The schema
says a positive sensitivity value exists in the
recorded class. The sensitivity itself, from the
feedback balance of the climate system, is not built
here. That layer is the GAP step. This file does not
prove this statement. -/
def ClimateSensitivityStatement
    (ClimateSensitivity : ℝ → Prop) : Prop :=
  ∃ dT : ℝ, ClimateSensitivity dT ∧ 0 < dT

/-- A recorded schema form of the mantle plume class,
Commons PC-000824. `PlumeGeometry` is a parameter:
`PlumeGeometry w` marks the width value w as the width
of a deep mantle plume under a volcanic hotspot. The
schema says a positive plume width exists in the
recorded class. The plume geometry itself, from
mantle convection, is not built here. That layer is
the GAP step. This file does not prove this statement. -/
def MantlePlumeStatement (PlumeGeometry : ℝ → Prop) :
    Prop :=
  ∃ w : ℝ, PlumeGeometry w ∧ 0 < w

/-- The dipole field value is positive at positive
data. The positivity of k, of m, and of r are
hypotheses of the theorem. -/
theorem dipoleField_pos {k m r : ℝ} (hk : 0 < k)
    (hm : 0 < m) (hr : 0 < r) :
    0 < dipoleField k m r := by
  unfold dipoleField
  positivity

/-- Doubling the distance divides the dipole field
value by 8. The distance is nonzero, a hypothesis of
the theorem. -/
theorem dipoleField_double_r {k m r : ℝ} (hr : r ≠ 0) :
    dipoleField k m (2 * r) = dipoleField k m r / 8 := by
  have h1 : (2 * r) ^ 3 = 8 * r ^ 3 := by ring
  have h2 : (8 : ℝ) * r ^ 3 = r ^ 3 * 8 := by ring
  unfold dipoleField
  rw [h1, h2, div_div]

/-- The Rayleigh number is positive at positive data.
The positivity of k, of dT, and of h are hypotheses of
the theorem. -/
theorem rayleighNumber_pos {k dT h : ℝ} (hk : 0 < k)
    (hdT : 0 < dT) (hh : 0 < h) :
    0 < rayleighNumber k dT h := by
  unfold rayleighNumber
  positivity

/-- Doubling the layer depth multiplies the Rayleigh
number by 8. -/
theorem rayleighNumber_double_h (k dT h : ℝ) :
    rayleighNumber k dT (2 * h)
      = 8 * rayleighNumber k dT h := by
  unfold rayleighNumber
  ring

/-- The climate response is positive at positive data.
The positivity of lam and of F are hypotheses of the
theorem. -/
theorem climateResponse_pos {lam F : ℝ} (h1 : 0 < lam)
    (h2 : 0 < F) : 0 < climateResponse lam F :=
  mul_pos h1 h2

/-- Doubling the forcing doubles the climate
response. -/
theorem climateResponse_double_F (lam F : ℝ) :
    climateResponse lam (2 * F)
      = 2 * climateResponse lam F := by
  unfold climateResponse
  ring

/-- The climate response is additive over forcings:
the response to a sum of two forcings is the sum of
the two responses. -/
theorem climateResponse_add (lam F1 F2 : ℝ) :
    climateResponse lam (F1 + F2)
      = climateResponse lam F1 + climateResponse lam F2 := by
  unfold climateResponse
  ring

/-- The geothermal gradient is positive at positive
data. The positivity of q and of k are hypotheses of
the theorem. -/
theorem geoGradient_pos {q k : ℝ} (hq : 0 < q)
    (hk : 0 < k) : 0 < geoGradient q k :=
  div_pos hq hk

/-- The reversal rate is positive at positive data.
The positivity of n and of t are hypotheses of the
theorem. -/
theorem reversalRate_pos {n t : ℝ} (hn : 0 < n)
    (ht : 0 < t) : 0 < reversalRate n t :=
  div_pos hn ht

/-- Doubling the reversal count doubles the reversal
rate. The time span is nonzero, a hypothesis of the
theorem. -/
theorem reversalRate_double_n {n t : ℝ} (ht : t ≠ 0) :
    reversalRate (2 * n) t = 2 * reversalRate n t := by
  unfold reversalRate
  rw [mul_div_assoc]

end GeophysicsClimate

#print axioms GeophysicsClimate.dipoleField_pos
#print axioms GeophysicsClimate.dipoleField_double_r
#print axioms GeophysicsClimate.rayleighNumber_pos
#print axioms GeophysicsClimate.rayleighNumber_double_h
#print axioms GeophysicsClimate.climateResponse_pos
#print axioms GeophysicsClimate.climateResponse_double_F
#print axioms GeophysicsClimate.climateResponse_add
#print axioms GeophysicsClimate.geoGradient_pos
#print axioms GeophysicsClimate.reversalRate_pos
#print axioms GeophysicsClimate.reversalRate_double_n
