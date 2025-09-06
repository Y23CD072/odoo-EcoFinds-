@echo off
echo Building Eco Marketplace APK...

REM Create necessary directories
if not exist "gradle\wrapper" mkdir "gradle\wrapper"
if not exist "app\build\outputs\apk" mkdir "app\build\outputs\apk"

REM Download Gradle wrapper if not exists
if not exist "gradle\wrapper\gradle-wrapper.jar" (
    echo Downloading Gradle wrapper...
    powershell -Command "Invoke-WebRequest -Uri 'https://github.com/gradle/gradle/raw/v8.0.0/gradle/wrapper/gradle-wrapper.jar' -OutFile 'gradle\wrapper\gradle-wrapper.jar'"
)

REM Set JAVA_HOME if not set
if "%JAVA_HOME%"=="" (
    echo JAVA_HOME not set. Please set JAVA_HOME to your JDK installation.
    pause
    exit /b 1
)

REM Build the project
echo Building project...
gradle build

if %ERRORLEVEL% EQU 0 (
    echo Build successful!
    echo APK location: app\build\outputs\apk\debug\app-debug.apk
) else (
    echo Build failed!
)

pause
