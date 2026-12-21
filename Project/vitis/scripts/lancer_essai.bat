@echo off
rem Lance les trois coeurs sur la ZUBoard (voir lancer_essai.tcl). Journal : lancer_essai.log
cd /d "%~dp0"
call C:\Xilinx\Vitis\2022.2\bin\xsct.bat "%~dp0lancer_essai.tcl" > "%~dp0lancer_essai.log" 2>&1
echo Termine, voir lancer_essai.log >> "%~dp0lancer_essai.log"
