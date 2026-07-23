
@echo off 
color 3f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desintalar Microsoft.Windows.DevHome*********** 
PowerShell -Command "Remove-AppxPackage -Package Microsoft.Windows.DevHome_0.1601.561.0_x64__8wekyb3d8bbwe"