@echo off

chcp 65001 > nul

title Windows Masaustu Sag Click

 

:menu

cls

 

echo [1] Windows 10 Sağ click için basınız.

echo [2] Windows 11 (Varsayılan) Sağ click için basınız.

 

set /p secim="Seçimizi Yapın (1/2): "

 

if "%secim%"=="1" goto win10sagclick

if "%secim%"=="2" goto win11sagclick

 

:win10sagclick

reg add HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32 /ve /d "" /f

taskkill /f /im "explorer.exe" && start explorer.exe

goto end

 

:win11sagclick

reg delete HKCU\SOFTWARE\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2} /f

taskkill /f /im "explorer.exe" && start explorer.exe

goto end

 

:end

echo İşlem Tamamlandı.

pause
