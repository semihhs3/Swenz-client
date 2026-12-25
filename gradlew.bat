@echo off
setlocal
set V=8.7
set BASE=%USERPROFILE%\.gradle\swenz-dist
if not exist "%BASE%\gradle-%V%\bin\gradle.bat" (
  powershell -NoProfile -Command "$ErrorActionPreference='Stop'; New-Item -ItemType Directory -Force '%BASE%' | Out-Null; Invoke-WebRequest 'https://services.gradle.org/distributions/gradle-%V%-bin.zip' -OutFile '%BASE%\gradle.zip'; Expand-Archive -Force '%BASE%\gradle.zip' '%BASE%'"
  if errorlevel 1 exit /b 1
)
cd /d "%~dp0"
call "%BASE%\gradle-%V%\bin\gradle.bat" %*
