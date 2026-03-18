@echo off
REM ============================================================
REM run.bat - Build, Deploy, and Start Tomcat for Spring MVC app
REM ============================================================
REM Usage:
REM   run.bat              Build + Start Tomcat
REM   run.bat stop         Stop Tomcat
REM   run.bat restart      Rebuild + Restart Tomcat
REM ============================================================

set PROJECT_DIR=%~dp0
set TOMCAT_VERSION=10.1.52
set TOMCAT_DIR=%PROJECT_DIR%apache-tomcat-%TOMCAT_VERSION%
set TOMCAT_URL=https://dlcdn.apache.org/tomcat/tomcat-10/v%TOMCAT_VERSION%/bin/apache-tomcat-%TOMCAT_VERSION%-windows-x64.zip
set WAR_NAME=SpringMvcHelloWorld

REM Handle 'stop' command
if "%1"=="stop" (
    if exist "%TOMCAT_DIR%\bin\catalina.bat" (
        echo Stopping Tomcat...
        call "%TOMCAT_DIR%\bin\catalina.bat" stop
        timeout /t 3 /nobreak >nul
    )
    echo Tomcat stopped.
    exit /b 0
)

REM Handle 'restart' command
if "%1"=="restart" (
    if exist "%TOMCAT_DIR%\bin\catalina.bat" (
        echo Stopping Tomcat...
        call "%TOMCAT_DIR%\bin\catalina.bat" stop
        timeout /t 3 /nobreak >nul
    )
)

REM =========================================
REM  Step 1: Check Java
REM =========================================
echo =========================================
echo  Step 1: Checking Java installation
echo =========================================
java -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Java is not installed or not in PATH.
    echo Please install Java 17+ and add it to your PATH.
    echo Download from: https://adoptium.net/
    exit /b 1
)
echo Java found.

REM =========================================
REM  Step 2: Check Maven
REM =========================================
echo.
echo =========================================
echo  Step 2: Checking Maven installation
echo =========================================
mvn -version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Maven is not installed or not in PATH.
    echo Please install Maven and add it to your PATH.
    echo Download from: https://maven.apache.org/download.cgi
    exit /b 1
)
echo Maven found.

REM =========================================
REM  Step 3: Build the project
REM =========================================
echo.
echo =========================================
echo  Step 3: Building the project with Maven
echo =========================================
cd /d "%PROJECT_DIR%"
call mvn clean package -q
if errorlevel 1 (
    echo BUILD FAILED. Fix the errors and try again.
    exit /b 1
)
echo Build successful: target\%WAR_NAME%.war

REM =========================================
REM  Step 4: Download Tomcat if not present
REM =========================================
if not exist "%TOMCAT_DIR%" (
    echo.
    echo =========================================
    echo  Step 4: Downloading Apache Tomcat %TOMCAT_VERSION%
    echo =========================================

    REM Try PowerShell to download
    powershell -Command "Invoke-WebRequest -Uri '%TOMCAT_URL%' -OutFile '%PROJECT_DIR%tomcat.zip'"
    if errorlevel 1 (
        REM Fallback to curl
        curl -L -o "%PROJECT_DIR%tomcat.zip" "%TOMCAT_URL%"
        if errorlevel 1 (
            echo Failed to download Tomcat. Check your internet connection.
            del /f "%PROJECT_DIR%tomcat.zip" >nul 2>&1
            exit /b 1
        )
    )

    REM Extract the zip
    powershell -Command "Expand-Archive -Path '%PROJECT_DIR%tomcat.zip' -DestinationPath '%PROJECT_DIR%' -Force"
    if errorlevel 1 (
        echo Failed to extract Tomcat. Please extract tomcat.zip manually.
        exit /b 1
    )
    del /f "%PROJECT_DIR%tomcat.zip"
    echo Tomcat downloaded to: %TOMCAT_DIR%
) else (
    echo.
    echo Tomcat already exists at: %TOMCAT_DIR%
)

REM =========================================
REM  Step 5: Stop any running Tomcat
REM =========================================
if exist "%TOMCAT_DIR%\bin\catalina.bat" (
    call "%TOMCAT_DIR%\bin\catalina.bat" stop >nul 2>&1
    timeout /t 2 /nobreak >nul
)

REM =========================================
REM  Step 6: Deploy the WAR file
REM =========================================
echo.
echo =========================================
echo  Step 5: Deploying WAR to Tomcat
echo =========================================
if exist "%TOMCAT_DIR%\webapps\%WAR_NAME%" rmdir /s /q "%TOMCAT_DIR%\webapps\%WAR_NAME%"
if exist "%TOMCAT_DIR%\webapps\%WAR_NAME%.war" del /f "%TOMCAT_DIR%\webapps\%WAR_NAME%.war"
copy "%PROJECT_DIR%target\%WAR_NAME%.war" "%TOMCAT_DIR%\webapps\" >nul
echo Deployed %WAR_NAME%.war to Tomcat webapps\

REM =========================================
REM  Step 7: Start Tomcat
REM =========================================
echo.
echo =========================================
echo  Step 6: Starting Tomcat
echo =========================================
call "%TOMCAT_DIR%\bin\catalina.bat" start

echo.
echo =========================================
echo  Tomcat is starting...
echo  App URL: http://localhost:8080/%WAR_NAME%/hello
echo  Try:     http://localhost:8080/%WAR_NAME%/hello?name=Abiral
echo  Stop:    run.bat stop
echo =========================================
