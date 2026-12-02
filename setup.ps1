# SmartHome app - one-step setup for Windows (PowerShell)
# Usage:  right-click -> "Run with PowerShell"   or   .\setup.ps1
# If scripts are blocked:  powershell -ExecutionPolicy Bypass -File .\setup.ps1

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

function Step($msg) { Write-Host "`n==> $msg" -ForegroundColor Cyan }
function Ok($msg)   { Write-Host "    OK: $msg" -ForegroundColor Green }
function Warn($msg) { Write-Host "    WARNING: $msg" -ForegroundColor Yellow }
function Fail($msg) { Write-Host "`nERROR: $msg" -ForegroundColor Red; Read-Host "Press Enter to close"; exit 1 }

# 1. Node.js
Step "Checking Node.js"
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Fail "Node.js is not installed. Download the LTS version from https://nodejs.org, install it, then run this script again."
}
$nodeMajor = [int]((node -v).TrimStart('v').Split('.')[0])
if ($nodeMajor -lt 20) { Fail "Node.js $(node -v) is too old. Please install version 20 or newer from https://nodejs.org" }
Ok "Node $(node -v), npm $(npm -v)"

# 2. Dependencies
Step "Installing project dependencies (this can take a few minutes)"
npm install
if ($LASTEXITCODE -ne 0) { Fail "npm install failed. Check your internet connection and try again." }
Ok "Dependencies installed"

# 3. Environment file
Step "Creating .env file"
if (Test-Path ".env") {
    Ok ".env already exists, leaving it alone"
} else {
    Copy-Item ".env.example" ".env"
    Ok "Created .env from .env.example (API keys are optional, see README)"
}

# 4. Android tooling (needed to run on an emulator)
Step "Checking Android tools"
$sdk = if ($env:ANDROID_HOME) { $env:ANDROID_HOME } else { "$env:LOCALAPPDATA\Android\Sdk" }
if (Test-Path "$sdk\platform-tools\adb.exe") {
    Ok "Android SDK found at $sdk"
    if (-not $env:ANDROID_HOME) {
        [Environment]::SetEnvironmentVariable("ANDROID_HOME", $sdk, "User")
        $env:ANDROID_HOME = $sdk
        Ok "Set ANDROID_HOME for you"
    }
    $avds = & "$sdk\emulator\emulator.exe" -list-avds
    if ($avds) { Ok "Emulator(s) available: $($avds -join ', ')" }
    else { Warn "No emulator found. In Android Studio: Device Manager -> Create Device." }
} else {
    Warn "Android SDK not found. Install Android Studio (https://developer.android.com/studio) and create an emulator in Device Manager."
}
if (-not (Get-Command java -ErrorAction SilentlyContinue) -and -not $env:JAVA_HOME) {
    Warn "Java (JDK 17) not found. Android Studio bundles one; if the build complains, install JDK 17."
}

Write-Host "`nSetup complete!" -ForegroundColor Green
Write-Host "Next: start your Android emulator, then run:  npm run android"
Read-Host "Press Enter to close"
