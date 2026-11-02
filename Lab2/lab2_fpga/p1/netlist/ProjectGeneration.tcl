# Note: This file is produced automatically, and will be overwritten the next
# time you press "Generate" in System Generator. 
#


namespace eval ::xilinx::dsp::planaheaddriver {
	set VHDL2008Support 1
	set AnalyzeTiming 1
	set AnalyzeTimingNumPaths {10000}
	set AnalyzeTimingPostImplementation 0
	set AnalyzeTimingPostSynthesis 1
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
	set IP_Name {fibonnaci}
	set IP_Revision {424533278}
	set IP_Socket_IP {0}
	set IP_Socket_IP_Proj_Path {}
	set IP_Vendor_Text {User Company}
	set IP_Version_Text {1.0}
	set ImplStrategyName {Vivado Implementation Defaults}
	set PostProjectCreationProc {dsp_package_for_vivado_ip_integrator}
	set Project {fibonnaci}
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
		{{fibonnaci_entity_declarations.vhd} -lib {xil_defaultlib}}
		{{fibonnaci.vhd} -lib {xil_defaultlib}}
		{{fibonnaci_clock.xdc}}
		{{fibonnaci.xdc}}
	}
	set SimPeriod 1e-08
	set SimTime 1e-06
	set SimulationTime {1210.00000000 ns}
	set SynthStrategyName {Vivado Synthesis Defaults}
	set SynthesisTool {Vivado}
	set TargetDir {C:/Users/lefebvyo/Desktop/TempsReel/netlist}
	set TopLevelModule {fibonnaci}
	set TopLevelSimulinkHandle 9.00024
	set VHDLLib {xil_defaultlib}
	set TopLevelPortInterface {}
	dict set TopLevelPortInterface en Name {en}
	dict set TopLevelPortInterface en Type Bool
	dict set TopLevelPortInterface en ArithmeticType xlUnsigned
	dict set TopLevelPortInterface en BinaryPoint 0
	dict set TopLevelPortInterface en Width 1
	dict set TopLevelPortInterface en DatFile {labo2_part1_fibonnaci_en.dat}
	dict set TopLevelPortInterface en IconText {en}
	dict set TopLevelPortInterface en Direction in
	dict set TopLevelPortInterface en Period 1
	dict set TopLevelPortInterface en Interface 0
	dict set TopLevelPortInterface en InterfaceName {}
	dict set TopLevelPortInterface en InterfaceString {DATA}
	dict set TopLevelPortInterface en ClockDomain {fibonnaci}
	dict set TopLevelPortInterface en Locs {}
	dict set TopLevelPortInterface en IOStandard {}
	dict set TopLevelPortInterface n Name {n}
	dict set TopLevelPortInterface n Type UFix_8_0
	dict set TopLevelPortInterface n ArithmeticType xlUnsigned
	dict set TopLevelPortInterface n BinaryPoint 0
	dict set TopLevelPortInterface n Width 8
	dict set TopLevelPortInterface n DatFile {labo2_part1_fibonnaci_n.dat}
	dict set TopLevelPortInterface n IconText { n}
	dict set TopLevelPortInterface n Direction in
	dict set TopLevelPortInterface n Period 1
	dict set TopLevelPortInterface n Interface 0
	dict set TopLevelPortInterface n InterfaceName {}
	dict set TopLevelPortInterface n InterfaceString {DATA}
	dict set TopLevelPortInterface n ClockDomain {fibonnaci}
	dict set TopLevelPortInterface n Locs {}
	dict set TopLevelPortInterface n IOStandard {}
	dict set TopLevelPortInterface fibonnaci_output Name {fibonnaci_output}
	dict set TopLevelPortInterface fibonnaci_output Type Fix_48_0
	dict set TopLevelPortInterface fibonnaci_output ArithmeticType xlSigned
	dict set TopLevelPortInterface fibonnaci_output BinaryPoint 0
	dict set TopLevelPortInterface fibonnaci_output Width 48
	dict set TopLevelPortInterface fibonnaci_output DatFile {labo2_part1_fibonnaci_fibonnaci_output.dat}
	dict set TopLevelPortInterface fibonnaci_output IconText {Fibonnaci_output}
	dict set TopLevelPortInterface fibonnaci_output Direction out
	dict set TopLevelPortInterface fibonnaci_output Period 1
	dict set TopLevelPortInterface fibonnaci_output Interface 0
	dict set TopLevelPortInterface fibonnaci_output InterfaceName {}
	dict set TopLevelPortInterface fibonnaci_output InterfaceString {DATA}
	dict set TopLevelPortInterface fibonnaci_output ClockDomain {fibonnaci}
	dict set TopLevelPortInterface fibonnaci_output Locs {}
	dict set TopLevelPortInterface fibonnaci_output IOStandard {}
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
	dict set TopLevelPortInterface clk ClockDomain {fibonnaci}
	dict set TopLevelPortInterface clk Locs {}
	dict set TopLevelPortInterface clk IOStandard {}
	dict set TopLevelPortInterface clk AssociatedInterfaces {}
	dict set TopLevelPortInterface clk AssociatedResets {}
	set MemoryMappedPort {}
}

source SgPaProject.tcl
::xilinx::dsp::planaheadworker::dsp_create_project