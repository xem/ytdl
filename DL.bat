@echo off
title YouTube - Qualite max (AAC)
echo ==========================================
echo   YouTube - Qualite video max + audio AAC
echo ==========================================
echo.
set /p "URL=Colle l'URL YouTube puis appuie sur Entree : "
if not defined URL (
    echo.
    echo Aucune URL saisie.
    pause
    exit /b 1
)
echo.
echo Telechargement en cours...
echo.
yt-dlp -f "bv*+ba/b" --merge-output-format mkv --postprocessor-args "Merger+ffmpeg_o:-c:a aac -b:a 256k" "%URL%"
echo.
if errorlevel 1 (
    echo Le telechargement a rencontre une erreur.
) else (
    echo Telechargement termine !
)
echo.
pause
