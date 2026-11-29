@echo off
REM دمج أي أجزاء (*.part1, *.part2, ...) الموضوعة بجانب هذا الملف + عرض البصمات
REM تطبيق ملاحظاتي My Notes — يتعامل تلقائياً مع أجزاء APK وأجزاء ZIP معاً (ويندوز)
chcp 65001 >nul
setlocal enabledelayedexpansion
set FOUND=0
for %%f in (*.part1) do call :join "%%f"
if %FOUND%==0 (
    echo [خطأ] لا يوجد أي ملف أجزاء *.part1 في هذا المجلد
    echo ضع الأجزاء وملف الدمج في مجلد واحد ثم شغّله مجدداً
)
echo.
echo اضغط أي مفتاح للإغلاق...
pause >nul
exit /b

:join
set "F1=%~1"
set "BASE=%F1:~0,-6%"
set /a N=1
:loop
if exist "%BASE%.part%N%" (
    type "%BASE%.part%N%" >> "%BASE%"
    set /a N+=1
    goto loop
)
set /a M=%N%-1
set FOUND=1
echo ✓ دمج %M% أجزاء في: %BASE%
if exist "%BASE%.sha256" (
    echo    بصمة SHA-256 للملف المدمج — قارنها مع القيمة داخل %BASE%.sha256:
    certutil -hashfile "%BASE%" SHA256 | findstr /v "hash SHA256 certutil"
)
goto :eof
