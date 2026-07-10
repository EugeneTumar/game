@echo off

git pull

if %ERRORLEVEL% NEQ 0 (
    echo Ошибка при git pull
    pause
    exit /b %ERRORLEVEL%
)

echo Git pull успешно выполнен!
pause
