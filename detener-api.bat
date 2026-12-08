@echo off
setlocal
set "ROOT=%~dp0"
if exist "%ROOT%logs\supervisor.pid" (
  for /f "usebackq delims=" %%P in ("%ROOT%logs\supervisor.pid") do taskkill /PID %%P /T /F >nul 2>&1
  del /q "%ROOT%logs\supervisor.pid" >nul 2>&1
)
if exist "%ROOT%logs\server.pid" (
  for /f "usebackq delims=" %%P in ("%ROOT%logs\server.pid") do taskkill /PID %%P /T /F >nul 2>&1
  del /q "%ROOT%logs\server.pid" >nul 2>&1
)
echo API detenida correctamente.
