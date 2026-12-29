#!/usr/bin/env python3
"""Plot the mean-field (LDA) and GW band structures of silicon calculated by inteqp.

Run from this directory once inteqp has written bandstructure.dat and eqp.dat. Prints the band gaps and saves
Si_bands.pdf.
"""

from pathlib import Path

from mat3ra.notebooks_utils.core.entity.property.band_structure_analysis import (
    align_to_valence_band_maximum,
    get_band_gaps,
    get_high_symmetry_points,
    parse_eqp_crystal_kpoints,
    parse_inteqp_band_structure,
    read_number_of_valence_bands,
)
from mat3ra.notebooks_utils.ipython.entity.property.band_structure_plot import plot_band_structure

# Corners of the k-point path in 4-qe-wfn-bandstructure/bands.in
KPOINT_PATH_LABELS = ["L", "Γ", "X", "U", "Γ"]
# Minimum and maximum energy to plot (eV), relative to the valence band maximum
ENERGY_RANGE = (-13, 5)

number_of_valence_bands = read_number_of_valence_bands(Path("inteqp.inp").read_text())
band_structure = parse_inteqp_band_structure(Path("bandstructure.dat").read_text())
crystal_kpoints = parse_eqp_crystal_kpoints(Path("eqp.dat").read_text())

for method, band_gap in get_band_gaps(band_structure, number_of_valence_bands).items():
    print(f"{method} gap: {band_gap:.3f} eV")

figure = plot_band_structure(
    align_to_valence_band_maximum(band_structure, number_of_valence_bands),
    special_points=get_high_symmetry_points(band_structure, KPOINT_PATH_LABELS, crystal_kpoints),
    energy_range=ENERGY_RANGE,
)
figure.savefig("Si_bands.pdf", bbox_inches="tight")
