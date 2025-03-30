@echo off
echo 🚀 Checking Node.js installation...

:: Check if node exists
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ⚠️ Node.js not found. Installing Node.js v18...

    :: Download Node.js v18 installer (LTS) from official site
    set NODE_URL=https://nodejs.org/dist/v18.17.1/node-v18.17.1-x64.msi
    set NODE_INSTALLER=node-v18.17.1-x64.msi

    echo 📥 Downloading Node.js v18...
    powershell -Command "Invoke-WebRequest -Uri %NODE_URL% -OutFile %NODE_INSTALLER%"

    echo 💾 Installing Node.js v18...
    msiexec /i %NODE_INSTALLER% /quiet /norestart

    echo 🧹 Cleaning up installer...
    del %NODE_INSTALLER%

    echo ✅ Node.js v18 installed successfully!
) else (
    echo ✅ Node.js already installed.
)

:: Step 1: Install dependencies
echo 📦 Running npm install...
call npm install

:: Step 2: Run the dev server in a new terminal window
echo ▶️ Running npm run dev...
start cmd /k "npm run dev"

:: Step 3: Wait for server to start
timeout /t 5 >nul

:: Step 4: Open in Chrome
echo 🌐 Opening http://localhost:3000 in Chrome...
start chrome http://localhost:3000

echo 🎉 Setup complete!
pause
