@echo off
REM Get current folder automatically
set "BASE_DIR=%~dp0"

REM Run Python script located in same folder
start /b "" python "%BASE_DIR%Merged Script.py"

REM Wait for process to start
ping 127.0.0.1 -n 3 >nul

REM Save PID of the latest python.exe into pids.txt in same folder
for /f "tokens=2" %%a in ('tasklist /fi "imagename eq python.exe" /fo list ^| findstr "PID"') do (
    echo %%a > "%BASE_DIR%pids.txt"
)
