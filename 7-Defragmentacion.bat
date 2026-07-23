
@echo off 
color 5f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Activar la Defragmentacion
PowerShell -Command "Optimize-Volume -DriveLetter C -Defrag -Verbose"
defrag C: /U /V