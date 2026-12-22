@echo off
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js 20 or newer is required. Install it from https://nodejs.org/ and try again.
  pause
  exit /b 1
)
if exist .env (
  node --env-file=.env server.mjs
) else (
  node server.mjs
)
pause
