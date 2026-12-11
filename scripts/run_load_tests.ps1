param(
    [ValidateSet("A", "B", "C", "D")]
    [string]$Scenario = "C",
    [ValidateSet(10, 50, 100)]
    [int]$Users = 50,
    [int]$SpawnRate = 5,
    [string]$Duration = "2m"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$locustFile = Join-Path $root "locust\locustfile.py"
$resultDir = Join-Path $root "locust\results"
New-Item -ItemType Directory -Force -Path $resultDir | Out-Null

$hostUrl = switch ($Scenario) {
    "A" { "http://localhost:8001" }
    "B" { "http://localhost:8002" }
    "C" { "http://localhost:8888" }
    "D" { "http://localhost:8888" }
}

if ($Scenario -eq "D") {
    Write-Host "Scenario D: stop app1 before running the test."
    Write-Host "Command: docker compose stop app1"
}

$csvPrefix = Join-Path $resultDir ("scenario-" + $Scenario + "-" + $Users + "users")

Write-Host "Running $Scenario: $Users users, spawn $SpawnRate/s, duration $Duration"
locust `
    -f $locustFile `
    --host $hostUrl `
    --headless `
    --users $Users `
    --spawn-rate $SpawnRate `
    --run-time $Duration `
    --only-summary `
    --csv $csvPrefix
