# Mobile-Application-Project

SmartHome mobile app built with Expo / React Native (TypeScript).

## Setup

```bash
npm install
cp .env.example .env     # fill in any values you need (Supabase, speech provider)
```

## Google Maps SDK API key

The app uses `react-native-maps`, which needs a Google Maps API key on Android (and on iOS if you use the Google provider). The key is **not** committed to the repo. `app.config.snippet.json` only contains the placeholder `YOUR_GOOGLE_MAPS_API_KEY`.

### 1. Create the key

1. Open the [Google Cloud Console](https://console.cloud.google.com/) and create or select a project.
2. Make sure billing is enabled on the project (Google Maps requires it, though there is a free monthly credit).
3. Go to **APIs & Services > Library** and enable:
   - **Maps SDK for Android**
   - **Maps SDK for iOS** (only if you build for iOS)
4. Go to **APIs & Services > Credentials > Create credentials > API key** and copy the key.

### 2. Restrict the key (recommended)

In the key's settings, under **Application restrictions**, choose **Android apps** and add:

- Package name: the `android.package` value in your `app.json` (`app.config.snippet.json` uses `com.group14.smarthome`; use whichever one you actually build with).
- SHA-1 certificate fingerprint: get your debug fingerprint with
  ```bash
  cd android && ./gradlew signingReport
  ```
  (On Windows: `gradlew signingReport`.) Run `npx expo prebuild` first if the `android` folder does not exist yet.

Under **API restrictions**, limit the key to the Maps SDK(s) above.

### 3. Link the key to the app

`app.json` does not contain a maps entry yet. Copy the Google Maps entries from `app.config.snippet.json` into the `expo` object of `app.json`, replacing the placeholder with your key:

```json
{
  "expo": {
    "android": {
      "config": {
        "googleMaps": { "apiKey": "YOUR_REAL_KEY_HERE" }
      }
    },
    "ios": {
      "config": {
        "googleMapsApiKey": "YOUR_REAL_KEY_HERE"
      }
    }
  }
}
```

Merge these into the existing `android` and `ios` blocks rather than replacing them.

> **Do not commit your real key.** Either keep this change local, or commit only the placeholder. If a key is ever pushed by accident, delete it in Google Cloud Console and create a new one.

### 4. Rebuild the native app

The key is baked into the native build, so Expo Go and a running dev server will not pick it up. After changing the key, rebuild:

```bash
npx expo prebuild --clean
npm run android      # runs expo run:android
npm run ios          # runs expo run:ios (macOS only)
```

### Troubleshooting

- **Blank grey map on Android:** the key is missing, the Maps SDK for Android is not enabled, or the package name / SHA-1 restriction does not match your build.
- **Works on one machine only:** each machine's debug keystore has a different SHA-1; add each fingerprint to the key's restrictions.
- **Changes have no effect:** you must rebuild the native app (step 4) after editing `app.json`.

## Running the app

```bash
npm start            # Expo dev server
npm run android      # native Android build
npm run ios          # native iOS build
npm run web          # web
npm run lint
```
