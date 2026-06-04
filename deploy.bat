@echo off
chcp 65001 > nul
echo ========================================
echo   Деплой на GitHub Pages
echo ========================================
echo.

REM Проверка наличия git
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ОШИБКА] Git не установлен!
    echo Скачайте Git: https://git-scm.com/download/win
    pause
    exit /b 1
)

REM Проверка наличия репозитория
if not exist ".git" (
    echo [ИНИЦИАЛИЗАЦИЯ] Создаю новый Git репозиторий...
    git init
    git branch -M main
    git remote add origin https://github.com/VladislavDev-git/VLGParserOLX.KZ.git
    echo [OK] Репозиторий инициализирован
    echo.
) else (
    echo [OK] Git репозиторий найден
    echo.
)

REM Добавление всех файлов
echo [ЭТАП 1] Добавляю файлы...
git add .
if %errorlevel% neq 0 (
    echo [ОШИБКА] Не удалось добавить файлы
    pause
    exit /b 1
)
echo [OK] Файлы добавлены
echo.

REM Создание коммита
echo [ЭТАП 2] Создаю коммит...
git commit -m "Update website - %date% %time%"
if %errorlevel% neq 0 (
    echo [ПРЕДУПРЕЖДЕНИЕ] Нет изменений для коммита или коммит не создан
    echo.
)
echo.

REM Отправка на GitHub
echo [ЭТАП 3] Отправляю на GitHub...
git push -u origin main
if %errorlevel% neq 0 (
    echo [ОШИБКА] Не удалось отправить на GitHub
    echo Возможные причины:
    echo - Неверные учетные данные
    echo - Нет интернета
    echo - Репозиторий не существует
    pause
    exit /b 1
)
echo [OK] Успешно отправлено на GitHub!
echo.

echo ========================================
echo   ГОТОВО!
echo ========================================
echo.
echo Ваш сайт будет доступен по адресу:
echo https://vladislavdev-git.github.io/VLGParserOLX.KZ/
echo.
echo (Может потребоваться 1-2 минуты для обновления)
echo.
pause
