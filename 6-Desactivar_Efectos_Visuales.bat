
@echo off 
color 20
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desactivar_Efectos_Visuales********** 
PowerShell Set-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects' -Name 'VisualFXSetting' -Value 2

$performanceOptions = Get-WmiObject -Class Win32_SystemDriver -Property DisplayName, StartMode | Where-Object {$_.DisplayName -eq "Performance Options"}

ECHO ********** Desactivar todos los efectos visuales

$performanceOptions.StartMode = 2
$performanceOptions.Put()

ECHO **********  Desactivar transparencia en ventanas
Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\DWM" -Name ColorizationGlassAttribute -Value 0

ECHO ********** Reiniciar el proceso DWM para aplicar los cambios
Stop-Process -Name dwm -Force
Start-Process -FilePath "C:\Windows\System32\dwm.exe"

