
@echo off 
color 1e
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desintalar Microsoft Store ********** 
PowerShell -Command "AppxPackage Microsoft.WindowsStore | Remove-AppxPackage"
