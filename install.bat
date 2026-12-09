@echo off
echo ========================================
echo  Speaches - Initial Setup
echo ========================================
echo.

:: Check if uv is installed
where uv >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo ERROR: uv is not installed or not in PATH
    echo Please install uv first: https://docs.astral.sh/uv/getting-started/installation/
    exit /b 1
)

echo Creating virtual environment and installing dependencies...
uv sync --project "%~dp0."
if %ERRORLEVEL% neq 0 (
    echo ERROR: Failed to sync dependencies
    exit /b 1
)

:: cuDNN 9 for GPU transcription (ctranslate2); not in uv.lock, so reinstall after every sync
echo Installing cuDNN 9 for CUDA 12...
uv pip install --project "%~dp0." "nvidia-cudnn-cu12>=9,<10"
if %ERRORLEVEL% neq 0 (
    echo ERROR: Failed to install cuDNN
    exit /b 1
)

echo.
echo ========================================
echo  Setup complete! Run start.bat to start the server.
echo ========================================
echo.
