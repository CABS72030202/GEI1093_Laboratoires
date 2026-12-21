@echo off
cd /d "%~dp0"
call C:\Xilinx\Vitis\2022.2\bin\xsct.bat "%~dp0lire_phy.tcl" > "%~dp0lire_phy.log" 2>&1
echo Termine >> "%~dp0lire_phy.log"
