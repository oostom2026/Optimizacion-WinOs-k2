
@echo off 
color 3f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desintalar Cortana *********** 
PowerShell -Command "AppxPackage Microsoft.549981C3F5F10 | Remove-AppxPackage"
