@echo off
echo ============================================
echo   SMOKE TEST - Quick Sanity Check
echo   Users: 2 | Duration: 1 min
echo ============================================

set JMETER_HOME=D:\Performance\apache-jmeter-5.6.3
set FRAMEWORK_HOME=D:\Performance Testing Framework\jmeter-perf-framework
set TIMESTAMP=%date:~-4%%date:~4,2%%date:~7,2%_%time:~0,2%%time:~3,2%
set TIMESTAMP=%TIMESTAMP: =0%
set REPORT_DIR=%FRAMEWORK_HOME%\reports\smoke-%TIMESTAMP%

:: Clean previous results
if exist "%FRAMEWORK_HOME%\reports\smoke-results.jtl" del "%FRAMEWORK_HOME%\reports\smoke-results.jtl"

:: Run smoke test
%JMETER_HOME%\bin\jmeter -n -t "%FRAMEWORK_HOME%\test-plans\smoke-test.jmx" -l "%FRAMEWORK_HOME%\reports\smoke-results.jtl" -e -o "%REPORT_DIR%" -q "%FRAMEWORK_HOME%\config\dev.properties"

echo.
echo ============================================
echo   Smoke Test Complete!
echo   Report: %REPORT_DIR%\index.html
echo ============================================

:: Open report in browser
start "" "%REPORT_DIR%\index.html"
pause
