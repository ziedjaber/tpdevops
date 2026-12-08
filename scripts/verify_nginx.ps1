$ErrorActionPreference = "Stop"
$url = "http://localhost:8888/health"
$instances = @{}

Write-Host "Testing load balancing at $url"
for ($i = 1; $i -le 12; $i++) {
    $response = Invoke-RestMethod -Uri $url -Method Get
    $instance = [string]$response.instance
    if (-not $instances.ContainsKey($instance)) {
        $instances[$instance] = 0
    }
    $instances[$instance]++
    Write-Host ("Request {0}: {1}" -f $i, $instance)
}

Write-Host ""
Write-Host "Distribution:"
$instances.GetEnumerator() | Sort-Object Name | ForEach-Object {
    Write-Host ("  {0}: {1}" -f $_.Name, $_.Value)
}

if ($instances.ContainsKey("app1") -and $instances.ContainsKey("app2")) {
    Write-Host "VERIFIED: both FastAPI instances received traffic."
    exit 0
}

Write-Error "NOT VERIFIED: Nginx did not distribute traffic to both instances."
