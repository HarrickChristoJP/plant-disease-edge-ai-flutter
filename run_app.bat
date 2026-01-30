@echo off
echo === FIXING JAVA/Gradle ENVIRONMENT ===

REM Set only the correct JAVA_HOME
set JAVA_HOME=C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot

REM Keep Flutter in PATH but remove wrong Java
set PATH=C:\src\flutter\bin;C:\Program Files\Eclipse Adoptium\jdk-17.0.17.10-hotspot\bin;C:\WINDOWS\system32;C:\WINDOWS;C:\WINDOWS\System32\Wbem;C:\WINDOWS\System32\WindowsPowerShell\v1.0\;C:\WINDOWS\System32\OpenSSH\;C:\Users\jphar\AppData\Local\Android\sdk\platform-tools

REM Update local.properties with correct Java path
cd android
echo sdk.dir=C\:\\Users\\jphar\\AppData\\Local\\Android\\Sdk > local.properties
echo org.gradle.java.home=C\:\\Program Files\\Eclipse Adoptium\\jdk-17.0.17.10-hotspot >> local.properties
cd ..

REM Verify setup
echo JAVA_HOME=%JAVA_HOME%
echo.
java -version
echo.

REM Clean and rebuild
echo === BUILDING APP ===
flutter clean
flutter pub get

echo === STARTING APP ===
flutter run

pause