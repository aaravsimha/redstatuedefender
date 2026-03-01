# Test Rojo Server Connection
Write-Host "Testing Rojo Server Connection..." -ForegroundColor Cyan
Write-Host ""

# Check if server is running
Write-Host "1. Checking for listening ports..." -ForegroundColor Yellow
$ports = Get-NetTCPConnection -State Listen -ErrorAction SilentlyContinue | Where-Object { $_.LocalPort -ge 34870 -and $_.LocalPort -le 34880 }
if ($ports) {
    Write-Host "   Found listening ports:" -ForegroundColor Green
    $ports | ForEach-Object { Write-Host "   - Port $($_.LocalPort) on $($_.LocalAddress)" -ForegroundColor Green }
} else {
    Write-Host "   No Rojo server found on ports 34870-34880" -ForegroundColor Red
    Write-Host "   Server may not be running!" -ForegroundColor Red
}

Write-Host ""
Write-Host "2. Testing connection to localhost:34872..." -ForegroundColor Yellow
try {
    $connection = Test-NetConnection -ComputerName localhost -Port 34872 -WarningAction SilentlyContinue
    if ($connection.TcpTestSucceeded) {
        Write-Host "   Connection successful!" -ForegroundColor Green
    } else {
        Write-Host "   Connection failed - server not responding" -ForegroundColor Red
    }
} catch {
    Write-Host "   Connection failed: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "3. Checking project file..." -ForegroundColor Yellow
if (Test-Path "default.project.json") {
    Write-Host "   Project file found: OK" -ForegroundColor Green
    try {
        $project = Get-Content "default.project.json" | ConvertFrom-Json
        Write-Host "   Project name: $($project.name)" -ForegroundColor Green
        Write-Host "   Project file is valid JSON: OK" -ForegroundColor Green
    } catch {
        Write-Host "   ERROR: Project file is not valid JSON!" -ForegroundColor Red
        Write-Host "   $_" -ForegroundColor Red
    }
} else {
    Write-Host "   ERROR: default.project.json not found!" -ForegroundColor Red
}

Write-Host ""
Write-Host "4. Checking source files..." -ForegroundColor Yellow
$requiredFiles = @(
    "src/ServerScriptService/EntitySpawner.server.lua",
    "src/ServerScriptService/CombatSystem.server.lua",
    "src/ServerScriptService/StatSystem.server.lua",
    "src/ReplicatedStorage/Modules/StatLevels.lua",
    "src/ReplicatedStorage/Modules/EntityConfig.lua"
)

$missingFiles = @()
foreach ($file in $requiredFiles) {
    if (Test-Path $file) {
        Write-Host "   ✓ $file" -ForegroundColor Green
    } else {
        Write-Host "   ✗ $file (MISSING)" -ForegroundColor Red
        $missingFiles += $file
    }
}

if ($missingFiles.Count -eq 0) {
    Write-Host "   All required files present: OK" -ForegroundColor Green
} else {
    Write-Host "   WARNING: Some files are missing!" -ForegroundColor Yellow
}

Write-Host ""
Write-Host ("=" * 50) -ForegroundColor Cyan
Write-Host "SUMMARY" -ForegroundColor Cyan
Write-Host ("=" * 50) -ForegroundColor Cyan

if ($ports) {
    Write-Host "✓ Server appears to be running" -ForegroundColor Green
    Write-Host ""
    Write-Host "Try connecting in Studio with:" -ForegroundColor Yellow
    Write-Host "  localhost:34872" -ForegroundColor Cyan
    Write-Host "  or" -ForegroundColor Yellow
    Write-Host "  127.0.0.1:34872" -ForegroundColor Cyan
} else {
    Write-Host "✗ Server does not appear to be running" -ForegroundColor Red
    Write-Host ""
    Write-Host "To start the server, run:" -ForegroundColor Yellow
    Write-Host "  cd 'C:\Sangram Coding\Copy Helper\roblox-game'" -ForegroundColor Cyan
    Write-Host "  C:\Users\sangr\AppData\Local\rojo\rojo.exe serve" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Or double-click: start-rojo.bat" -ForegroundColor Cyan
}

Write-Host ""
