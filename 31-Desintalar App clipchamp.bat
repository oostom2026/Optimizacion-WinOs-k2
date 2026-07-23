
@echo off 
color 3f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desintalar Clipchamp *********** 
powershell -ExecutionPolicy Bypass -Command "Get-AppxPackage | Where-Object {$_.Name -Like '*Clipchamp*'} | Remove-AppxPackage"
