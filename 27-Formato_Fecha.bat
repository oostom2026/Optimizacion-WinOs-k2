
@echo off 
color 3f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Formato de Fecha y Hora *********** 
PowerShell -Command "Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name 'ShowSecondsInSystemClock' -Value 1"
PowerShell -Command "Set-ItemProperty -Path 'HKCU:\Control Panel\International' -Name 'sTimeFormat' -Value 'h:mm:ss tt'"
PowerShell -Command "Set-ItemProperty -Path 'HKCU:\Control Panel\International' -Name 'sShortDate' -Value 'dddd, d MMMM yyyy'"
"