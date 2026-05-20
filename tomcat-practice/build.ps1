Set-Location $PSScriptRoot

$tomcatHome = $env:TOMCAT_HOME
if ([string]::IsNullOrWhiteSpace($tomcatHome) -or !(Test-Path $tomcatHome)) {
	Write-Host "Set TOMCAT_HOME to your Tomcat install folder before running build.ps1." -ForegroundColor Yellow
	exit 1
}

$servletApi = Join-Path $tomcatHome "lib\jakarta.servlet-api.jar"
if (!(Test-Path $servletApi)) {
	$servletApi = Join-Path $tomcatHome "lib\servlet-api.jar"
}
if (!(Test-Path $servletApi)) {
	Write-Host "Could not find servlet-api.jar under $tomcatHome\lib." -ForegroundColor Yellow
	exit 1
}

$classesDir = Join-Path $PSScriptRoot "target\webapp\WEB-INF\classes"
$webappDir = Join-Path $PSScriptRoot "target\webapp"

if (Test-Path $webappDir) {
	Remove-Item $webappDir -Recurse -Force
}

New-Item -ItemType Directory -Force -Path $classesDir | Out-Null

$javaFiles = Get-ChildItem -Path (Join-Path $PSScriptRoot "src\main\java") -Recurse -Filter *.java | Select-Object -ExpandProperty FullName
if (!$javaFiles -or $javaFiles.Count -eq 0) {
	Write-Host "No Java files found under src\main\java." -ForegroundColor Yellow
	exit 1
}

& javac -encoding UTF-8 -cp $servletApi -d $classesDir $javaFiles
if ($LASTEXITCODE -ne 0) {
	Write-Host "Java compilation failed." -ForegroundColor Red
	exit 1
}

Copy-Item -Path (Join-Path $PSScriptRoot "src\main\webapp\*") -Destination $webappDir -Recurse -Force
Write-Host "Built exploded webapp at target\webapp." -ForegroundColor Green