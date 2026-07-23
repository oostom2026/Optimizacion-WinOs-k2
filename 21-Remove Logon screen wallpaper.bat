
@echo off 
color 0c
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Remove Logon screen wallpaper **********

REG ADD "HKLM\SOFTWARE\Policies\Microsoft\Windows\System" /v "DisableLogonBackgroundImage" /t REG_DWORD /d 1 /ff