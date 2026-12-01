# Win7 Android Shell (Aero 7 Desktop)

An authentic, immersive **Windows 7 Desktop Home Launcher** for Android (**Android 7.0 – Android 16 / API 24 – API 36**) built with **Kotlin** and **Jetpack Compose (Material 3)**.

---

## Key Features

### 1. Classic Windows 7 Desktop Shell & Launcher
- **Default Home Launcher**: Configured with `CATEGORY_HOME`, `CATEGORY_DEFAULT`, `launchMode="singleTask"`, and `stateNotNeeded="true"`.
- **Immersive Fullscreen Mode**: Sticky immersive mode that hides Android system bars during desktop use, with Back handling inside the desktop shell.
- **Boot / Welcome & Shut Down Flows**: Classic Windows 7 *"Starting Windows / Welcome"* boot splash, Lock Screen, and *"Shut Down Windows"* dialog (Lock, Restart Session, Sleep, Exit).
- **Aero Glass Desktop**: Column-first desktop icon grid, long-press desktop context menu, right-sidebar Windows 7 gadgets (Analog Clock, Calendar, live CPU/RAM monitor), and memory-safe Coil wallpaper loading (RGB_565 downsampling).
- **Start Menu & Taskbar**: Authentic two-column Start Menu with live search and *All Programs*, flush bottom Aero Taskbar with live open window tabs, external app tabs, Show Desktop peek, and interactive System Tray flyouts (Wi-Fi/Network, Volume Mixer, Battery & Power Plans, Clock/Calendar).

### 2. Built-in Windows 7 System Apps & Floating Multi-Window Manager
- **Multi-Window Frame (`AeroWindowFrame`)**: Drag, resize, minimize, maximize, Aero Snap (Left/Right), z-index focus switching, and Taskbar tab toggling.
- **External Android Apps**: Direct launch attempting Android Freeform floating windows (`WINDOWING_MODE_FREEFORM` + `setLaunchBounds`) with automatic fallback to standard fullscreen launch where OEM/OS restricts Freeform mode.
- **Built-in Apps**: Windows Explorer (Computer), Control Panel, Notepad, MS Word & Excel editors, Calculator, Paint, Command Prompt (`cmd.exe`), Embedded Browser, Sticky Notes, Task Manager, and Run Dialog.

### 3. Upgraded File Explorer (Android 7–16 & Storage Access Framework)
- **Drives & Libraries**: Internal Storage (`C:`), Downloads, Documents, Pictures, **Videos**, Removable SD Card, and USB OTG detection via `StorageManager`.
- **Storage Access Framework (SAF)**: Tap **Mount SAF** inside Computer/Explorer to grant persistent Read/Write access (`OpenDocumentTree` + `takePersistableUriPermission`) to folders the Android system allows the user to select. Access to some protected folders is restricted by Android. The app does not declare broad storage permissions (`MANAGE_EXTERNAL_STORAGE` / `READ_MEDIA_*`).
- **Full File Operations**: Open (text/code/CSV/DOC in built-in editors; media/PDF/other files via `FileProvider` / SAF `ContentResolver` `ACTION_VIEW`), **New Folder**, **Rename**, **Copy**, **Move (Cut)**, **Paste**, and **Delete**.

---

## Audit Findings & Improvements Applied

1. **Gradle Project Configuration**: Fixed `rootProject.name` in `settings.gradle.kts` from `"My Application"` to `"Win7AndroidShell"`.
2. **Android 7–16 File Opening (`FileProvider`)**: Added `res/xml/file_paths.xml` and registered `androidx.core.content.FileProvider` (`${applicationId}.fileprovider`) in `AndroidManifest.xml` to eliminate `FileUriExposedException` on API 24+.
3. **Real SAF & File Operations**: Added `SafFileManager.kt` + persisted DataStore SAF mounts + Videos library + Rename/Copy/Move/Paste/New Folder/Delete UI inside modularized `FileExplorerApp.kt` & `FileExplorerParts.kt`.
4. **WebView Security & Memory Hygiene**: Added `DisposableEffect` cleanup (`stopLoading()` + `destroy()`), `Uri.encode()` for search queries, and disabled `allowFileAccess` / `allowContentAccess` in `PaintAndCmdAndBrowserApps.kt`.
5. **Locale Safety**: Fixed implicit locale formatting in `DesktopViewModel.formatBytesShort` to use `Locale.US`.
6. **ProGuard / Release Readiness**: Added R8/ProGuard keep rules in `app/proguard-rules.pro` for `ActivityOptions.setLaunchWindowingMode(int)` reflection and Kotlin models.
7. **Gemini AI Audit**: This application does **not** use Gemini AI (`firebase-ai` is disabled in `app/build.gradle.kts`, `GEMINI_API_KEY` is commented out in `.env.example`, and zero API keys are hardcoded).

