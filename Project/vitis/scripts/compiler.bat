@echo off
rem Recompile les applications (voir compiler.tcl). Journal : compiler.log
cd /d "%~dp0"
call C:\Xilinx\Vitis\2022.2\bin\xsct.bat "%~dp0compiler.tcl" > "%~dp0compiler.log" 2>&1
echo Termine, voir compiler.log >> "%~dp0compiler.log"
