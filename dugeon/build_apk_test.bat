@echo off
echo ===============================================
echo   BUILD APK FOR TESTING (Not for Play Store)
echo ===============================================
echo.

echo [INFO] Building split APKs for testing...
echo.

echo ===============================================
echo   STEP 1: Cleaning previous build...
echo ===============================================
call flutter clean
echo.

echo ===============================================
echo   STEP 2: Getting dependencies...
echo ===============================================
call flutter pub get
echo.

echo ===============================================
echo   STEP 3: Building APK...
echo ===============================================
call flutter build apk --release --split-per-abi
echo.

if %ERRORLEVEL% EQU 0 (
    echo ===============================================
    echo   BUILD SUCCESS!
    echo ===============================================
    echo.
    echo APK files location:
    echo   build\app\outputs\flutter-apk\
    echo.
    echo Files:
    echo   - app-arm64-v8a-release.apk (modern phones)
    echo   - app-armeabi-v7a-release.apk (older phones)
    echo   - app-x86_64-release.apk (emulators)
    echo.
    echo For Google Play Store, use:
    echo   build_aab.bat
    echo.
) else (
    echo ===============================================
    echo   BUILD FAILED!
    echo ===============================================
    echo.
    echo Please check the error messages above.
    echo.
)

pause