---

## Build, Wrapper & Signing Instructions (Android Studio / Local CLI)

### Prerequisites
- **JDK 17+**
- **Android SDK** with Platform **API 36** (`compileSdk = 36`, `minSdk = 24`, `targetSdk = 36`)
- **AGP 9.1.1** / **Kotlin 2.4.21** (configured in `gradle/libs.versions.toml`)

### Gradle Wrapper status
This ZIP contains `gradle/wrapper/gradle-wrapper.properties`, but it does not contain the wrapper JAR or the `gradlew` / `gradlew.bat` launcher scripts. Therefore, the wrapper cannot run until it is generated. If Gradle is installed globally, run this once from the project root:
```bash
gradle wrapper --gradle-version 9.3.1
```
Then use `./gradlew` (macOS/Linux) or `gradlew.bat` (Windows). You can also open the project in Android Studio and let it sync using the configured Gradle version.

### Debug Build & Unit Tests
```bash
# Run JVM + Robolectric test suite
gradle :app:testDebugUnitTest

# Build installable Debug APK (output: app/build/outputs/apk/debug/app-debug.apk)
gradle :app:assembleDebug
```

### Signed Release Build (APK / AAB)
Release signing reads environment variables configured in `app/build.gradle.kts`. Debug builds use Gradle's normal user-level debug keystore; no `debug.keystore` file is expected inside this project. For a release build, provide your own keystore and credentials:
```bash
export KEYSTORE_PATH="/path/to/release.keystore"
export STORE_PASSWORD="your-store-password"
export KEY_PASSWORD="your-key-password"

# Build Release APK
gradle :app:assembleRelease

# Build Play Store App Bundle (AAB)
gradle :app:bundleRelease
```

---

## Android 11–16 Usage Notes
- **Setting as Default Launcher**: Tap **Set Now** on the one-time banner (or open **Control Panel → Default Home Launcher**) to select *Aero 7 Desktop*.
- **Full SD Card / USB OTG / Downloads Access on Android 11–16**: Open **Computer** → click **Mount SAF** and select the desired folder or removable drive once. Permissions persist across restarts.
- **Freeform Floating Android Apps**: Launching third-party Android apps requests Android Freeform mode (`WINDOWING_MODE_FREEFORM`). Devices/OEMs that restrict Freeform windows automatically fall back to clean standard app launch without crashing.


## Verification status
The source ZIP has been statically reviewed and the project metadata/debug-signing configuration have been corrected. A complete Android build and device test have **not** been run in this environment because Gradle, the Android SDK, and the Gradle wrapper launcher/JAR are not present. Do not treat this source archive as a verified APK until `:app:testDebugUnitTest` and `:app:assembleDebug` complete successfully in Android Studio or a configured Android build environment. Device-specific Freeform support also needs testing on the target phone.

## Build APK on GitHub (no PC required after repository upload)

This project includes a GitHub Actions workflow at `.github/workflows/android-apk.yml`.

1. Create a **public or private** GitHub repository (for example, `win7-android-shell`).
2. Upload the *contents* of this project to the repository root. The `.github/workflows/android-apk.yml` file must also be uploaded; keep the `.github` folder and its contents.
3. Open the repository's **Actions** tab and select **Build Android APK**.
4. Tap **Run workflow** (or push/commit to `main` or `master` to trigger it automatically).
5. Wait for the job to finish. A green check means the workflow completed; open the run and find **Artifacts** at the bottom.
6. Download `win7-android-shell-debug-apk`, extract the downloaded artifact ZIP, and install the `.apk` on your Android device.

The workflow runs unit tests first and only uploads the debug APK if both the tests and APK build succeed. This is a **debug APK**, not a Play Store release. GitHub Actions uses a temporary build environment; no signing key or API secret is needed for this debug build.

If the workflow fails, open the failed job, expand the first red step, and share its error log. A green workflow run confirms a successful CI build, but the app should still be tested on the actual phone for launcher behavior and device-specific features.
