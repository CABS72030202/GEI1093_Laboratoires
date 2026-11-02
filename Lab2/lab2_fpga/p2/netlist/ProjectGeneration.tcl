# Note: This file is produced automatically, and will be overwritten the next
# time you press "Generate" in System Generator. 
#


namespace eval ::xilinx::dsp::planaheaddriver {
	set VHDL2008Support 1
	set Compilation {IP Catalog}
	set CompilationFlow {IP}
	set CreateInterfaceDocument {off}
	set DSPDevice {xczu1cg}
	set DSPFamily {zynquplus}
	set DSPPackage {sbva484}
	set DSPSpeed {-1-e}
	set FPGAClockPeriod 10
	set GenerateTestBench 0
	set HDLLanguage {vhdl}
	set IPOOCCacheRootPath {C:/Users/lefebvyo/AppData/Local/Xilinx/Sysgen/SysgenVivado/win64.o/ip}
	set IP_Auto_Infer {1}
	set IP_Categories_Text {Vitis Model Composer}
	set IP_Common_Repos {0}
	set IP_Description {}
	set IP_Dir {}
	set IP_Library_Text {VMC}
	set IP_LifeCycle_Menu {1}
	set IP_Logo {sysgen_icon_100.png}
	set IP_Name {Newton_Rhapson}
	set IP_Revision {424533656}
	set IP_Socket_IP {0}
	set IP_Socket_IP_Proj_Path {}
	set IP_Vendor_Text {User Company}
	set IP_Version_Text {1.0}
	set ImplStrategyName {Vivado Implementation Defaults}
	set PostProjectCreationProc {dsp_package_for_vivado_ip_integrator}
	set Project {newton_rhapson}
	set ProjectFiles {
		{{conv_pkg.vhd} -lib {xil_defaultlib}}
		{{synth_reg.vhd} -lib {xil_defaultlib}}
		{{synth_reg_w_init.vhd} -lib {xil_defaultlib}}
		{{srl17e.vhd} -lib {xil_defaultlib}}
		{{srl33e.vhd} -lib {xil_defaultlib}}
		{{synth_reg_reg.vhd} -lib {xil_defaultlib}}
		{{single_reg_w_init.vhd} -lib {xil_defaultlib}}
		{{xlclockdriver_rd.vhd} -lib {xil_defaultlib}}
		{{vivado_ip.tcl}}
		{{xpm_bc3bbe_vivado.mem}}
		{{newton_rhapson_entity_declarations.vhd} -lib {xil_defaultlib}}
		{{newton_rhapson.vhd} -lib {xil_defaultlib}}
		{{newton_rhapson_clock.xdc}}
		{{newton_rhapson.xdc}}
	}
	set SimPeriod 1e-08
	set SimTime 1e-06
	set SimulationTime {1210.00000000 ns}
	set SynthStrategyName {Vivado Synthesis Defaults}
	set SynthesisTool {Vivado}
	set TargetDir {C:/Users/lefebvyo/Desktop/TempsReel/netlist}
	set TopLevelModule {newton_rhapson}
	set TopLevelSimulinkHandle 215
	set VHDLLib {xil_defaultlib}
	set TopLevelPortInterface {}
	dict set TopLevelPortInterface nbite Name {nbite}
	dict set TopLevelPortInterface nbite Type UFix_8_0
	dict set TopLevelPortInterface nbite ArithmeticType xlUnsigned
	dict set TopLevelPortInterface nbite BinaryPoint 0
	dict set TopLevelPortInterface nbite Width 8
	dict set TopLevelPortInterface nbite DatFile {labo2_part2_newton_rhapson_nbite.dat}
	dict set TopLevelPortInterface nbite IconText {nbite}
	dict set TopLevelPortInterface nbite Direction in
	dict set TopLevelPortInterface nbite Period 1
	dict set TopLevelPortInterface nbite Interface 0
	dict set TopLevelPortInterface nbite InterfaceName {}
	dict set TopLevelPortInterface nbite InterfaceString {DATA}
	dict set TopLevelPortInterface nbite ClockDomain {newton_rhapson}
	dict set TopLevelPortInterface nbite Locs {}
	dict set TopLevelPortInterface nbite IOStandard {}
	dict set TopLevelPortInterface i_en Name {i_en}
	dict set TopLevelPortInterface i_en Type Bool
	dict set TopLevelPortInterface i_en ArithmeticType xlUnsigned
	dict set TopLevelPortInterface i_en BinaryPoint 0
	dict set TopLevelPortInterface i_en Width 1
	dict set TopLevelPortInterface i_en DatFile {labo2_part2_newton_rhapson_i_en.dat}
	dict set TopLevelPortInterface i_en IconText {i_en}
	dict set TopLevelPortInterface i_en Direction in
	dict set TopLevelPortInterface i_en Period 1
	dict set TopLevelPortInterface i_en Interface 0
	dict set TopLevelPortInterface i_en InterfaceName {}
	dict set TopLevelPortInterface i_en InterfaceString {DATA}
	dict set TopLevelPortInterface i_en ClockDomain {newton_rhapson}
	dict set TopLevelPortInterface i_en Locs {}
	dict set TopLevelPortInterface i_en IOStandard {}
	dict set TopLevelPortInterface i_b Name {i_b}
	dict set TopLevelPortInterface i_b Type UFix_32_16
	dict set TopLevelPortInterface i_b ArithmeticType xlUnsigned
	dict set TopLevelPortInterface i_b BinaryPoint 16
	dict set TopLevelPortInterface i_b Width 32
	dict set TopLevelPortInterface i_b DatFile {labo2_part2_newton_rhapson_i_b.dat}
	dict set TopLevelPortInterface i_b IconText {i_B}
	dict set TopLevelPortInterface i_b Direction in
	dict set TopLevelPortInterface i_b Period 1
	dict set TopLevelPortInterface i_b Interface 0
	dict set TopLevelPortInterface i_b InterfaceName {}
	dict set TopLevelPortInterface i_b InterfaceString {DATA}
	dict set TopLevelPortInterface i_b ClockDomain {newton_rhapson}
	dict set TopLevelPortInterface i_b Locs {}
	dict set TopLevelPortInterface i_b IOStandard {}
	dict set TopLevelPortInterface i_a Name {i_a}
	dict set TopLevelPortInterface i_a Type Fix_32_16
	dict set TopLevelPortInterface i_a ArithmeticType xlSigned
	dict set TopLevelPortInterface i_a BinaryPoint 16
	dict set TopLevelPortInterface i_a Width 32
	dict set TopLevelPortInterface i_a DatFile {labo2_part2_newton_rhapson_i_a.dat}
	dict set TopLevelPortInterface i_a IconText {i_A}
	dict set TopLevelPortInterface i_a Direction in
	dict set TopLevelPortInterface i_a Period 1
	dict set TopLevelPortInterface i_a Interface 0
	dict set TopLevelPortInterface i_a InterfaceName {}
	dict set TopLevelPortInterface i_a InterfaceString {DATA}
	dict set TopLevelPortInterface i_a ClockDomain {newton_rhapson}
	dict set TopLevelPortInterface i_a Locs {}
	dict set TopLevelPortInterface i_a IOStandard {}
	dict set TopLevelPortInterface gateway_out Name {gateway_out}
	dict set TopLevelPortInterface gateway_out Type Fix_33_16
	dict set TopLevelPortInterface gateway_out ArithmeticType xlSigned
	dict set TopLevelPortInterface gateway_out BinaryPoint 16
	dict set TopLevelPortInterface gateway_out Width 33
	dict set TopLevelPortInterface gateway_out DatFile {labo2_part2_newton_rhapson_gateway_out.dat}
	dict set TopLevelPortInterface gateway_out IconText {Gateway Out}
	dict set TopLevelPortInterface gateway_out Direction out
	dict set TopLevelPortInterface gateway_out Period 1
	dict set TopLevelPortInterface gateway_out Interface 0
	dict set TopLevelPortInterface gateway_out InterfaceName {}
	dict set TopLevelPortInterface gateway_out InterfaceString {DATA}
	dict set TopLevelPortInterface gateway_out ClockDomain {newton_rhapson}
	dict set TopLevelPortInterface gateway_out Locs {}
	dict set TopLevelPortInterface gateway_out IOStandard {}
	dict set TopLevelPortInterface clk Name {clk}
	dict set TopLevelPortInterface clk Type -
	dict set TopLevelPortInterface clk ArithmeticType xlUnsigned
	dict set TopLevelPortInterface clk BinaryPoint 0
	dict set TopLevelPortInterface clk Width 1
	dict set TopLevelPortInterface clk DatFile {}
	dict set TopLevelPortInterface clk Direction in
	dict set TopLevelPortInterface clk Period 1
	dict set TopLevelPortInterface clk Interface 6
	dict set TopLevelPortInterface clk InterfaceName {}
	dict set TopLevelPortInterface clk InterfaceString {CLOCK}
	dict set TopLevelPortInterface clk ClockDomain {newton_rhapson}
	dict set TopLevelPortInterface clk Locs {}
	dict set TopLevelPortInterface clk IOStandard {}
	dict set TopLevelPortInterface clk AssociatedInterfaces {}
	dict set TopLevelPortInterface clk AssociatedResets {}
	set MemoryMappedPort {}
}

source SgPaProject.tcl
::xilinx::dsp::planaheadworker::dsp_create_project