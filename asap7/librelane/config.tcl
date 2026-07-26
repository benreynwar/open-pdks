# ASAP7 process configuration for LibreLane.

if { ![info exists ::env(STD_CELL_LIBRARY)] } {
    set ::env(STD_CELL_LIBRARY) asap7sc7p5t
}

set ::env(VDD_PIN) "VDD"
set ::env(GND_PIN) "VSS"

set ::env(TECH_LEFS) [dict create]
dict set ::env(TECH_LEFS) "*" \
    "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/lef/asap7_tech_1x_201209.lef"

set ::env(PRIMARY_GDSII_STREAMOUT_TOOL) "klayout"
set ::env(KLAYOUT_TECH) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/asap7.lyt"
set ::env(KLAYOUT_PROPERTIES) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/asap7.lyp"
set ::env(KLAYOUT_DRC_RUNSET) \
    "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/asap7.lydrc"

# These IPVT corners correspond directly to the official RVT Liberty files.
set ::env(DEFAULT_CORNER) "nom_tt_025C_0v70"
set ::env(STA_CORNERS) "\
    min_ff_000C_0v77 \
    nom_tt_025C_0v70 \
    max_ss_100C_0v63 \
"

# ASAP7 ORFS examples use 10 ps in flow/designs/asap7/mock-cpu/constraint.sdc,
# lines 40 and 45, and 20 ps in flow/designs/asap7/jpeg/jpeg_postCTS_14nm.sdc,
# lines 151-152. Use the more conservative value. Both paths are in
# The-OpenROAD-Project/OpenROAD-flow-scripts revision
# aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c.
set ::env(CLOCK_UNCERTAINTY_CONSTRAINT) 0.02

# The ASAP7 Liberty tables use 1 ps units and include 20 ps as an input-slew
# point (libs.ref/asap7sc7p5t/lib/
# asap7sc7p5t_INVBUF_RVT_TT_nldm_220122.lib, lines 44 and 75). Choosing that
# exact table point avoids interpolation and reflects ASAP7's timing scale.
set ::env(CLOCK_TRANSITION_CONSTRAINT) 0.02

# ASAP7 does not provide an OCV derating policy. Use LibreLane's established
# 5% compatibility default from librelane/config/pdk_compat.py, revision
# 0f39aab99009d4a81ee3f863f0da9ca2f0b43a99, lines 327-328.
set ::env(TIME_DERATING_CONSTRAINT) 5

# A 20% IO delay follows the ASAP7 ORFS setup shown in
# The-OpenROAD-Project/OpenROAD-flow-scripts/flow/designs/asap7/aes/constraint.sdc,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, line 4.
set ::env(IO_DELAY_CONSTRAINT) 20

# ORFS reserves M1 for standard-cell access and limits signal routing to M7.
set ::env(RT_MIN_LAYER) "M2"
set ::env(RT_MAX_LAYER) "M7"

# Clock routing bounds and the 0.25 capacity reduction follow
# The-OpenROAD-Project/OpenROAD-flow-scripts/flow/platforms/asap7/config.mk,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 65-70.
set ::env(RT_CLOCK_MIN_LAYER) "M4"
set ::env(RT_CLOCK_MAX_LAYER) "M7"
# LibreLane applies these positionally to M1-M9 and Pad.
set ::env(GRT_LAYER_ADJUSTMENTS) \
    "0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25"

# The IO layers follow the experimental ORFS OpenLane adapter at
# The-OpenROAD-Project/OpenROAD-flow-scripts/flow/platforms/asap7/openlane/config.tcl,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 141-143.
set ::env(IO_PIN_H_LAYER) "M4"
set ::env(IO_PIN_V_LAYER) "M5"

# The official technology LEF does not contain interconnect RC values.
# Values copied from The-OpenROAD-Project/OpenROAD-flow-scripts/flow/platforms/asap7/setRC.tcl,
# revision aaf99bfae2bd77848e9778e902d0f4b4c8e1f11c, lines 1-9 and 14-22.
set ::env(LAYERS_RC) [dict create]
dict set ::env(LAYERS_RC) "*" M1 res 7.04175E-02
dict set ::env(LAYERS_RC) "*" M1 cap 1e-10
dict set ::env(LAYERS_RC) "*" M2 res 2.97127E-02
dict set ::env(LAYERS_RC) "*" M2 cap 1.74942E-01
dict set ::env(LAYERS_RC) "*" M3 res 3.12870E-02
dict set ::env(LAYERS_RC) "*" M3 cap 1.55554E-01
dict set ::env(LAYERS_RC) "*" M4 res 1.80365E-02
dict set ::env(LAYERS_RC) "*" M4 cap 1.78475E-01
dict set ::env(LAYERS_RC) "*" M5 res 1.89935E-02
dict set ::env(LAYERS_RC) "*" M5 cap 1.64264E-01
dict set ::env(LAYERS_RC) "*" M6 res 1.18796E-02
dict set ::env(LAYERS_RC) "*" M6 cap 1.87426E-01
dict set ::env(LAYERS_RC) "*" M7 res 1.25096E-02
dict set ::env(LAYERS_RC) "*" M7 cap 1.62979E-01
dict set ::env(LAYERS_RC) "*" M8 res 8.44765E-03
dict set ::env(LAYERS_RC) "*" M8 cap 1.03962E-01
dict set ::env(LAYERS_RC) "*" M9 res 8.89556E-03
dict set ::env(LAYERS_RC) "*" M9 cap 9.28446E-02

set ::env(VIAS_R) [dict create]
dict set ::env(VIAS_R) "*" V1 res 1.72E-02
dict set ::env(VIAS_R) "*" V2 res 1.72E-02
dict set ::env(VIAS_R) "*" V3 res 1.72E-02
dict set ::env(VIAS_R) "*" V4 res 1.18E-02
dict set ::env(VIAS_R) "*" V5 res 1.18E-02
dict set ::env(VIAS_R) "*" V6 res 8.20E-03
dict set ::env(VIAS_R) "*" V7 res 8.20E-03
dict set ::env(VIAS_R) "*" V8 res 6.30E-03
dict set ::env(VIAS_R) "*" V9 res 6.30E-03

set ::env(RCX_RULESETS) [dict create]
dict set ::env(RCX_RULESETS) "*" \
    "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/rcx_patterns.rules"
