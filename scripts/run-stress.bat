@echo off
echo ============================================
echo   STRESS TEST - Find Breaking Point
echo   Users: 200 | Duration: 15 min
echo ============================================

set JMETER_HOME=D:\Performance\apache-jmeter-5.6.3
set FRAMEWORK_HOME=D:\Performance Testing Framework\jmeter-perf-framework
set TIMESTAMP=%date:~-4%%date:~4,2%%date:~7,2%_%time:~0,2%%time:~3,2%
set TIMESTAMP=%TIMESTAMP: =0%
set REPORT_DIR=%FRAMEWORK_HOME%\reports\stress-%TIMESTAMP%

:: Clean previous results
if exist "%FRAMEWORK_HOME%\reports\stress-results.jtl" del "%FRAMEWORK_HOME%\reports\stress-results.jtl"

:: Increase JMeter heap for heavy load
set HEAP=-Xms1g -Xmx2g -XX:MaxMetaspaceSize=512m

:: Run stress test
%JMETER_HOME%\bin\jmeter -n -t "%FRAMEWORK_HOME%\test-plans\stress-test.jmx" -l "%FRAMEWORK_HOME%\reports\stress-results.jtl" -e -o "%REPORT_DIR%" -q "%FRAMEWORK_HOME%\config\prod.properties"

echo.
echo ============================================
echo   Stress Test Complete!
echo   Report: %REPORT_DIR%\index.html
echo ============================================

:: Open report in browser
start "" "%REPORT_DIR%\index.html"
pause
