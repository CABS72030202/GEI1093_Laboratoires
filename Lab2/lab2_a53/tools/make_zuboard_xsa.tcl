# =============================================================================
# make_zuboard_xsa.tcl  (for the instructor)
# Builds a generic .xsa for the ZUBoard 1CG: processing system only
# (Cortex-A53/R5F, LPDDR4, UART0, clocks), no PL logic and no bitstream.
# The students use this .xsa in Vitis for the Cortex-A53 part of the lab.
#
# Requirements: Vivado 2022.2 and the ZUBoard 1CG board files, installed
#               with Tools > Vivado Store > Boards, or cloned from
#               https://github.com/Avnet/bdf (pass the folder as argument).
#
# Usage (Vivado 2022.2 Tcl Shell, from the folder of this script):
#     vivado -mode batch -source make_zuboard_xsa.tcl
#     vivado -mode batch -source make_zuboard_xsa.tcl -tclargs C:/avnet/bdf
# or in the Tcl console of the Vivado GUI:
#     source C:/work/zuboard/make_zuboard_xsa.tcl
#
# Output: zuboard_ps.xsa next to this script (plus the project folder zuboard_ps/).
# If the script is pasted into the console instead of sourced, the output
# goes to %USERPROFILE%\zuboard_xsa (and not to the hidden AppData folder).
# =============================================================================

if {[info script] ne ""} {
    set script_dir [file normalize [file dirname [info script]]]
} else {
    if {[info exists env(USERPROFILE)]} { set home $env(USERPROFILE) } else { set home $env(HOME) }
    set script_dir [file normalize [file join $home zuboard_xsa]]
    file mkdir $script_dir
}
set proj_name  zuboard_ps
set proj_dir   [file join $script_dir $proj_name]
set xsa_file   [file join $script_dir ${proj_name}.xsa]

# --- 1) Board files -----------------------------------------------------------
if {[info exists argc] && $argc >= 1} {
    set bdf_path [file normalize [lindex $argv 0]]
    set_param board.repoPaths [concat [get_param board.repoPaths] [list $bdf_path]]
    puts "INFO: board file repository added: $bdf_path"
}

set bp [lindex [lsort [get_board_parts -quiet -nocase *zuboard_1cg*]] end]
if {$bp eq ""} {
    error "ZUBoard 1CG board files not found. Install them (Tools > Vivado Store > Boards)\
           or pass the Avnet/bdf folder: -tclargs <bdf_folder>"
}
puts "INFO: board part: $bp"

# --- 2) Project and block design ---------------------------------------------
create_project $proj_name $proj_dir -part xczu1cg-sbva484-1-e -force
set_property board_part $bp [current_project]

create_bd_design $proj_name
set ps_vlnv [lindex [lsort [get_ipdefs -all xilinx.com:ip:zynq_ultra_ps_e:*]] end]
set ps [create_bd_cell -type ip -vlnv $ps_vlnv zynq_ultra_ps_e_0]

# Board preset: LPDDR4, UART0 on MIO 10..11, clocks, MIO pins
apply_bd_automation -rule xilinx.com:bd_rule:zynq_ultra_ps_e \
    -config {apply_board_preset "1"} $ps

# PS only: remove the AXI master ports (their clocks would be unconnected)
# and keep pl_clk0 = 100 MHz, the same PL clock as the students' designs.
set_property -dict [list \
    CONFIG.PSU__USE__M_AXI_GP0 {0} \
    CONFIG.PSU__USE__M_AXI_GP1 {0} \
    CONFIG.PSU__USE__M_AXI_GP2 {0} \
    CONFIG.PSU__FPGA_PL0_ENABLE {1} \
    CONFIG.PSU__CRL_APB__PL0_REF_CTRL__FREQMHZ {100} \
] $ps

validate_bd_design
save_bd_design

# --- 3) Wrapper and output products -------------------------------------------
set bd_file [get_files ${proj_name}.bd]
generate_target all $bd_file
set wrapper [make_wrapper -files $bd_file -top]
add_files -norecurse $wrapper
set_property top ${proj_name}_wrapper [current_fileset]
update_compile_order -fileset sources_1

# --- 4) Pre-synthesis export: the PS needs no bitstream -----------------------
write_hw_platform -fixed -force -file $xsa_file

puts "============================================================"
puts " XSA written: $xsa_file"
puts " Vitis: File > New > Application Project > Create a new"
puts "        platform from hardware (XSA) > psu_cortexa53_0"
puts "============================================================"
