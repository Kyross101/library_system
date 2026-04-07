@echo off
:: ================================================
:: deploy.bat — Library Management System
:: Quick Git deploy script for Windows
:: Usage: Double-click or run from project folder
:: ================================================

title Library Management System — Deploy

:: Check if git is installed
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Git is not installed or not in PATH.
    echo Download Git from: https://git-scm.com/download/win
    pause
    exit /b 1
)

:: Check if inside a git repo
git rev-parse --is-inside-work-tree >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] This folder is not a Git repository.
    echo Run "git init" first, or make sure you're in the right folder.
    pause
    exit /b 1
)

echo.
echo ============================================
echo   Library Management System — Git Deploy
echo ============================================
echo.

:: Show current status
echo [INFO] Current Git status:
git status --short
echo.

:: Ask for commit message
set /p COMMIT_MSG=Enter commit message (or press Enter for default): 

if "%COMMIT_MSG%"=="" (
    set COMMIT_MSG=Update Library Management System
)

:: Stage all changes
echo.
echo [STEP 1] Staging all changes...
git add .
if %errorlevel% neq 0 (
    echo [ERROR] Failed to stage files.
    pause
    exit /b 1
)
echo   Done.

:: Commit
echo.
echo [STEP 2] Committing with message: "%COMMIT_MSG%"
git commit -m "%COMMIT_MSG%"
if %errorlevel% neq 0 (
    echo [WARN] Nothing new to commit, or commit failed.
    echo        Check your git status above.
    pause
    exit /b 1
)
echo   Done.

:: Push
echo.
echo [STEP 3] Pushing to remote (origin main)...
git push origin main
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Push failed. Possible reasons:
    echo   - No internet connection
    echo   - Remote "origin" is not set
    echo   - Branch name is not "main" (try "master")
    echo   - Authentication issue (check your GitHub credentials)
    echo.
    echo To set remote:   git remote add origin https://github.com/Kyross101/YOUR-REPO.git
    echo To change branch: git push origin master
    pause
    exit /b 1
)

echo.
echo ============================================
echo   SUCCESS! Changes pushed to GitHub.
echo ============================================
echo.
echo Repo: https://github.com/Kyross101
echo.
pause
