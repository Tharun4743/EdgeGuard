@echo off
setlocal
cd /d "%~dp0"

echo [EdgeGuard] Checking frontend dependencies...
pushd frontend
if not exist node_modules (
    echo [EdgeGuard] Installing frontend dependencies...
    call npm install
    if errorlevel 1 (
        popd
        echo [EdgeGuard] Frontend dependency installation failed.
        exit /b 1
    )
)
popd

echo [EdgeGuard] Starting Spring Boot + ONNX backend on port 8080...
start "EdgeGuard Backend" cmd /k "cd /d "%~dp0backend" && call mvnw.cmd spring-boot:run"

echo [EdgeGuard] Starting React + Vite NSOC frontend on port 5173...
cd /d "%~dp0frontend"
call npm run dev