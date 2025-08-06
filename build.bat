@echo off
echo Building LTspice Syntax Highlighter Extension...
echo.

REM Check if vsce is installed
where vsce >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Installing @vscode/vsce...
    npm install -g @vscode/vsce
    if %ERRORLEVEL% NEQ 0 (
        echo Failed to install @vscode/vsce. Please check your Node.js installation.
        pause
        exit /b 1
    )
)

REM Package the extension
echo Packaging extension...
vsce package --allow-missing-repository

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ✓ Extension packaged successfully!
    echo.
    echo To install:
    echo 1. Open VS Code
    echo 2. Press Ctrl+Shift+P
    echo 3. Type "Extensions: Install from VSIX..."
    echo 4. Select the .vsix file created in this directory
    echo.
) else (
    echo.
    echo ✗ Failed to package extension
    echo.
)

pause