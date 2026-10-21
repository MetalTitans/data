@echo off
rem Check unit files for legal designs: Metal Titans' unit verifier, as
rem verify.txt describes. The work is done by verify.ps1 beside this file.
rem
rem   verify.bat <file> [<file> ...] [--options <UnitVerifierOptions.xml>] [--out <report>]
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0verify.ps1" %*
exit /b %ERRORLEVEL%
