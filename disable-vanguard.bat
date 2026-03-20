@echo off

mode con:cols=52 lines=12

:: Check for admin rights
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting administrative privileges...
    powershell -Command "Start-Process cmd -ArgumentList '/c \"%~f0\"' -Verb RunAs"
    exit /b
)

:: Run the reg file
regedit /s "%~dp0Disable.reg"

:: Ask user for action
echo What would you like to do?
echo [1] Restart
echo [2] Shutdown
echo [3] Exit
choice /c 123 /n /m "Press 1 to Restart, 2 to Shut Down, or 3 to Exit: "

if %errorlevel%==1 (
    echo Restarting...
    shutdown /r /t 0
) else if %errorlevel%==2 (
    echo Shutting Down...
    shutdown /s /t 0
) else if %errorlevel%==3 (
    exit
)