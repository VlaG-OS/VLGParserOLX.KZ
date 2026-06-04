@echo off
chcp 65001 > nul
echo Исправляю адрес репозитория...
git remote remove origin
git remote add origin https://github.com/VlaG-OS/VLGParserOLX.KZ.git
echo Готово! Теперь запустите deploy.bat
pause
