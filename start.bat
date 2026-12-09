@echo off
echo ========================================
echo  Speaches - Server on http://localhost:8000
echo ========================================
echo.

:: Check if uv is installed
where uv >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo ERROR: uv is not installed or not in PATH
    echo Please install uv first: https://docs.astral.sh/uv/getting-started/installation/
    exit /b 1
)

cd /d "%~dp0"
:: cuDNN DLLs from install.bat; cuBLAS comes from the system CUDA 12 (the 12.9 wheel fails in ctranslate2 4.5)
set "PATH=%~dp0.venv\Lib\site-packages\nvidia\cudnn\bin;%PATH%"
:: --no-sync: a sync would remove cuDNN, which is not in uv.lock
uv run --no-sync uvicorn --factory --host 0.0.0.0 --port 8000 speaches.main:create_app
