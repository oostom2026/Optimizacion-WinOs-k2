
@echo off 
color 3f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desintalar Microsoft.BingWeather *********** 
PowerShell -Command "Get-AppxPackage Microsoft.BingWeather | Remove-AppxPackage"