@echo off
echo ============================================
echo   RUNNING ALL PERFORMANCE TESTS
echo ============================================
echo.

echo [1/3] Running Smoke Test...
call "%~dp0run-smoke.bat"

echo [2/3] Running Load Test...
call "%~dp0run-load.bat"

echo [3/3] Running Stress Test...
call "%~dp0run-stress.bat"

echo.
echo ============================================
echo   ALL TESTS COMPLETE!
echo   Check reports folder for results.
echo ============================================
pause
