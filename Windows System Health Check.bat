@echo off
title Windows System Health Check

echo ============================================
echo     Running System File Checker (SFC)
echo ============================================
sfc /scannow
echo.
echo SFC scan completed.
echo.
echo Run DISM 
echo.
pause

echo ============================================
echo     Running DISM /ScanHealth
echo ============================================
DISM /online /cleanup-image /scanhealth
echo.
echo DISM ScanHealth completed.
echo.

echo ============================================
echo     Running DISM /RestoreHealth
echo ============================================
DISM /online /cleanup-image /restorehealth
echo.
echo DISM RestoreHealth completed.
echo.
pause

echo.
echo ============================================
echo      All scans completed successfully.
echo ============================================
pause
exit
