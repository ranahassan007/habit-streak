# Fix Android build errors (Java / Gradle / AGP)

## Current project settings (Flutter 3.50+)

- Gradle **9.5.0**
- Android Gradle Plugin **9.3.1**
- Kotlin **2.4.20**
- `android.builtInKotlin=false`
- `android.newDsl=false`

## If you already have the project unzipped

Edit these files, then rebuild.

### 1. `android/gradle.properties`

Make sure these two lines exist:

```properties
android.builtInKotlin=false
android.newDsl=false
```

### 2. `android/gradle/wrapper/gradle-wrapper.properties`

```properties
distributionUrl=https\://services.gradle.org/distributions/gradle-9.5.0-all.zip
```

### 3. `android/settings.gradle.kts`

```kotlin
id("com.android.application") version "9.3.1" apply false
id("org.jetbrains.kotlin.android") version "2.4.20" apply false
```

### 4. `android/app/build.gradle.kts`

Remove the old `kotlinOptions { ... }` block inside `android { }`.
Add this **outside** `android { }`:

```kotlin
kotlin {
    compilerOptions {
        jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17)
    }
}
```

### 5. Rebuild

```powershell
flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
flutter clean
flutter pub get
flutter run
```
