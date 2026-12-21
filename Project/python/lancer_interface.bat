@echo off
rem Lance l interface avec la carte (192.168.1.10). Journal des erreurs : lancer_interface.log
cd /d "%~dp0"
where python > "%~dp0lancer_interface.log" 2>&1
python interface.py -c >> "%~dp0lancer_interface.log" 2>&1
