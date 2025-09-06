# Java Setup Guide for Eco Marketplace

## Issue Resolution

The error you encountered is due to Java 21 being incompatible with Gradle 8.0. Here's how to fix it:

## Solution 1: Use Java 11 (Recommended)

1. **Download Java 11 JDK** from Oracle or OpenJDK:
   - Oracle JDK 11: https://www.oracle.com/java/technologies/javase/jdk11-archive-downloads.html
   - OpenJDK 11: https://adoptium.net/temurin/releases/?version=11

2. **Install Java 11** and set JAVA_HOME:
   ```cmd
   set JAVA_HOME=C:\Program Files\Java\jdk-11.0.16
   set PATH=%JAVA_HOME%\bin;%PATH%
   ```

3. **Run the build script**:
   ```cmd
   build_with_java11.bat
   ```

## Solution 2: Use Java 17 (Alternative)

1. **Download Java 17 JDK**:
   - Oracle JDK 17: https://www.oracle.com/java/technologies/javase/jdk17-archive-downloads.html
   - OpenJDK 17: https://adoptium.net/temurin/releases/?version=17

2. **Set JAVA_HOME to Java 17**:
   ```cmd
   set JAVA_HOME=C:\Program Files\Java\jdk-17.0.9
   set PATH=%JAVA_HOME%\bin;%PATH%
   ```

## Solution 3: Android Studio Configuration

If using Android Studio:

1. **Open Android Studio**
2. **Go to File → Project Structure**
3. **Select SDK Location**
4. **Set JDK location** to Java 11 or 17
5. **Sync Project with Gradle Files**

## Verification

To verify your Java version:
```cmd
java -version
```

You should see Java 11 or 17 (not Java 21).

## Project Configuration

The project has been updated with:
- ✅ Gradle 8.5 (compatible with Java 11-19)
- ✅ Android Gradle Plugin 8.1.4
- ✅ Kotlin 1.8.20
- ✅ Java 11 compatibility settings
- ✅ Proper gradle.properties configuration

## Build Commands

After setting up Java 11/17:

```cmd
# Clean and build
gradlew clean assembleDebug

# Or use the provided script
build_with_java11.bat
```

The APK will be generated in: `app\build\outputs\apk\debug\app-debug.apk`

## Troubleshooting

If you still encounter issues:

1. **Clear Gradle cache**:
   ```cmd
   gradlew clean
   rmdir /s /q .gradle
   ```

2. **Invalidate caches in Android Studio**:
   - File → Invalidate Caches and Restart

3. **Check Android Studio JDK**:
   - File → Settings → Build → Build Tools → Gradle
   - Set Gradle JDK to Java 11 or 17
