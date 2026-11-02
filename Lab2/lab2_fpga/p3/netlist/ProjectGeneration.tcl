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
	set IP_Name {DP32}
	set IP_Revision {424533778}
	set IP_Socket_IP {0}
	set IP_Socket_IP_Proj_Path {}
	set IP_Vendor_Text {User Company}
	set IP_Version_Text {1.0}
	set ImplStrategyName {Vivado Implementation Defaults}
	set PostProjectCreationProc {dsp_package_for_vivado_ip_integrator}
	set Project {dp32}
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
		{{xpm_c5c3a1_vivado.mem}}
		{{xpm_f756c2_vivado.mem}}
		{{xpm_7caa39_vivado.mem}}
		{{xpm_5b1710_vivado.mem}}
		{{xpm_54315b_vivado.mem}}
		{{xpm_1ec84e_vivado.mem}}
		{{xpm_6b8a33_vivado.mem}}
		{{xpm_6d4632_vivado.mem}}
		{{xpm_9900e5_vivado.mem}}
		{{xpm_10f071_vivado.mem}}
		{{xpm_38f7e4_vivado.mem}}
		{{xpm_fcb7a5_vivado.mem}}
		{{xpm_98236f_vivado.mem}}
		{{xpm_358e13_vivado.mem}}
		{{xpm_03e0ce_vivado.mem}}
		{{xpm_36d7ac_vivado.mem}}
		{{dp32_entity_declarations.vhd} -lib {xil_defaultlib}}
		{{dp32.vhd} -lib {xil_defaultlib}}
		{{dp32_clock.xdc}}
		{{dp32.xdc}}
	}
	set SimPeriod 1e-08
	set SimTime 1e-06
	set SimulationTime {1210.00000000 ns}
	set SynthStrategyName {Vivado Synthesis Defaults}
	set SynthesisTool {Vivado}
	set TargetDir {C:/Users/lefebvyo/Desktop/TempsReel/netlist}
	set TopLevelModule {dp32}
	set TopLevelSimulinkHandle 702
	set VHDLLib {xil_defaultlib}
	set TopLevelPortInterface {}
	dict set TopLevelPortInterface rst_in Name {rst_in}
	dict set TopLevelPortInterface rst_in Type Bool
	dict set TopLevelPortInterface rst_in ArithmeticType xlUnsigned
	dict set TopLevelPortInterface rst_in BinaryPoint 0
	dict set TopLevelPortInterface rst_in Width 1
	dict set TopLevelPortInterface rst_in DatFile {labo2_part3_dp32_rst_in.dat}
	dict set TopLevelPortInterface rst_in IconText {rst_in}
	dict set TopLevelPortInterface rst_in Direction in
	dict set TopLevelPortInterface rst_in Period 1
	dict set TopLevelPortInterface rst_in Interface 0
	dict set TopLevelPortInterface rst_in InterfaceName {}
	dict set TopLevelPortInterface rst_in InterfaceString {DATA}
	dict set TopLevelPortInterface rst_in ClockDomain {dp32}
	dict set TopLevelPortInterface rst_in Locs {}
	dict set TopLevelPortInterface rst_in IOStandard {}
	dict set TopLevelPortInterface in_x Name {in_x}
	dict set TopLevelPortInterface in_x Type UFix_1_0
	dict set TopLevelPortInterface in_x ArithmeticType xlUnsigned
	dict set TopLevelPortInterface in_x BinaryPoint 0
	dict set TopLevelPortInterface in_x Width 1
	dict set TopLevelPortInterface in_x DatFile {labo2_part3_dp32_in_x.dat}
	dict set TopLevelPortInterface in_x IconText {in_x}
	dict set TopLevelPortInterface in_x Direction in
	dict set TopLevelPortInterface in_x Period 1
	dict set TopLevelPortInterface in_x Interface 0
	dict set TopLevelPortInterface in_x InterfaceName {}
	dict set TopLevelPortInterface in_x InterfaceString {DATA}
	dict set TopLevelPortInterface in_x ClockDomain {dp32}
	dict set TopLevelPortInterface in_x Locs {}
	dict set TopLevelPortInterface in_x IOStandard {}
	dict set TopLevelPortInterface en_in Name {en_in}
	dict set TopLevelPortInterface en_in Type Bool
	dict set TopLevelPortInterface en_in ArithmeticType xlUnsigned
	dict set TopLevelPortInterface en_in BinaryPoint 0
	dict set TopLevelPortInterface en_in Width 1
	dict set TopLevelPortInterface en_in DatFile {labo2_part3_dp32_en_in.dat}
	dict set TopLevelPortInterface en_in IconText {en_in}
	dict set TopLevelPortInterface en_in Direction in
	dict set TopLevelPortInterface en_in Period 1
	dict set TopLevelPortInterface en_in Interface 0
	dict set TopLevelPortInterface en_in InterfaceName {}
	dict set TopLevelPortInterface en_in InterfaceString {DATA}
	dict set TopLevelPortInterface en_in ClockDomain {dp32}
	dict set TopLevelPortInterface en_in Locs {}
	dict set TopLevelPortInterface en_in IOStandard {}
	dict set TopLevelPortInterface o_x1 Name {o_x1}
	dict set TopLevelPortInterface o_x1 Type Fix_36_16
	dict set TopLevelPortInterface o_x1 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x1 BinaryPoint 16
	dict set TopLevelPortInterface o_x1 Width 36
	dict set TopLevelPortInterface o_x1 DatFile {labo2_part3_dp32_o_x1.dat}
	dict set TopLevelPortInterface o_x1 IconText {o_x1}
	dict set TopLevelPortInterface o_x1 Direction out
	dict set TopLevelPortInterface o_x1 Period 1
	dict set TopLevelPortInterface o_x1 Interface 0
	dict set TopLevelPortInterface o_x1 InterfaceName {}
	dict set TopLevelPortInterface o_x1 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x1 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x1 Locs {}
	dict set TopLevelPortInterface o_x1 IOStandard {}
	dict set TopLevelPortInterface o_x10 Name {o_x10}
	dict set TopLevelPortInterface o_x10 Type Fix_36_16
	dict set TopLevelPortInterface o_x10 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x10 BinaryPoint 16
	dict set TopLevelPortInterface o_x10 Width 36
	dict set TopLevelPortInterface o_x10 DatFile {labo2_part3_dp32_o_x10.dat}
	dict set TopLevelPortInterface o_x10 IconText {o_x10}
	dict set TopLevelPortInterface o_x10 Direction out
	dict set TopLevelPortInterface o_x10 Period 1
	dict set TopLevelPortInterface o_x10 Interface 0
	dict set TopLevelPortInterface o_x10 InterfaceName {}
	dict set TopLevelPortInterface o_x10 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x10 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x10 Locs {}
	dict set TopLevelPortInterface o_x10 IOStandard {}
	dict set TopLevelPortInterface o_x11 Name {o_x11}
	dict set TopLevelPortInterface o_x11 Type Fix_36_16
	dict set TopLevelPortInterface o_x11 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x11 BinaryPoint 16
	dict set TopLevelPortInterface o_x11 Width 36
	dict set TopLevelPortInterface o_x11 DatFile {labo2_part3_dp32_o_x11.dat}
	dict set TopLevelPortInterface o_x11 IconText {o_x11}
	dict set TopLevelPortInterface o_x11 Direction out
	dict set TopLevelPortInterface o_x11 Period 1
	dict set TopLevelPortInterface o_x11 Interface 0
	dict set TopLevelPortInterface o_x11 InterfaceName {}
	dict set TopLevelPortInterface o_x11 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x11 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x11 Locs {}
	dict set TopLevelPortInterface o_x11 IOStandard {}
	dict set TopLevelPortInterface o_x12 Name {o_x12}
	dict set TopLevelPortInterface o_x12 Type Fix_36_16
	dict set TopLevelPortInterface o_x12 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x12 BinaryPoint 16
	dict set TopLevelPortInterface o_x12 Width 36
	dict set TopLevelPortInterface o_x12 DatFile {labo2_part3_dp32_o_x12.dat}
	dict set TopLevelPortInterface o_x12 IconText {o_x12}
	dict set TopLevelPortInterface o_x12 Direction out
	dict set TopLevelPortInterface o_x12 Period 1
	dict set TopLevelPortInterface o_x12 Interface 0
	dict set TopLevelPortInterface o_x12 InterfaceName {}
	dict set TopLevelPortInterface o_x12 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x12 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x12 Locs {}
	dict set TopLevelPortInterface o_x12 IOStandard {}
	dict set TopLevelPortInterface o_x13 Name {o_x13}
	dict set TopLevelPortInterface o_x13 Type Fix_36_16
	dict set TopLevelPortInterface o_x13 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x13 BinaryPoint 16
	dict set TopLevelPortInterface o_x13 Width 36
	dict set TopLevelPortInterface o_x13 DatFile {labo2_part3_dp32_o_x13.dat}
	dict set TopLevelPortInterface o_x13 IconText {o_x13}
	dict set TopLevelPortInterface o_x13 Direction out
	dict set TopLevelPortInterface o_x13 Period 1
	dict set TopLevelPortInterface o_x13 Interface 0
	dict set TopLevelPortInterface o_x13 InterfaceName {}
	dict set TopLevelPortInterface o_x13 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x13 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x13 Locs {}
	dict set TopLevelPortInterface o_x13 IOStandard {}
	dict set TopLevelPortInterface o_x14 Name {o_x14}
	dict set TopLevelPortInterface o_x14 Type Fix_36_16
	dict set TopLevelPortInterface o_x14 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x14 BinaryPoint 16
	dict set TopLevelPortInterface o_x14 Width 36
	dict set TopLevelPortInterface o_x14 DatFile {labo2_part3_dp32_o_x14.dat}
	dict set TopLevelPortInterface o_x14 IconText {o_x14}
	dict set TopLevelPortInterface o_x14 Direction out
	dict set TopLevelPortInterface o_x14 Period 1
	dict set TopLevelPortInterface o_x14 Interface 0
	dict set TopLevelPortInterface o_x14 InterfaceName {}
	dict set TopLevelPortInterface o_x14 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x14 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x14 Locs {}
	dict set TopLevelPortInterface o_x14 IOStandard {}
	dict set TopLevelPortInterface o_x15 Name {o_x15}
	dict set TopLevelPortInterface o_x15 Type Fix_36_16
	dict set TopLevelPortInterface o_x15 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x15 BinaryPoint 16
	dict set TopLevelPortInterface o_x15 Width 36
	dict set TopLevelPortInterface o_x15 DatFile {labo2_part3_dp32_o_x15.dat}
	dict set TopLevelPortInterface o_x15 IconText {o_x15}
	dict set TopLevelPortInterface o_x15 Direction out
	dict set TopLevelPortInterface o_x15 Period 1
	dict set TopLevelPortInterface o_x15 Interface 0
	dict set TopLevelPortInterface o_x15 InterfaceName {}
	dict set TopLevelPortInterface o_x15 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x15 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x15 Locs {}
	dict set TopLevelPortInterface o_x15 IOStandard {}
	dict set TopLevelPortInterface o_x16 Name {o_x16}
	dict set TopLevelPortInterface o_x16 Type Fix_36_16
	dict set TopLevelPortInterface o_x16 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x16 BinaryPoint 16
	dict set TopLevelPortInterface o_x16 Width 36
	dict set TopLevelPortInterface o_x16 DatFile {labo2_part3_dp32_o_x16.dat}
	dict set TopLevelPortInterface o_x16 IconText {o_x16}
	dict set TopLevelPortInterface o_x16 Direction out
	dict set TopLevelPortInterface o_x16 Period 1
	dict set TopLevelPortInterface o_x16 Interface 0
	dict set TopLevelPortInterface o_x16 InterfaceName {}
	dict set TopLevelPortInterface o_x16 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x16 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x16 Locs {}
	dict set TopLevelPortInterface o_x16 IOStandard {}
	dict set TopLevelPortInterface o_x2 Name {o_x2}
	dict set TopLevelPortInterface o_x2 Type Fix_36_16
	dict set TopLevelPortInterface o_x2 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x2 BinaryPoint 16
	dict set TopLevelPortInterface o_x2 Width 36
	dict set TopLevelPortInterface o_x2 DatFile {labo2_part3_dp32_o_x2.dat}
	dict set TopLevelPortInterface o_x2 IconText {o_x2}
	dict set TopLevelPortInterface o_x2 Direction out
	dict set TopLevelPortInterface o_x2 Period 1
	dict set TopLevelPortInterface o_x2 Interface 0
	dict set TopLevelPortInterface o_x2 InterfaceName {}
	dict set TopLevelPortInterface o_x2 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x2 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x2 Locs {}
	dict set TopLevelPortInterface o_x2 IOStandard {}
	dict set TopLevelPortInterface o_x3 Name {o_x3}
	dict set TopLevelPortInterface o_x3 Type Fix_36_16
	dict set TopLevelPortInterface o_x3 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x3 BinaryPoint 16
	dict set TopLevelPortInterface o_x3 Width 36
	dict set TopLevelPortInterface o_x3 DatFile {labo2_part3_dp32_o_x3.dat}
	dict set TopLevelPortInterface o_x3 IconText {o_x3}
	dict set TopLevelPortInterface o_x3 Direction out
	dict set TopLevelPortInterface o_x3 Period 1
	dict set TopLevelPortInterface o_x3 Interface 0
	dict set TopLevelPortInterface o_x3 InterfaceName {}
	dict set TopLevelPortInterface o_x3 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x3 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x3 Locs {}
	dict set TopLevelPortInterface o_x3 IOStandard {}
	dict set TopLevelPortInterface o_x4 Name {o_x4}
	dict set TopLevelPortInterface o_x4 Type Fix_36_16
	dict set TopLevelPortInterface o_x4 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x4 BinaryPoint 16
	dict set TopLevelPortInterface o_x4 Width 36
	dict set TopLevelPortInterface o_x4 DatFile {labo2_part3_dp32_o_x4.dat}
	dict set TopLevelPortInterface o_x4 IconText {o_x4}
	dict set TopLevelPortInterface o_x4 Direction out
	dict set TopLevelPortInterface o_x4 Period 1
	dict set TopLevelPortInterface o_x4 Interface 0
	dict set TopLevelPortInterface o_x4 InterfaceName {}
	dict set TopLevelPortInterface o_x4 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x4 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x4 Locs {}
	dict set TopLevelPortInterface o_x4 IOStandard {}
	dict set TopLevelPortInterface o_x5 Name {o_x5}
	dict set TopLevelPortInterface o_x5 Type Fix_36_16
	dict set TopLevelPortInterface o_x5 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x5 BinaryPoint 16
	dict set TopLevelPortInterface o_x5 Width 36
	dict set TopLevelPortInterface o_x5 DatFile {labo2_part3_dp32_o_x5.dat}
	dict set TopLevelPortInterface o_x5 IconText {o_x5}
	dict set TopLevelPortInterface o_x5 Direction out
	dict set TopLevelPortInterface o_x5 Period 1
	dict set TopLevelPortInterface o_x5 Interface 0
	dict set TopLevelPortInterface o_x5 InterfaceName {}
	dict set TopLevelPortInterface o_x5 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x5 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x5 Locs {}
	dict set TopLevelPortInterface o_x5 IOStandard {}
	dict set TopLevelPortInterface o_x6 Name {o_x6}
	dict set TopLevelPortInterface o_x6 Type Fix_36_16
	dict set TopLevelPortInterface o_x6 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x6 BinaryPoint 16
	dict set TopLevelPortInterface o_x6 Width 36
	dict set TopLevelPortInterface o_x6 DatFile {labo2_part3_dp32_o_x6.dat}
	dict set TopLevelPortInterface o_x6 IconText {o_x6}
	dict set TopLevelPortInterface o_x6 Direction out
	dict set TopLevelPortInterface o_x6 Period 1
	dict set TopLevelPortInterface o_x6 Interface 0
	dict set TopLevelPortInterface o_x6 InterfaceName {}
	dict set TopLevelPortInterface o_x6 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x6 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x6 Locs {}
	dict set TopLevelPortInterface o_x6 IOStandard {}
	dict set TopLevelPortInterface o_x7 Name {o_x7}
	dict set TopLevelPortInterface o_x7 Type Fix_36_16
	dict set TopLevelPortInterface o_x7 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x7 BinaryPoint 16
	dict set TopLevelPortInterface o_x7 Width 36
	dict set TopLevelPortInterface o_x7 DatFile {labo2_part3_dp32_o_x7.dat}
	dict set TopLevelPortInterface o_x7 IconText {o_x7}
	dict set TopLevelPortInterface o_x7 Direction out
	dict set TopLevelPortInterface o_x7 Period 1
	dict set TopLevelPortInterface o_x7 Interface 0
	dict set TopLevelPortInterface o_x7 InterfaceName {}
	dict set TopLevelPortInterface o_x7 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x7 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x7 Locs {}
	dict set TopLevelPortInterface o_x7 IOStandard {}
	dict set TopLevelPortInterface o_x8 Name {o_x8}
	dict set TopLevelPortInterface o_x8 Type Fix_36_16
	dict set TopLevelPortInterface o_x8 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x8 BinaryPoint 16
	dict set TopLevelPortInterface o_x8 Width 36
	dict set TopLevelPortInterface o_x8 DatFile {labo2_part3_dp32_o_x8.dat}
	dict set TopLevelPortInterface o_x8 IconText {o_x8}
	dict set TopLevelPortInterface o_x8 Direction out
	dict set TopLevelPortInterface o_x8 Period 1
	dict set TopLevelPortInterface o_x8 Interface 0
	dict set TopLevelPortInterface o_x8 InterfaceName {}
	dict set TopLevelPortInterface o_x8 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x8 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x8 Locs {}
	dict set TopLevelPortInterface o_x8 IOStandard {}
	dict set TopLevelPortInterface o_x9 Name {o_x9}
	dict set TopLevelPortInterface o_x9 Type Fix_36_16
	dict set TopLevelPortInterface o_x9 ArithmeticType xlSigned
	dict set TopLevelPortInterface o_x9 BinaryPoint 16
	dict set TopLevelPortInterface o_x9 Width 36
	dict set TopLevelPortInterface o_x9 DatFile {labo2_part3_dp32_o_x9.dat}
	dict set TopLevelPortInterface o_x9 IconText {o_x9}
	dict set TopLevelPortInterface o_x9 Direction out
	dict set TopLevelPortInterface o_x9 Period 1
	dict set TopLevelPortInterface o_x9 Interface 0
	dict set TopLevelPortInterface o_x9 InterfaceName {}
	dict set TopLevelPortInterface o_x9 InterfaceString {DATA}
	dict set TopLevelPortInterface o_x9 ClockDomain {dp32}
	dict set TopLevelPortInterface o_x9 Locs {}
	dict set TopLevelPortInterface o_x9 IOStandard {}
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
	dict set TopLevelPortInterface clk ClockDomain {dp32}
	dict set TopLevelPortInterface clk Locs {}
	dict set TopLevelPortInterface clk IOStandard {}
	dict set TopLevelPortInterface clk AssociatedInterfaces {}
	dict set TopLevelPortInterface clk AssociatedResets {}
	set MemoryMappedPort {}
}

source SgPaProject.tcl
::xilinx::dsp::planaheadworker::dsp_create_project