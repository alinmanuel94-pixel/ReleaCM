# Relea CM — Max Starter (SwiftUI)

This is a complete Xcode project starter with organized folders and working code:
- SwiftUI app (Dashboard/Spins/Settings)
- Data models (Outcome, EventMode, SpinEvent)
- ViewModel with prediction & alert hooks
- AI ensemble: RunLength, Markov, Teasing, Frequency, Sequence (pattern) + AutoLearning (SGD)
- Alerts: Haptics, Sound, Local Notifications (stubs; add `Resources/Sounds/master_alert.caf` for sound)
- Config & Utils
- **GitHub Actions** workflow for building an `.ipa` (you add Apple credentials)

> Bundle ID used: `com.alin.releacm` (change in Xcode if you want).

## How to open
1. In Xcode: **File → New → Project… → iOS App (SwiftUI)**, name it `ReleaCM`.
2. After the project is created, **drag the folders** in this repo (Views, Models, AI, ViewModel, Alerts, Utils, Config) into your project (choose "Copy items if needed").
3. Set Signing Team (Xcode → Target → Signing & Capabilities).
4. Select your iPhone and press ▶️.

## Build .ipa (GitHub Actions, no Mac required)
1. Push these files to a GitHub repo.
2. In repo → Settings → Secrets and variables → Actions → **New repository secret**:
   - `APPLE_ID` = your Apple ID email
   - `APP_SPECIFIC_PASSWORD` = app-specific password (create at appleid.apple.com → Security)
   - `TEAM_ID` = your Apple Developer Team ID
   - `BUNDLE_ID` = `com.alin.releacm` (or your chosen one)
3. The provided workflow `.github/workflows/ios_build.yml` uses macOS runners to build and export `.ipa`. The artifact will be available in the workflow run.

## Local notifications & sound
- On first launch, call `NotificationManager.shared.request()` once (e.g., from `DashboardView.onAppear`).
- Add a sound file at `Resources/Sounds/master_alert.caf` in your Xcode target for audible alert.

## Disclaimer
This starter doesn’t automate reading another app’s screen in the background; you must input spins or integrate your own data source. It focuses on logging, probability modeling, and alerts.