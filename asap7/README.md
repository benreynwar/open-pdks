# ASAP7 open-pdks Integration

This integration installs the ASAP7 process and RVT 7.5-track standard-cell
collateral.

## Licensing

Except where noted below, the ORFS-derived files are redistributed under the
BSD-3-Clause licence. Its complete text is in
`asap7/LICENSES/ORFS-BSD-3-Clause.txt`.

The KLayout DRC runset contains its own BSD-2-Clause licence and copyright
notice, retained verbatim in the installed file.

The process PDK and standard-cell repositories retain their own upstream
licences, which are installed alongside their collateral.

## OpenROAD-flow-scripts Collateral

The files below are copied or derived from
`The-OpenROAD-Project/OpenROAD-flow-scripts` at revision
`aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c`.

### `asap7/klayout/asap7.lyp`

Source: `flow/platforms/asap7/KLayout/asap7.lyp`

Copied with a provenance comment.

### `asap7/klayout/asap7.lyt`

Source: `flow/platforms/asap7/KLayout/asap7.lyt`

Adapted to the installed open-pdks path. The ORFS-relative technology LEF
reference is removed because the consuming flow supplies installed LEFs.

### `asap7/klayout/asap7.lydrc`

Source: `flow/platforms/asap7/drc/asap7.lydrc`

Its DRC rules are unchanged. The input-GDS and report variable names are
adapted to LibreLane's generic KLayout DRC interface. The runset retains its
upstream BSD-2-Clause licence.

### `asap7/librelane/asap7sc7p5t/tracks.info`

Source: `flow/platforms/asap7/openRoad/make_tracks.tcl`

Converted to LibreLane's track information format with a provenance comment.

### `asap7/librelane/asap7sc7p5t/pdn.tcl`

Source:
`flow/platforms/asap7/openRoad/pdn/grid_strategy-M1-M2-M5-M6.tcl`

Copied with a provenance comment.

### `asap7/librelane/asap7sc7p5t/physical_cells.v`

Source: `flow/platforms/asap7/verilog/stdcell/empty.v`

Copied with a provenance comment. It supplies empty behavioral models for
physical-only tap, filler, and decap cells so post-layout simulation can
elaborate the P&R netlist.

### `asap7/librelane/asap7sc7p5t/synth_excluded.cells`

Source: `flow/platforms/asap7/openlane/asap7sc7p5t/no_synth.cells`

Renamed for LibreLane. `ASYNC_DFFHx1_ASAP7_75t_R` is removed because the cell
is absent from the pinned official RVT Liberty files.

### `asap7/librelane/asap7sc7p5t/pnr_excluded.cells`

Source: `flow/platforms/asap7/config.mk`

Derived from the ORFS `DONT_USE_CELLS` patterns.

### `asap7/librelane/rcx_patterns.rules`

Source: `flow/platforms/asap7/rcx_patterns.rules`

Copied without modification for post-route OpenRCX extraction.

### `asap7/librelane/config.tcl`

Sources:

- `flow/platforms/asap7/config.mk`
- `flow/platforms/asap7/openlane/config.tcl`
- `flow/platforms/asap7/setRC.tcl`

Each group of derived process-level values identifies its exact source lines
in the file.

### `asap7/librelane/asap7sc7p5t/config.tcl`

Sources:

- `flow/platforms/asap7/config.mk`
- `flow/platforms/asap7/openlane/asap7sc7p5t/config.tcl`
- `flow/platforms/asap7/openRoad/tapcell.tcl`

Each group of derived cell roles and physical defaults identifies its exact
source lines in the file.
