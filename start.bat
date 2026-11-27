@echo off
cd /d "%~dp0"
for %%I in ("%~dp0..") do set "ROOT=%%~fI"
set "JAVA_HOME=%ROOT%\tools\jdk-17.0.20.1+1"
set "MAVEN_HOME=%ROOT%\tools\apache-maven-3.9.9"
set "PATH=%JAVA_HOME%\bin;%MAVEN_HOME%\bin;%PATH%"
if not exist "%JAVA_HOME%\bin\java.exe" (
  echo JAVA not found: %JAVA_HOME%
  pause
  exit /b 1
)
echo JAVA_HOME=%JAVA_HOME%
echo HTTPS: https://localhost:8443
call "%MAVEN_HOME%\bin\mvn.cmd" spring-boot:run
pause
