@echo off
rem V6 POC Advanced Build Script
rem This script builds the V6 POC Advanced application
rem 
rem Prerequisites:
rem - Delphi compiler (dcc32.exe or dcc64.exe) must be in PATH or BDS environment variable set
rem
rem Usage:
rem   BuildAdvanced.bat [Release|Debug]

setlocal

set CONFIG=%1
if "%CONFIG%"=="" set CONFIG=Release

echo ========================================
echo V6 POC Advanced Build Script
echo ========================================
echo Configuration: %CONFIG%
echo.

rem Set paths
set PROJECT_DIR=%~dp0..
set SOURCE_DIR=%PROJECT_DIR%\Source
set OUTPUT_DIR=%PROJECT_DIR%\Build\Output

rem Create output directory if it doesn't exist
if not exist "%OUTPUT_DIR%" mkdir "%OUTPUT_DIR%"

echo Building V6POCAdv.exe...
echo.

rem Attempt to find Delphi compiler
if exist "%BDS%\bin\dcc32.exe" (
    set DCC32=%BDS%\bin\dcc32.exe
) else (
    where dcc32.exe >nul 2>&1
    if %ERRORLEVEL% EQU 0 (
        set DCC32=dcc32.exe
    ) else (
        echo ERROR: dcc32.exe not found. Please set BDS environment variable or add Delphi to PATH.
        exit /b 1
    )
)

rem Build parameters
set BUILD_PARAMS=-B -Q

if /i "%CONFIG%"=="Debug" (
    set BUILD_PARAMS=%BUILD_PARAMS% -$D+ -$L+ -$Y+
) else (
    set BUILD_PARAMS=%BUILD_PARAMS% -$D- -$L- -$Y-
)

rem Build the project
cd /d "%PROJECT_DIR%"
"%DCC32%" %BUILD_PARAMS% V6POCAdv.dpr

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERROR: Build failed!
    exit /b 1
)

echo.
echo ========================================
echo Build completed successfully!
echo Output: %OUTPUT_DIR%
echo ========================================

endlocal
