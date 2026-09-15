@echo off
setlocal

set "QPDF=C:\Program Files\qpdf 12.4.1\bin\qpdf.exe"

for /R %%F in (*.pdf) do (
    "%QPDF%" --is-encrypted "%%F" >nul 2>&1
    if not errorlevel 1 (
        echo Processing "%%F"
        "%QPDF%" --decrypt --password=jikan2025 "%%F" "%%~dpnF-passdeleted.pdf"
    ) else (
        echo Skipping "%%F" (No password)
    )
)

echo.
echo 完了しました。
pause