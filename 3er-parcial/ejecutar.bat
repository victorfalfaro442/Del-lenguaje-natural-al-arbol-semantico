@echo off
set "SCRIPT_DIR=%~dp0"
cd /d "%SCRIPT_DIR%.."
python "%SCRIPT_DIR%extractor_reglas_3er_parcial.py"
pause
