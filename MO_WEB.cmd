@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 65001 >nul
title BeautyRec Lab
pushd "%~dp0" || goto fail
if not exist "mo_web.py" goto missing
if exist ".venv\Scripts\python.exe" goto installed
where py >nul 2>nul
if errorlevel 1 goto usepython
py -3 mo_web.py
goto finished
:usepython
where python >nul 2>nul
if errorlevel 1 goto nopython
python mo_web.py
goto finished
:installed
".venv\Scripts\python.exe" mo_web.py
:finished
if errorlevel 1 goto fail
popd
exit /b 0
:missing
echo Hay giai nen toan bo ZIP truoc khi mo MO_WEB.cmd.
goto fail
:nopython
echo Can cai Python 3.11 tro len. Sau do mo lai MO_WEB.cmd.
:fail
pause
exit /b 1
