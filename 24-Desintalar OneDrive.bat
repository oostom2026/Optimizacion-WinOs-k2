
@echo off 
color 3f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desintalar OneDriveSetup.exe /uninstall *********** 
PowerShell -Command "& $env:SystemRoot\System32\OneDriveSetup.exe /uninstall"
