@echo off
echo ============================================
echo   LOAD TEST - Normal Traffic Simulation
echo   Users: 50 | Duration: 10 min
echo ============================================

set JMETER_HOME=D:\Performance\apache-jmeter-5.6.3
set FRAMEWORK_HOME=D:\Performance Testing Framework\jmeter-perf-framework
set TIMESTAMP=%date:~-4%%date:~4,2%%date:~7,2%_%time:~0,2%%time:~3,2%
set TIMESTAMP=%TIMESTAMP: =0%
set REPORT_DIR=%FRAMEWORK_HOME%\reports\load-%TIMESTAMP%

:: Clean previous results
if exist "%FRAMEWORK_HOME%\reports\load-results.jtl" del "%FRAMEWORK_HOME%\reports\load-results.jtl"

:: Run load test
%JMETER_HOME%\bin\jmeter -n -t "%FRAMEWORK_HOME%\test-plans\load-test.jmx" -l "%FRAMEWORK_HOME%\reports\load-results.jtl" -e -o "%REPORT_DIR%" -q "%FRAMEWORK_HOME%\config\staging.properties"

echo.
echo ============================================
echo   Load Test Complete!
echo   Report: %REPORT_DIR%\index.html
echo ============================================

:: Open report in browser
start "" "%REPORT_DIR%\index.html"
pause
