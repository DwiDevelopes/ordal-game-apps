@echo off
echo ===============================================
echo   CREATE KEYSTORE FOR GOOGLE PLAY STORE
echo ===============================================
echo.
echo This will create a keystore file for signing your app.
echo You will need to answer some questions.
echo.
echo IMPORTANT: Remember your passwords! You cannot recover them.
echo.
pause

keytool -genkey -v -keystore android\app\dugeon-release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias dugeon

echo.
echo ===============================================
echo   KEYSTORE CREATED!
echo ===============================================
echo.
echo File location: android\app\dugeon-release-key.jks
echo.
echo NEXT STEPS:
echo 1. Copy android\app\key.properties.example to android\app\key.properties
echo 2. Edit key.properties and add your passwords
echo 3. Add key.properties to .gitignore (DO NOT COMMIT!)
echo.
pause
