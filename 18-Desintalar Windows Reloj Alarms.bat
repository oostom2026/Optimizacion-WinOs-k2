
@echo off 
color 3f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desintalar Windows Alarms *********** 
PowerShell -Command "Get-AppxPackage *windowsalarms* | Remove-AppxPackage"
