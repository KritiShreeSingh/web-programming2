@echo off

call mvn clean package
if %ERRORLEVEL% neq 0 (
    echo Build failed!
    pause
    exit /b 1
)

copy /Y "target\SpringMvcHelloWorld.war" "C:\Users\Hp\Downloads\apache-tomcat-10.1.52-windows-x64\apache-tomcat-10.1.52\webapps\SpringMvcHelloWorld.war"

call "C:\Users\Hp\Downloads\apache-tomcat-10.1.52-windows-x64\apache-tomcat-10.1.52\bin\catalina.bat" run
