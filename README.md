# SmartHome App

A React Native mobile app built with [Expo](https://expo.dev) and React Navigation. It includes voice commands (speech recognition + text-to-speech), maps/location, audio and video playback, and a local mock backend (optional Supabase).

## What you need first

| Tool | Why | Get it |
|------|-----|--------|
| **Node.js 20+** (LTS) | Runs the project tools | https://nodejs.org |
| **Android Studio** | Provides the Android emulator and SDK | https://developer.android.com/studio |
| **An Android emulator** | A virtual phone to run the app | Android Studio -> *Device Manager* -> *Create Device* |

> This app uses native modules (speech recognition, maps), so it **cannot run in Expo Go**. The commands below build a "development build" and install it on your emulator.

## Quick start

### 1. Run the setup script

**Windows** (PowerShell):
```powershell
.\setup.ps1
```
If Windows blocks it:
```powershell
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

**macOS / Linux**:
```bash
bash setup.sh
```

The script checks your Node version, installs all dependencies (`npm install`), creates your `.env` file, and checks that the Android tools are present.

### 2. Start an emulator

Open Android Studio -> *Device Manager* -> press the **Play** button next to a device. Wait until the home screen appears.

### 3. Run the app

```bash
npm run android
```

The first build takes **5-15 minutes** (it compiles the native Android app). Later runs are much faster. The app opens on the emulator automatically.

If the app is already installed and you only want the dev server:
```bash
npm start
```
then press `a` in the terminal.

## Optional configuration (`.env`)

The setup script copies `.env.example` to `.env`. **The app works with everything blank** (it uses a local mock backend). Fill these in only if you need them:

| Variable | Purpose |
|----------|---------|
| `EXPO_PUBLIC_STT_PROVIDER` | Speech-to-text provider (`whisper`) |
| `EXPO_PUBLIC_OPENAI_API_KEY` | OpenAI key for Whisper transcription (development only) |
| `EXPO_PUBLIC_STT_PROXY_URL` | Your own transcription endpoint instead of a direct key |
| `EXPO_PUBLIC_SUPABASE_URL` / `EXPO_PUBLIC_SUPABASE_ANON_KEY` | Use a real Supabase backend |

Never commit your `.env` file or share API keys. Restart the dev server after changing it.

## Useful commands

| Command | What it does |
|---------|--------------|
| `npm run android` | Build and run on the Android emulator |
| `npm start` | Start the dev server only |
| `npm run lint` | Check code style |
| `npx tsc --noEmit` | Type-check |
| `npx expo-doctor` | Diagnose dependency/config problems |

## Troubleshooting

- **`node` / `npm` not recognized** - Install Node.js, then close and reopen your terminal.
- **`ANDROID_HOME` / `adb` not found** - Install Android Studio and run the setup script again (on Windows it sets `ANDROID_HOME` for you; reopen your terminal afterwards).
- **"No emulator / device found"** - Start the emulator first (step 2). Check with `adb devices`; it should list `emulator-5554`.
- **Build fails with a Java error** - Use JDK 17 (bundled with Android Studio).
- **App is stuck on a white screen / strange cache errors** - Run `npx expo start --clear`.
- **Dependency errors** - Delete the `node_modules` folder and run the setup script again, or run `npx expo install --fix`.
- **Microphone does not work in the emulator** - In the emulator's side panel: *... -> Microphone* and enable "Virtual microphone uses host audio input".

## Project layout

```
App.tsx / index.ts   App entry points
src/
  components/        Reusable UI pieces
  screens/           App screens
  navigation/        Navigation setup
  context/ hooks/    Shared state and custom hooks
  services/          Backend, speech and device logic
  tasks/             Background tasks
  config.ts          Reads the .env settings
docs/CODE_WALKTHROUGH.md   Detailed code tour
```

## License

See [LICENSE](LICENSE).
