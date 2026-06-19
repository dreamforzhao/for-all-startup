param(
  [string[]]$Ports = @('18080', '3000', '3001', '5173'),
  [string[]]$Urls = @()
)

$ErrorActionPreference = 'SilentlyContinue'

foreach ($port in $Ports) {
  $portNumber = [int]$port
  $connections = Get-NetTCPConnection -LocalPort $portNumber
  if ($connections) {
    $owners = $connections | Select-Object -ExpandProperty OwningProcess -Unique
    Write-Output "PORT $portNumber LISTENING owners=$($owners -join ',')"
  } else {
    Write-Output "PORT $portNumber CLOSED"
  }
}

foreach ($url in $Urls) {
  try {
    $response = Invoke-WebRequest -UseBasicParsing -Uri $url -TimeoutSec 5
    Write-Output "HTTP $url $($response.StatusCode)"
  } catch {
    Write-Output "HTTP $url ERROR $($_.Exception.Message)"
  }
}
