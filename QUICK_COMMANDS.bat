@echo off
echo Активируем виртуальное окружение...
call venv\Scripts\activate.bat
echo.
echo Виртуальное окружение активировано!
echo Теперь выполни команды:
echo.
echo 1. python manage.py collectstatic
echo 2. git init
echo 3. git add .
echo 4. git commit -m "Django project"
echo.
pause

