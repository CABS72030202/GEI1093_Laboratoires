@echo off
cd /d "%~dp0"
call C:\Xilinx\Vitis\2022.2\bin\xsct.bat "%~dp0stats_ethernet.tcl" > "%~dp0stats_ethernet.log" 2>&1
echo Termine >> "%~dp0stats_ethernet.log"
