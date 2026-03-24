Write-Host "Building program with full static linking..." -ForegroundColor Cyan

$gpp = "C:\msys64\ucrt64\bin\g++.exe"
$env:PATH = "C:\msys64\ucrt64\bin;$env:PATH"

# Статическая линковка всех библиотек
& $gpp main.cpp -o main.exe -static

if ($LASTEXITCODE -eq 0) {
    Write-Host "Build successful!" -ForegroundColor Green
} else {
    Write-Host "Build failed!" -ForegroundColor Red
}

Read-Host "`nPress Enter to exit"