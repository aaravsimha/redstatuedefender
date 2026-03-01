# Install Rojo from GitHub
Write-Host "Installing Rojo from GitHub..." -ForegroundColor Green

# Get latest release info
$releaseUrl = "https://api.github.com/repos/rojo-rbx/rojo/releases/latest"
Write-Host "Fetching latest release information..." -ForegroundColor Yellow

try {
    $release = Invoke-RestMethod -Uri $releaseUrl
    Write-Host "Latest version: $($release.tag_name)" -ForegroundColor Cyan
    
    # Find Windows x86_64 zip file (prefer x86_64 over aarch64)
    $windowsAssets = $release.assets | Where-Object { 
        $_.name -match "windows" -or $_.name -match "win" -or $_.name -match "x86_64-pc-windows"
    }
    
    # Prefer x86_64, fallback to any Windows build
    $windowsAsset = $windowsAssets | Where-Object { $_.name -match "x86_64" -and $_.name -notmatch "aarch64" } | Select-Object -First 1
    if (-not $windowsAsset) {
        $windowsAsset = $windowsAssets | Where-Object { $_.name -notmatch "aarch64" } | Select-Object -First 1
    }
    if (-not $windowsAsset) {
        $windowsAsset = $windowsAssets | Select-Object -First 1
    }
    
    if (-not $windowsAsset) {
        Write-Host "Error: Could not find Windows release. Available assets:" -ForegroundColor Red
        $release.assets | ForEach-Object { Write-Host "  - $($_.name)" }
        exit 1
    }
    
    Write-Host "Found: $($windowsAsset.name)" -ForegroundColor Green
    Write-Host "Download URL: $($windowsAsset.browser_download_url)" -ForegroundColor Cyan
    
    # Create temp directory
    $tempDir = Join-Path $env:TEMP "rojo-install"
    if (Test-Path $tempDir) {
        Remove-Item $tempDir -Recurse -Force
    }
    New-Item -ItemType Directory -Path $tempDir | Out-Null
    
    # Download file
    $zipPath = Join-Path $tempDir $windowsAsset.name
    Write-Host "Downloading to: $zipPath" -ForegroundColor Yellow
    Invoke-WebRequest -Uri $windowsAsset.browser_download_url -OutFile $zipPath
    
    # Extract
    Write-Host "Extracting..." -ForegroundColor Yellow
    Expand-Archive -Path $zipPath -DestinationPath $tempDir -Force
    
    # Find rojo.exe
    $rojoExe = Get-ChildItem -Path $tempDir -Filter "rojo.exe" -Recurse | Select-Object -First 1
    
    if (-not $rojoExe) {
        Write-Host "Error: rojo.exe not found in archive" -ForegroundColor Red
        exit 1
    }
    
    # Install to local bin directory (or user's PATH)
    $installDir = Join-Path $env:USERPROFILE "AppData\Local\rojo"
    if (-not (Test-Path $installDir)) {
        New-Item -ItemType Directory -Path $installDir | Out-Null
    }
    
    Copy-Item $rojoExe.FullName -Destination $installDir -Force
    $rojoPath = Join-Path $installDir "rojo.exe"
    
    Write-Host "`nRojo installed to: $rojoPath" -ForegroundColor Green
    Write-Host "`nTo use Rojo, add this to your PATH or use the full path:" -ForegroundColor Yellow
    Write-Host "  $rojoPath" -ForegroundColor Cyan
    
    # Check if it's in PATH
    $inPath = $env:PATH -split ';' | Where-Object { $_ -eq $installDir }
    if (-not $inPath) {
        Write-Host "`nTo add Rojo to your PATH permanently, run:" -ForegroundColor Yellow
        Write-Host "  [Environment]::SetEnvironmentVariable('Path', `$env:Path + ';$installDir', 'User')" -ForegroundColor Cyan
        Write-Host "`nOr manually add this directory to your PATH:" -ForegroundColor Yellow
        Write-Host "  $installDir" -ForegroundColor Cyan
    }
    
    # Test installation
    Write-Host "`nTesting installation..." -ForegroundColor Yellow
    & $rojoPath --version
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`nRojo installed successfully!" -ForegroundColor Green
    } else {
        Write-Host "`nWarning: Rojo may not be working correctly" -ForegroundColor Yellow
    }
    
    # Cleanup
    Remove-Item $tempDir -Recurse -Force
    
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
    exit 1
}
