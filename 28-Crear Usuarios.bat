
@echo off 
color 3f
title OosToM Corp
@mode con cols=50 lines=6 
echo      Espere un momento...

ECHO ********** Vamos a Crear los Usuarios *********** 
Net User "1GA-Informatica" "system1" /Add
Net User "1GB-Ingles" "english1" /Add
Net User "2GA-Informatica" "system2" /Add
Net User "2GB-Ingles" "englishb" /Add
Net User "2GC-Ingles" "englishc" /Add
Net User "2GD-Culinaria" "arte" /Add
Net User "ESTUDIANTE" "" /Add


