@echo off
echo Building Eco Marketplace APK with Java 11 compatibility...
echo.

REM Check if JAVA_HOME is set
if "%JAVA_HOME%"=="" (
    echo ERROR: JAVA_HOME is not set.
    echo Please set JAVA_HOME to point to Java 11 or earlier (Java 19 max for Gradle 8.5)
    echo Example: set JAVA_HOME=C:\Program Files\Java\jdk-11.0.16
    echo.
    pause
    exit /b 1
)

REM Display Java version
echo Using Java version:
"%JAVA_HOME%\bin\java" -version
echo.

REM Set Gradle JVM args for Java 11 compatibility
set GRADLE_OPTS=-Xmx2048m -Dfile.encoding=UTF-8

REM Clean and build
echo Cleaning project...
call gradlew clean

echo Building project...
call gradlew assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo BUILD SUCCESSFUL!
    echo ========================================
    echo APK location: app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo You can now install this APK on your Android device or emulator.
) else (
    echo.
    echo ========================================
    echo BUILD FAILED!
    echo ========================================
    echo Please check the error messages above.
)

echo.
pause
