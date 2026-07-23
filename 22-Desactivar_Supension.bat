
@echo off 
color 0c
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Desactivar la Suspensión en Windows

PowerShell powercfg -change -standby-timeout-ac 0
PowerShell powercfg -change -standby-timeout-dc 0

# Obtener el GUID del plan de energía activo
$plan = powercfg /GetActiveScheme | Select-String -Pattern "\((.*?)\)" | ForEach-Object { $_.Matches.Groups[1].Value }

# Desactivar el apagado automático del monitor
powercfg /Change monitor-timeout-ac 0
powercfg /Change monitor-timeout-dc 0

# Aplicar los cambios al plan de energía activo
powercfg /SetACValueIndex $plan SUB_VIDEO VIDEOIDLE 0
powercfg /SetDCValueIndex $plan SUB_VIDEO VIDEOIDLE 0
