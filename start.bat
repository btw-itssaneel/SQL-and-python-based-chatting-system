@echo off
title Python Chat Application Launcher
color 0B

echo ========================================================
echo        Modular Chat Application Developer Launcher
echo ========================================================
echo.

echo [Step 1 / 3] Checking and Installing Python Dependencies...
py -m pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo [x] 'py' pip failed. Switching to standard pip.
    pip install -r requirements.txt
    if %errorlevel% neq 0 (
        echo [!] Failed to install dependencies!
        pause
        exit /b 1
    )
)
echo -- Dependencies checked successfully!
echo.

echo [Step 2 / 3] Loading SQL Schema into Database Core...
echo Note: If your MySQL root user does NOT have a password, just press 'Enter' when prompted.
mysql -u root -p < sql\schema.sql
if %errorlevel% neq 0 (
    echo.
    echo [!] IGNORING MYSQL COMMAND ERROR:
    echo 'mysql' is not recognized in your terminal PATH. This is completely okay!
    echo Please simply open MySQL Workbench manually and execute the 'sql\schema.sql' script inside it.
) else (
    echo -- SQL Loaded successfully!
)
echo.

echo [Step 3 / 3] Launching Chat Application...
echo Booting using 'py' launcher...
py src\main.py
if %errorlevel% neq 0 (
    echo [!] 'py' failed. Attempting 'python' directly...
    python src\main.py
)

echo.
echo Application Closed.
pause
