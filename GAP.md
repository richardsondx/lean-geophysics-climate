# GAP, lean-geophysics-climate

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The age of Earth's inner core and the power source of the early geodynamo: what powered the field before inner core nucleation. Source: open. Status: stated in Lean as a recorded schema form, GeodynamoStatement, with `GeodynamoPower` as a parameter, not proved. Commons id: PC-000810.
- G2: Geomagnetic reversal rates and superchrons: the physical controls on the reversal rate. Source: open. Status: not built here. Only the recorded rate algebra is proved in this file. Commons id: PC-000809.
- G3: Equilibrium climate sensitivity to a doubling of atmospheric carbon dioxide. Source: open as a single value. Status: stated in Lean as a recorded schema form, ClimateSensitivityStatement, with `ClimateSensitivity` as a parameter, not proved. Commons id: PC-000814.
- G4: The shortwave optical depth feedback of low clouds in a warming climate. Source: open. Status: not built here. No cloud or radiation layer is defined in this file. Commons id: PC-000815.
- G5: Mantle plume geometries beneath volcanic hotspots. Source: open. Status: stated in Lean as a recorded schema form, MantlePlumeStatement, with `PlumeGeometry` as a parameter, not proved. Commons id: PC-000824.
- G6: Present day radiogenic heat and secular cooling of Earth. Source: open. Status: not built here. Commons id: PC-000823.
- G7: The link from the recorded algebra of this file to the dynamics layer: from field falloffs, Rayleigh numbers, and response laws as real numbers, to core dynamics, mantle convection, and the coupled climate system. Source: open in Lean. The recorded class is proved in this file. The dynamics layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: dipole field positivity and distance falloff, Rayleigh number positivity and depth growth, climate response positivity, doubling, and additivity, geothermal gradient positivity, and reversal rate positivity and doubling.
- It states the geodynamo class, the climate sensitivity class, and the mantle plume class as recorded schema forms. It does not prove them.
- It does not date the inner core, does not give a climate sensitivity value, and does not fix any plume geometry.
- It does not rebuild any Physlib field. Physlib holds no geophysics file.
