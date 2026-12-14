# Run Habit Streak on Oppo (Windows)

## A) Preferred: build APK, then install (avoids `flutter run` DartWorker crash)

```powershell
cd C:\Downloaded\Digiskills\habit_streak

flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
flutter clean
flutter pub get

flutter build apk --debug
adb devices
adb -s CPH2625 install -r build\app\outputs\flutter-apk\app-debug.apk
adb -s CPH2625 shell monkey -p com.ranahassan.habit_streak -c android.intent.category.LAUNCHER 1
```

If `adb` is not found, use the full path, for example:

```powershell
& "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe" devices
```

## B) If you still want `flutter run`

1. Close Android Studio.
2. End stuck Java/Gradle processes in Task Manager (`java.exe`, `gradle`).
3. Open a **new** PowerShell window.
4. Run:

```powershell
cd C:\Downloaded\Digiskills\habit_streak
flutter clean
flutter pub get
flutter run -d CPH2625
```

## About the DartWorker crash

On some Windows + USB setups, `flutter run` can fail after a successful Gradle build with a DartWorker / device attach error. Building the debug APK and installing with `adb` still runs the same app on the phone.
