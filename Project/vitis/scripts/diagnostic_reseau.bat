@echo off
cd /d "%~dp0"
call C:\Xilinx\Vitis\2022.2\bin\xsct.bat "%~dp0diagnostic_reseau.tcl" > "%~dp0diagnostic_reseau.log" 2>&1
echo Termine >> "%~dp0diagnostic_reseau.log"
