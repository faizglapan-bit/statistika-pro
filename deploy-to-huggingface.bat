@echo off
setlocal enabledelayedexpansion
title Deploy Backend ke Hugging Face Spaces
cd /d "%~dp0"

echo ======================================================================
echo    STATISTIKA PRO — Deploy Backend ke Hugging Face Spaces (16GB RAM)
echo ======================================================================
echo.
echo Pastikan Anda sudah membuat Space di:
echo https://huggingface.co/new-space
echo (Pilih Space SDK: Gradio / Blank)
echo.
echo Masukkan Git Clone URL Space Anda:
echo Contoh: https://huggingface.co/spaces/AcH-Faiz/statistika-pro-api
echo.
set /p HF_URL="Git URL Space: "

if "%HF_URL%"=="" (
    echo [ERROR] URL tidak boleh kosong!
    pause
    exit /b 1
)

echo.
echo [1/2] Memisahkan subfolder apps/api untuk deployment...
for /f "delims=" %%i in ('git subtree split --prefix apps/api HEAD') do set SPLIT_HASH=%%i

if "!SPLIT_HASH!"=="" (
    echo [ERROR] Gagal menjalankan git subtree split!
    pause
    exit /b 1
)

echo [2/2] Mengunggah backend apps/api (!SPLIT_HASH!) ke Hugging Face Spaces...
git push "%HF_URL%" "!SPLIT_HASH!:refs/heads/main" --force

if errorlevel 1 (
    echo.
    echo [ERROR] Push ke Hugging Face Spaces gagal! Periksa URL dan Access Token ^(Write^) Anda.
    pause
    exit /b 1
)

echo.
echo ======================================================================
echo  Proses berhasil! Cek status build di halaman Space Hugging Face Anda.
echo  Setelah status Running, gunakan Direct URL tanpa ".static":
echo  Contoh: https://ach-faiz-statistika-pro-api.hf.space
echo ======================================================================
pause
