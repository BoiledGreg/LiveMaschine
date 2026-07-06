@echo off
setlocal

rem LiveMaschine development link installer.
rem This creates a directory junction so Ableton loads the Remote Script
rem directly from this repository during development.

set "REPO_ROOT=C:\Users\beake\LiveMaschine"
set "SCRIPT_SOURCE=%REPO_ROOT%\src\LiveMaschine"
set "ABLETON_REMOTE_SCRIPTS=C:\ProgramData\Ableton\Live 12 Suite\Resources\MIDI Remote Scripts"
set "LINK_TARGET=%ABLETON_REMOTE_SCRIPTS%\LiveMaschine"

echo.
echo LiveMaschine development link installer
echo --------------------------------------
echo Repository: %REPO_ROOT%
echo Source:     %SCRIPT_SOURCE%
echo Link:       %LINK_TARGET%
echo.

if not exist "%REPO_ROOT%\" (
    echo ERROR: Repository folder was not found.
    echo Expected: %REPO_ROOT%
    echo.
    exit /b 1
)

if not exist "%SCRIPT_SOURCE%\" (
    echo ERROR: Remote Script source folder was not found.
    echo Expected: %SCRIPT_SOURCE%
    echo.
    exit /b 1
)

if not exist "%ABLETON_REMOTE_SCRIPTS%\" (
    echo ERROR: Ableton Remote Scripts folder was not found.
    echo Expected: %ABLETON_REMOTE_SCRIPTS%
    echo.
    echo Check that Ableton Live 12 Suite is installed in this location.
    echo.
    exit /b 1
)

if exist "%LINK_TARGET%" (
    echo ERROR: A LiveMaschine entry already exists in Ableton's Remote Scripts folder.
    echo Existing path: %LINK_TARGET%
    echo.
    echo Details:
    dir /al "%ABLETON_REMOTE_SCRIPTS%" | findstr /i "LiveMaschine" 2>nul
    dir "%LINK_TARGET%" 2>nul
    echo.
    echo Nothing was changed. Remove or rename the existing entry yourself, then run this script again.
    echo.
    exit /b 1
)

echo Creating directory junction...
echo.
mklink /J "%LINK_TARGET%" "%SCRIPT_SOURCE%"

if errorlevel 1 (
    echo.
    echo ERROR: Failed to create the junction.
    echo.
    echo Common causes:
    echo - This script was not run as Administrator.
    echo - The Ableton Remote Scripts folder is protected.
    echo - A LiveMaschine file, folder, or link already exists at the target path.
    echo.
    echo Try right-clicking this script and choosing "Run as administrator".
    echo.
    exit /b 1
)

echo.
echo Success.
echo Ableton will now load LiveMaschine directly from:
echo %SCRIPT_SOURCE%
echo.
echo Restart Ableton Live, then select LiveMaschine as a Control Surface.
echo.
exit /b 0
