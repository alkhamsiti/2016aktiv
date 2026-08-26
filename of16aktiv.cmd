@echo off
title Aktivasi Microsoft Office 2016

REM Cek lokasi file ospp.vbs Office 2016
if exist "%ProgramFiles%\Microsoft Office\Office16\ospp.vbs" (
    cd /d "%ProgramFiles%\Microsoft Office\Office16"
) else if exist "%ProgramFiles(x86)%\Microsoft Office\Office16\ospp.vbs" (
    cd /d "%ProgramFiles(x86)%\Microsoft Office\Office16"
) else if exist "%ProgramFiles%\Microsoft Office\root\Office16\ospp.vbs" (
    cd /d "%ProgramFiles%\Microsoft Office"
    if not exist Office16 mkdir Office16
    copy /Y root\Office16\ospp.vbs Office16 >nul
    cd Office16
) else if exist "%ProgramFiles(x86)%\Microsoft Office\root\Office16\ospp.vbs" (
    cd /d "%ProgramFiles(x86)%\Microsoft Office"
    if not exist Office16 mkdir Office16
    copy /Y root\Office16\ospp.vbs Office16 >nul
    cd Office16
) else (
    goto notsupported
)

echo Sedang memproses aktivasi Office 2016...

REM Menjalankan perintah inti aktivasi Office 2016
cscript //nologo ospp.vbs /setprt:1688 >nul
cscript //nologo ospp.vbs /inpkey:XQNVK-8JYDB-WJ9W3-YJ8YR-WFG99 >nul
cscript //nologo ospp.vbs /sethst:s1.mshost.pro >nul
cscript //nologo ospp.vbs /act

goto finish

:notsupported
echo Microsoft Office 2016 tidak ditemukan di direktori default!

:finish
echo.
echo Proses selesai! Tekan tombol apa saja untuk keluar.
pause >nul
