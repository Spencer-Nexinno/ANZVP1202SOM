@echo off
rem ANZVP1202SOM PMBus regulator program + verify (TI USB-TO-GPIO2 adapter)
rem Usage:  program_regulators.cmd [options]
rem   program_regulators.cmd -VerifyOnly     read-only configuration check
rem   program_regulators.cmd -DryRun         show what would be written
rem   program_regulators.cmd                  program + STORE_USER_ALL + verify
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0program_regulators.ps1" %*
exit /b %ERRORLEVEL%
