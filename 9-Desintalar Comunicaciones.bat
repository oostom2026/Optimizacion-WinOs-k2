
@echo off 
color 3f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desintalar Comunicaciones *********** 
PowerShell -Command "Get-AppxPackage *windowscommunicationsapps* | Remove-AppxPackage"
