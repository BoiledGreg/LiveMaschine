@echo off
setlocal

rem LiveMaschine development link remover.
rem This removes only the Ableton-side directory junction.
rem It must never delete the repository source folder.

set "ABLETON_REMOTE_SCRIPTS=C:\ProgramData\Ableton\Live 12 Suite\Resources\MIDI Remote Scripts"
set "LINK_TARGET=%ABLETON_REMOTE_SCRIPTS%\LiveMaschine"

echo.
echo LiveMaschine development link remover
echo ------------------------------------
echo Link: %LINK_TARGET%
echo.

if not exist "%LINK_TARGET%" (
    echo No LiveMaschine entry exists in Ableton's Remote Scripts folder.
    echo Nothing to remove.
    echo.
    exit /b 0
)

fsutil reparsepoint query "%LINK_TARGET%" | findstr /i /c:"Mount Point" >nul 2>nul
if errorlevel 1 (
    echo ERROR: The LiveMaschine entry exists, but it does not appear to be a directory junction.
    echo Existing path: %LINK_TARGET%
    echo.
    echo Nothing was removed. This script only removes the development junction.
    echo.
    exit /b 1
)

echo Removing directory junction...
echo.
rmdir "%LINK_TARGET%"

if errorlevel 1 (
    echo.
    echo ERROR: Failed to remove the junction.
    echo.
    echo Common causes:
    echo - Ableton Live is currently using the folder.
    echo - This script was not run as Administrator.
    echo - The Ableton Remote Scripts folder is protected.
    echo.
    echo Close Ableton Live and try running this script as Administrator.
    echo.
    exit /b 1
)

echo.
echo Success.
echo Removed only the Ableton-side junction.
echo The repository was not deleted or modified.
echo.
exit /b 0
