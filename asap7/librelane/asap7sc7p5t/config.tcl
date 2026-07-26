# ASAP7 RVT 7.5-track standard-cell configuration for LibreLane.

set ::env(SCL_POWER_PINS) "VDD"
set ::env(SCL_GROUND_PINS) "VSS"

set lib_root \
    "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(STD_CELL_LIBRARY)/lib"

set ::env(LIB) [dict create]
dict set ::env(LIB) "min_*" "\
    $lib_root/asap7sc7p5t_AO_RVT_FF_nldm_211120.lib \
    $lib_root/asap7sc7p5t_INVBUF_RVT_FF_nldm_220122.lib \
    $lib_root/asap7sc7p5t_OA_RVT_FF_nldm_211120.lib \
    $lib_root/asap7sc7p5t_SEQ_RVT_FF_nldm_220123.lib \
    $lib_root/asap7sc7p5t_SIMPLE_RVT_FF_nldm_211120.lib \
"
dict set ::env(LIB) "nom_*" "\
    $lib_root/asap7sc7p5t_AO_RVT_TT_nldm_211120.lib \
    $lib_root/asap7sc7p5t_INVBUF_RVT_TT_nldm_220122.lib \
    $lib_root/asap7sc7p5t_OA_RVT_TT_nldm_211120.lib \
    $lib_root/asap7sc7p5t_SEQ_RVT_TT_nldm_220123.lib \
    $lib_root/asap7sc7p5t_SIMPLE_RVT_TT_nldm_211120.lib \
"
dict set ::env(LIB) "max_*" "\
    $lib_root/asap7sc7p5t_AO_RVT_SS_nldm_211120.lib \
    $lib_root/asap7sc7p5t_INVBUF_RVT_SS_nldm_220122.lib \
    $lib_root/asap7sc7p5t_OA_RVT_SS_nldm_211120.lib \
    $lib_root/asap7sc7p5t_SEQ_RVT_SS_nldm_220123.lib \
    $lib_root/asap7sc7p5t_SIMPLE_RVT_SS_nldm_211120.lib \
"

set view_root \
    "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(STD_CELL_LIBRARY)"
set ::env(CELL_LEFS) [glob "$view_root/lef/*.lef"]
set ::env(CELL_GDS) [glob "$view_root/gds/*.gds"]
set ::env(CELL_VERILOG_MODELS) [glob "$view_root/verilog/*.v"]
set ::env(CELL_CDLS) [glob "$view_root/cdl/*.cdl"]

set config_root \
    "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/$::env(STD_CELL_LIBRARY)"
set ::env(SYNTH_EXCLUDED_CELL_FILE) "$config_root/synth_excluded.cells"
set ::env(PNR_EXCLUDED_CELL_FILE) "$config_root/pnr_excluded.cells"
set ::env(FP_TRACKS_TCL) "$config_root/make_tracks.tcl"
set ::env(DEFAULT_PDN_CFG) "$config_root/pdn.tcl"

# Buffer and tie defaults come from
# The-OpenROAD-Project/OpenROAD-flow-scripts/flow/platforms/asap7/config.mk,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 125-136.
# Their LibreLane pin mappings come from The-OpenROAD-Project/
# OpenROAD-flow-scripts/flow/platforms/asap7/openlane/asap7sc7p5t/config.tcl,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 38-44.
set ::env(SYNTH_DRIVING_CELL) "BUFx2_ASAP7_75t_R/Y"
set ::env(SYNTH_BUFFER_CELL) "BUFx2_ASAP7_75t_R/A/Y"
set ::env(SYNTH_TIEHI_CELL) "TIEHIx1_ASAP7_75t_R/H"
set ::env(SYNTH_TIELO_CELL) "TIELOx1_ASAP7_75t_R/L"

# The fanout limit follows The-OpenROAD-Project/OpenROAD-flow-scripts/
# flow/designs/asap7/cva6/constraint.sdc, revision
# aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, line 37.
set ::env(MAX_FANOUT_CONSTRAINT) 10

# The output load follows ABC_LOAD_IN_FF in
# The-OpenROAD-Project/OpenROAD-flow-scripts/flow/platforms/asap7/config.mk,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 27-30.
# Both values are in femtofarads.
set ::env(OUTPUT_CAP_LOAD) 3.898

# Placement padding follows the native ORFS defaults in
# The-OpenROAD-Project/OpenROAD-flow-scripts/flow/scripts/variables.yaml,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 564-588.
set ::env(GPL_CELL_PADDING) 0
set ::env(DPL_CELL_PADDING) 0

# The placement site and tap cell come from
# The-OpenROAD-Project/OpenROAD-flow-scripts/flow/platforms/asap7/config.mk,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 33-35 and 138-141.
# The endcap choice comes from The-OpenROAD-Project/OpenROAD-flow-scripts/
# flow/platforms/asap7/openlane/asap7sc7p5t/config.tcl, revision
# aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 28-36.
set ::env(PLACE_SITE) "asap7sc7p5t"
set ::env(WELLTAP_CELL) "TAPCELL_ASAP7_75t_R"
set ::env(ENDCAP_CELL) "TAPCELL_ASAP7_75t_R"
# The tap spacing follows The-OpenROAD-Project/OpenROAD-flow-scripts/flow/platforms/asap7/openRoad/tapcell.tcl,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 5 and 9-10.
# LibreLane interprets FP_TAPCELL_DIST in micrometres.
set ::env(FP_TAPCELL_DIST) 25

# The full filler list comes from
# The-OpenROAD-Project/OpenROAD-flow-scripts/flow/platforms/asap7/config.mk,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 109-115.
# LibreLane requires a separate decap list, derived as its decap subset.
set ::env(FILL_CELLS) "\
    FILLERxp5_ASAP7_75t_R \
    FILLER_ASAP7_75t_R \
    DECAPx1_ASAP7_75t_R \
    DECAPx2_ASAP7_75t_R \
    DECAPx4_ASAP7_75t_R \
    DECAPx6_ASAP7_75t_R \
    DECAPx10_ASAP7_75t_R \
"
set ::env(DECAP_CELLS) "\
    DECAPx1_ASAP7_75t_R \
    DECAPx2_ASAP7_75t_R \
    DECAPx4_ASAP7_75t_R \
    DECAPx6_ASAP7_75t_R \
    DECAPx10_ASAP7_75t_R \
"
# Physical-only cells are inserted after global placement and must not receive
# the standard-cell padding applied during placement.
set ::env(CELL_PAD_EXCLUDE) "\
    TAPCELL_ASAP7_75t_R \
    FILLER* \
    DECAP* \
"

# The CTS buffer comes from The-OpenROAD-Project/OpenROAD-flow-scripts/
# flow/platforms/asap7/openlane/asap7sc7p5t/config.tcl, revision
# aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 46-66.
set ::env(CTS_ROOT_BUFFER) "BUFx4_ASAP7_75t_R"
set ::env(CTS_CLK_BUFFERS) "BUFx4_ASAP7_75t_R"
