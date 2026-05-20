param(
    [string]$TomcatHome = $env:TOMCAT_HOME
)

if ([string]::IsNullOrWhiteSpace($TomcatHome) -or !(Test-Path $TomcatHome)) {
    Write-Host "Set TOMCAT_HOME to your Tomcat install folder before running deploy.ps1." -ForegroundColor Yellow
    exit 1
}

$webappSource = Join-Path $PSScriptRoot "target\webapp"
if (!(Test-Path $webappSource)) {
    Write-Host "Built webapp not found. Run build.ps1 first." -ForegroundColor Yellow
    exit 1
}

$deployPath = Join-Path $TomcatHome "webapps\tomcat-practice"
if (Test-Path $deployPath) {
    Remove-Item $deployPath -Recurse -Force
}

Copy-Item $webappSource $deployPath -Recurse -Force
Write-Host "Copied exploded app to Tomcat webapps\tomcat-practice." -ForegroundColor Green