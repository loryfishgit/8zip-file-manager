@echo off
setlocal EnableDelayedExpansion

if "%1"=="" goto help

set CMD=%1
shift

if "%CMD%"=="--help" goto help
if "%CMD%"=="--extract" goto extract
if "%CMD%"=="--add" goto add
if "%CMD%"=="--create" goto add
if "%CMD%"=="--cript" goto cript

echo Unknown command.
goto help

:extract
if "%1"=="" (
    echo Please specify a ZIP file.
    exit /b
)

set ZIP=%1
set DEST=%~n1

echo Extracting "%ZIP%" to "%DEST%"...
powershell -NoLogo -NoProfile -Command "Expand-Archive -Path '%ZIP%' -DestinationPath '%DEST%' -Force"
echo Done.
exit /b

:add
if "%1"=="" (
    echo Please specify the ZIP archive name.
    exit /b
)

set ZIP=%1
shift

echo Creating ZIP archive "%ZIP%"...
powershell -NoLogo -NoProfile -Command "Compress-Archive -Path %* -DestinationPath '%ZIP%' -Force"
echo Done.
exit /b

:cript
if "%1"=="" (
    echo Please specify a ZIP file to cript.
    exit /b
)

set FILE=%1

if not exist "%FILE%" (
    echo File not found.
    exit /b
)

set NAME=%~n1
set EXT=%~x1

if /I not "%EXT%"==".zip" (
    echo Only ZIP files can be cript-ed.
    exit /b
)

ren "%FILE%" "%NAME%.8zc"
echo File renamed to "%NAME%.8zc"
echo Rename it back to .zip to open it
exit /b

:help
echo.
echo 8zip (8z) - Minimal ZIP CLI
echo.
echo Usage:
echo   8z --help
echo   8z --extract archive.zip
echo   8z --add archive.zip file1 file2
echo   8z --create archive.zip file1 file2
echo   8z --cript archive.zip
echo.
exit /b
