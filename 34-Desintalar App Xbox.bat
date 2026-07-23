
@echo off 
color 3f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desintalar Xbox *********** 
powershell -ExecutionPolicy Bypass -Command "Get-AppxPackage Microsoft.Xbox.TCUI | Remove-AppxPackage" powershell -ExecutionPolicy Bypass -Command "Get-AppxPackage Microsoft.XboxGameOverlay | Remove-AppxPackage" powershell -ExecutionPolicy Bypass -Command "Get-AppxPackage Microsoft.XboxGamingOverlay | Remove-AppxPackage" powershell -ExecutionPolicy Bypass -Command "Get-AppxPackage Microsoft.XboxIdentityProvider | Remove-AppxPackage" powershell -ExecutionPolicy Bypass -Command "Get-AppxPackage Microsoft.XboxSpeechToTextOverlay | Remove-AppxPackage"

pause