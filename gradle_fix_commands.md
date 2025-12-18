# Gradle Connectivity Fix Commands

## Method 1: Clean and Refresh
```bash
# Navigate to Android directory
cd android

# Clean Gradle cache
./gradlew clean

# Clean Flutter build
cd ..
flutter clean

# Get packages
flutter pub get

# Build again
cd android
./gradlew build
```

## Method 2: Gradle Daemon Reset
```bash
# Stop Gradle daemon
cd android
./gradlew --stop

# Kill all Java processes (Windows)
taskkill /f /im java.exe

# Clean build directories
rmdir /s build
rmdir /s .gradle
```

## Method 3: Network/Firewall Solutions
```bash
# Add to gradle.properties
echo "systemProp.http.socketTimeout=60000" >> gradle.properties
echo "systemProp.http.connectionTimeout=60000" >> gradle.properties
echo "systemProp.https.socketTimeout=60000" >> gradle.properties
echo "systemProp.https.connectionTimeout=60000" >> gradle.properties
```

## Method 4: Offline Mode (if no internet)
```bash
# Enable offline mode in gradle.properties
echo "org.gradle.configureondemand=true" >> gradle.properties
echo "android.enableBuildCache=true" >> gradle.properties
```

## Method 5: Proxy Configuration (if behind corporate firewall)
```bash
# Add proxy settings to gradle.properties
echo "systemProp.http.proxyHost=your.proxy.host" >> gradle.properties
echo "systemProp.http.proxyPort=8080" >> gradle.properties
echo "systemProp.https.proxyHost=your.proxy.host" >> gradle.properties
echo "systemProp.https.proxyPort=8080" >> gradle.properties
```

## Method 6: Repository Configuration
```bash
# Update build.gradle.kts with additional repositories
echo 'maven { url = uri("https://maven.aliyun.com/repository/google") }' >> build.gradle.kts
echo 'maven { url = uri("https://maven.aliyun.com/repository/central") }' >> build.gradle.kts
