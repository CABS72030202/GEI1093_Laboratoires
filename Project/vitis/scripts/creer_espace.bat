@echo off
rem Cree l espace de travail Vitis complet (voir creer_espace.tcl). Journal : creer_espace.log
cd /d "%~dp0"
call C:\Xilinx\Vitis\2022.2\bin\xsct.bat "%~dp0creer_espace.tcl" > "%~dp0creer_espace.log" 2>&1
echo Termine, voir creer_espace.log >> "%~dp0creer_espace.log"
