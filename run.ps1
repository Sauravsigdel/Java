param (
    [string]$ClassName = "JAVA_AWT.Main"
)

$root = $PSScriptRoot
$outDir = Join-Path $root "out"

if (!(Test-Path $outDir)) {
    Write-Host "'out' folder not found. Run .\build.ps1 first." -ForegroundColor Yellow
    exit 1
}

$resolvedClassName = $ClassName

# If user passes a short class name, resolve it from compiled classes in out/.
if ($ClassName -notmatch "\.") {
    $foundFiles = Get-ChildItem -Path $outDir -Recurse -Filter "$ClassName.class"
    if ($foundFiles.Count -eq 1) {
        $relative = $foundFiles[0].FullName.Substring($outDir.Length + 1)
        $resolvedClassName = ($relative -replace "\\", ".") -replace "\.class$", ""
    } elseif ($foundFiles.Count -gt 1) {
        Write-Host "Multiple classes named '$ClassName' found. Use package name (e.g. JAVA_AWT.$ClassName)." -ForegroundColor Yellow
        exit 1
    }
}

java -cp $outDir $resolvedClassName
