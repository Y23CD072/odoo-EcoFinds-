@echo off
echo ========================================
echo    EcoFinds APK Verification Script
echo ========================================
echo.

echo Checking for APK file...
if exist "app\build\outputs\apk\debug\app-debug.apk" (
    echo ✅ APK file found!
    echo.
    echo APK Details:
    for %%F in ("app\build\outputs\apk\debug\app-debug.apk") do (
        echo    File: %%~nxF
        echo    Size: %%~zF bytes
        echo    Location: %%~dpF
    )
    echo.
    echo 📱 Installation Instructions:
    echo    1. Transfer the APK to your Android device
    echo    2. Enable "Unknown Sources" in Settings
    echo    3. Tap the APK file to install
    echo    4. Launch EcoFinds from your app drawer
    echo.
    echo 🌱 EcoFinds Features:
    echo    ✅ User Authentication (Login/Signup)
    echo    ✅ Product Listing & Management
    echo    ✅ Shopping Cart & Checkout
    echo    ✅ Search & Category Filtering
    echo    ✅ User Profile Management
    echo    ✅ Purchase History
    echo    ✅ Image Placeholders
    echo.
    echo 📋 App Structure:
    echo    - Main Activity: EcoFindsActivity (Login/Signup)
    echo    - Product Feed: ProductFeedActivity (Main Interface)
    echo    - Add Product: AddProductActivity
    echo    - Product Details: ProductDetailActivity
    echo    - Shopping Cart: CartActivity
    echo    - User Profile: UserProfileActivity
    echo    - My Listings: MyListingsActivity
    echo    - Purchase History: PurchaseHistoryActivity
    echo.
    echo 🎯 Ready to use! Check ECOFINDS_USER_GUIDE.md for detailed instructions.
) else (
    echo ❌ APK file not found!
    echo Please run: .\gradlew.bat assembleDebug
)

echo.
echo ========================================
pause
