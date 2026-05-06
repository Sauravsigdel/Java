$ErrorActionPreference = "Stop"

$root = $PSScriptRoot
$outDir = Join-Path $root "out"
$srcDir = Join-Path $root "src"

if (!(Test-Path $outDir)) {
    New-Item -ItemType Directory -Force -Path $outDir | Out-Null
}

# Clean stale class files so package/folder refactors do not leave duplicates.
Get-ChildItem -Path $outDir -Recurse -File -Filter *.class -ErrorAction SilentlyContinue | Remove-Item -Force

$javaFiles = Get-ChildItem -Path $srcDir -Recurse -Filter *.java | Select-Object -ExpandProperty FullName

if (!$javaFiles -or $javaFiles.Count -eq 0) {
    Write-Host "No Java files found under src/." -ForegroundColor Yellow
    exit 1
}

javac -d $outDir $javaFiles
if ($LASTEXITCODE -eq 0) {
    Write-Host "Compilation successful." -ForegroundColor Green
} else {
    Write-Host "Compilation failed." -ForegroundColor Red
}
