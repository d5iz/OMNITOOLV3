@echo off
color 4
title omnitoolv2

:top
cls
set /p input= username:
if %input%==omni goto pass
if not %input%==omni goto wronguser

:pass
set /p input= password:
if %input%==pass goto menu
if not %input%==pass goto wrongpass

:wronguser
echo wrong login
pause
goto top

:wrongpass
echo wrong login
pause
goto top




:menu
cls
chcp 65001
cls                                                                                                       
echo       • ▌ ▄ ·.  ▐ ▄ ▪  ▄▄▄▄▄            ▄▄▌  
echo ▪     ·██ ▐███▪•█▌▐███ •██  ▪     ▪     ██•  
echo  ▄█▀▄ ▐█ ▌▐▌▐█·▐█▐▐▌▐█· ▐█.▪ ▄█▀▄  ▄█▀▄ ██▪  
echo ▐█▌.▐▌██ ██▌▐█▌██▐█▌▐█▌ ▐█▌·▐█▌.▐▌▐█▌.▐▌▐█▌▐▌
echo  ▀█▄▀▪▀▀  █▪▀▀▀▀▀ █▪▀▀▀ ▀▀▀  ▀█▄▀▪ ▀█▄▀▪.▀▀▀ 
echo made by @d5iz on cord
echo.
echo my nga type 1 for discord tools
echo my nga type 2 for networkin nd shi
echo nd type 3 to go
set /p input= option:
if %input%==1 goto discord
if %input%==2 goto network
if %input%==3 exit

:discord
@echo off
cls
echo features


:network
@echo off
cls
echo features