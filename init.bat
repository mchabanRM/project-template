@echo off
REM Project Initialization Script (Windows)
REM Run this at the start of each development session
REM
REM Based on: https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents

echo === Starting Development Environment ===
echo.

REM Check if we're in the right directory
if not exist "CLAUDE.md" (
    echo ERROR: CLAUDE.md not found. Are you in the project root?
    exit /b 1
)

REM Install dependencies (uncomment and modify for your tech stack)
REM if not exist "node_modules" (
REM     echo Installing dependencies...
REM     npm install
REM )

REM Start development server (uncomment and modify for your tech stack)
REM echo Starting dev server...
REM start /B npm run dev >nul 2>nul
REM timeout /t 5 /nobreak >nul

REM Verify build (uncomment and modify for your tech stack)
REM echo Verifying build...
REM call npx tsc --noEmit >nul 2>nul
REM if %ERRORLEVEL%==0 ( echo Build: OK ) else ( echo WARNING: Build has errors )

echo.
echo === Environment Ready ===
echo.
echo Next steps:
echo   1. Read claude-progress.txt for current state
echo   2. Read features.json for next feature to implement
echo   3. Begin work on ONE feature
echo.
