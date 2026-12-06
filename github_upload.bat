@echo off
chcp 65001 >nul
cd /d "%~dp0"

set REPO=https://github.com/foole4/p2radar.git
set BRANCH=main

where git >nul 2>nul
if errorlevel 1 (
    echo Git не установлен. Скачайте его: https://git-scm.com/download/win
    pause
    exit /b 1
)

if not exist ".git" (
    git init
    git branch -M %BRANCH%
)

git remote get-url origin >nul 2>nul
if errorlevel 1 (
    git remote add origin %REPO%
) else (
    git remote set-url origin %REPO%
)

git add -A
git commit -m "Upload files %date% %time%"

git pull origin %BRANCH% --rebase --allow-unrelated-histories
git push -u origin %BRANCH%

if errorlevel 1 (
    echo.
    echo Не удалось загрузить. Проверьте логин в GitHub и права на репозиторий.
) else (
    echo.
    echo Готово! Файлы загружены в %REPO%
)
pause