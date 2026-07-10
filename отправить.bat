@echo off

git add .

if %ERRORLEVEL% NEQ 0 (
    echo Ошибка при git add
    pause
    exit /b %ERRORLEVEL%
)

git commit -m "."

if %ERRORLEVEL% NEQ 0 (
    echo Ошибка при git commit
    pause
    exit /b %ERRORLEVEL%
)

git push

if %ERRORLEVEL% NEQ 0 (
    echo Ошибка при git push
    pause
    exit /b %ERRORLEVEL%
)

echo Git push успешно выполнен!
pause
