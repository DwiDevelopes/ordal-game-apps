@echo off
echo ===============================================
echo   BUILD AAB FOR GOOGLE PLAY STORE
echo ===============================================
echo.

REM Check if keystore exists
if not exist "android\app\dugeon-release-key.jks" (
    echo [ERROR] Keystore not found!
    echo.
    echo Please create keystore first:
    echo   Run: create_keystore.bat
    echo.
    pause
    exit /b 1
)

REM Check if key.properties exists
if not exist "android\app\key.properties" (
    echo [ERROR] key.properties not found!
    echo.
    echo Please create key.properties:
    echo   1. copy android\app\key.properties.example android\app\key.properties
    echo   2. Edit key.properties and add your passwords
    echo.
    pause
    exit /b 1
)

echo [INFO] Keystore and key.properties found!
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
echo   STEP 3: Building App Bundle (AAB)...
echo ===============================================
call flutter build appbundle --release
echo.

if %ERRORLEVEL% EQU 0 (
    echo ===============================================
    echo   BUILD SUCCESS!
    echo ===============================================
    echo.
    echo AAB file location:
    echo   build\app\outputs\bundle\release\app-release.aab
    echo.
    echo Next steps:
    echo   1. Upload AAB to Google Play Console
    echo   2. Complete store listing
    echo   3. Submit for review
    echo.
    echo For detailed instructions, read:
    echo   PLAY_STORE_GUIDE.md
    echo.
) else (
    echo ===============================================
    echo   BUILD FAILED!
    echo ===============================================
    echo.
    echo Please check the error messages above.
    echo.
    echo Common fixes:
    echo   - Verify key.properties has correct passwords
    echo   - Run: flutter doctor
    echo   - Check ANDROID_HOME is set
    echo.
)

pause
