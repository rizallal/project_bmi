@echo off
echo ===================================
echo     GRADLE CONNECTION FIX SCRIPT
echo ===================================
echo.

echo Step 1: Stopping existing Gradle processes...
taskkill /f /im java.exe 2>nul
timeout /t 3 /nobreak >nul

echo Step 2: Cleaning Flutter project...
cd ..
flutter clean
flutter pub get

echo Step 3: Cleaning Android build...
cd android
if exist build rmdir /s /q build
if exist .gradle rmdir /s /q .gradle

echo Step 4: Testing Gradle connection...
gradlew --version

echo Step 5: Building project...
gradlew build --stacktrace --info

echo.
echo ===================================
echo     FIX COMPLETED
echo ===================================
echo.
echo If issues persist, try:
echo 1. Check internet connection
echo 2. Disable antivirus temporarily
echo 3. Run as Administrator
echo 4. Check firewall settings
echo.
pause
