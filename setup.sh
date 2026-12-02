#!/usr/bin/env bash
# SmartHome app - one-step setup for macOS / Linux
# Usage:  bash setup.sh

set -e
cd "$(dirname "$0")"

step() { printf '\n\033[36m==> %s\033[0m\n' "$1"; }
ok()   { printf '\033[32m    OK: %s\033[0m\n' "$1"; }
warn() { printf '\033[33m    WARNING: %s\033[0m\n' "$1"; }
fail() { printf '\n\033[31mERROR: %s\033[0m\n' "$1"; exit 1; }

step "Checking Node.js"
command -v node >/dev/null || fail "Node.js is not installed. Get the LTS version from https://nodejs.org and re-run."
major=$(node -v | sed 's/v//' | cut -d. -f1)
[ "$major" -ge 20 ] || fail "Node $(node -v) is too old. Install version 20 or newer."
ok "Node $(node -v), npm $(npm -v)"

step "Installing project dependencies (this can take a few minutes)"
npm install || fail "npm install failed. Check your internet connection and try again."
ok "Dependencies installed"

step "Creating .env file"
if [ -f .env ]; then ok ".env already exists, leaving it alone"
else cp .env.example .env && ok "Created .env from .env.example (API keys are optional, see README)"; fi

step "Checking Android tools"
SDK="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
[ -d "$SDK" ] || SDK="$HOME/Android/Sdk"
if [ -x "$SDK/platform-tools/adb" ]; then
  ok "Android SDK found at $SDK"
  echo "    Add to your shell profile if missing: export ANDROID_HOME=\"$SDK\""
else
  warn "Android SDK not found. Install Android Studio and create an emulator in Device Manager."
fi
command -v java >/dev/null || [ -n "$JAVA_HOME" ] || warn "Java (JDK 17) not found. Android Studio bundles one."

printf '\n\033[32mSetup complete!\033[0m\n'
echo "Next: start your Android emulator, then run:  npm run android"
