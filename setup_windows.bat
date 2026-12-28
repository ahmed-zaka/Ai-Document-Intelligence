@echo off
setlocal
cd /d "%~dp0"
title Document Intelligence setup

set "CONDA=%USERPROFILE%\anaconda3\condabin\conda.bat"
if not exist "%CONDA%" set "CONDA=conda"
set "ENV=docintel"

echo [1/5] Creating the Python 3.12 environment...
call "%CONDA%" run -n %ENV% python --version >nul 2>&1
if errorlevel 1 (
    call "%CONDA%" create -y -n %ENV% -c conda-forge --override-channels python=3.12 pip
    if errorlevel 1 goto failed
)

call "%CONDA%" activate %ENV%
if errorlevel 1 goto failed
rem Ignore packages installed outside this environment
set "PYTHONNOUSERSITE=1"

echo [2/5] Installing PyTorch for RTX 50 cards. This is a big download...
python -m pip install torch --index-url https://download.pytorch.org/whl/cu128
if errorlevel 1 goto failed

echo [3/5] Installing the project libraries...
python -m pip install -r requirements.txt
if errorlevel 1 goto failed

echo [4/5] Adding the Jupyter kernel...
python -m ipykernel install --user --name %ENV% --display-name "Document Intelligence (GPU)" --env PYTHONNOUSERSITE 1
if errorlevel 1 goto failed

echo [5/5] Checking the GPU...
python check_gpu.py
if errorlevel 1 goto failed

echo.
echo Done. Open 1_Document_Intelligence.ipynb and choose the kernel "Document Intelligence (GPU)".
pause
exit /b 0

:failed
echo.
echo Setup stopped because of the error above.
pause
exit /b 1
