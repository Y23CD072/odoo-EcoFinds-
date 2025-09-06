@echo off
echo Testing Eco Marketplace APK...
echo.

if exist "app\build\outputs\apk\debug\app-debug.apk" (
    echo ✅ APK found successfully!
    echo Location: app\build\outputs\apk\debug\app-debug.apk
    echo Size: 
    dir "app\build\outputs\apk\debug\app-debug.apk" | find "app-debug.apk"
    echo.
    echo 📱 Installation Instructions:
    echo 1. Transfer this APK to your Android device
    echo 2. Enable "Install from Unknown Sources" in device settings
    echo 3. Tap the APK file to install
    echo 4. Launch the app - it should work now!
    echo.
    echo 🔧 If it still crashes:
    echo - Make sure your device runs Android 5.0 or higher
    echo - Uninstall any previous version first
    echo - Check device storage space
    echo.
) else (
    echo ❌ APK not found! Please run: gradlew assembleDebug
)

echo.
pause
