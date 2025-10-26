@echo off
title App Locker (Folder)
color 0a
setlocal enabledelayedexpansion

:: Enable ANSI escape codes
for /F "delims=" %%E in ('echo prompt $E^| cmd') do set "ESC=%%E"

:: Prompt for working directory
echo.
set /p directory="Enter the full path to your folder (e.g., Desktop, Documents): "
cd /d "%directory%" || (
    echo !ESC![31mInvalid path. Please check and try again.!ESC![0m
    pause
    exit
)

:: Set password (only once)
cls
echo !ESC![32mSet your password:!ESC![0m
set /p password="> "

:Menu
cls
Title Menu
echo.
echo !ESC![31m ================================================= !ESC![0m
echo !ESC![32m   1) Lock a folder!ESC![0m
echo !ESC![33m   2) Unlock a folder!ESC![0m
echo !ESC![36m   3) Exit app!ESC![0m
echo !ESC![31m ================================================= !ESC![0m
echo.

<nul set /p "=!ESC![35mEnter your choice (1/2/3): !ESC![0m"
choice /c 123 /n >nul
set "opt=%errorlevel%"

if "%opt%"=="1" goto LockFolder
if "%opt%"=="2" goto UnlockFolder
if "%opt%"=="3" exit

:LockFolder
cls
title Locking a Folder
color 0a
echo !ESC![36mEnter the full path of the folder to lock:!ESC![0m
set /p FolderPath="> "
if not exist "%FolderPath%" (
    echo !ESC![31mFolder not found! Try again.!ESC![0m
    pause
    goto Menu
)
attrib +h "%FolderPath%"
echo !ESC![32mFolder locked successfully!ESC![0m
pause
goto Menu

:UnlockFolder
cls
title Unlocking a Folder
color 0a
echo !ESC![36mEnter your password:!ESC![0m
set /p inputPass="> "

if "%inputPass%"=="%password%" (
    echo !ESC![36mEnter the full path of the folder to unlock:!ESC![0m
    set /p FolderToShow="> "
    if not exist "%FolderToShow%" (
        echo !ESC![31mFolder not found! Try again.!ESC![0m
        pause
        goto Menu
    )
    attrib -h "%FolderToShow%"
    echo !ESC![32mFolder unlocked successfully!ESC![0m
) else (
    echo !ESC![31mIncorrect password!ESC![0m
)
pause
goto Menu