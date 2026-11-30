[CmdletBinding()]
param([string]$ApiBaseUrl = $env:ROND_TRACK_API_BASE_URL)
$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($ApiBaseUrl)) {
  Write-Host 'LIVE API CHECK SKIPPED: set ROND_TRACK_API_BASE_URL to a reachable API.' -ForegroundColor Yellow
  exit 0
}
$base = $ApiBaseUrl.TrimEnd('/')
$email = ('mobile-auth-' + [guid]::NewGuid().ToString('N') + '@example.test')
$password = ([guid]::NewGuid().ToString('N') + 'Aa!')

function Invoke-Api {
  param([string]$Method, [string]$Path, [object]$Body = $null, [hashtable]$Headers = @{}, [int[]]$Expected = @(200))
  $parameters = @{ Method = $Method; Uri = ($base + $Path); Headers = $Headers; ErrorAction = 'Stop' }
  if ($null -ne $Body) {
    $parameters.ContentType = 'application/json'
    $parameters.Body = ($Body | ConvertTo-Json -Depth 8 -Compress)
  }
  try {
    $response = Invoke-WebRequest @parameters
    if ($Expected -notcontains [int]$response.StatusCode) { throw "Unexpected HTTP $($response.StatusCode) for $Path" }
    return $response
  } catch {
    $status = 0
    if ($_.Exception.Response -and $_.Exception.Response.StatusCode) { $status = [int]$_.Exception.Response.StatusCode }
    if ($Expected -contains $status) { return $_.Exception.Response }
    throw
  }
}

Write-Host "Checking register/login/refresh/logout against $base" -ForegroundColor Cyan
$registered = Invoke-Api -Method Post -Path '/api/v1/auth/register' -Body @{ fullName = 'RondiTrack Mobile Contract Test'; email = $email; password = $password } -Expected @(201)
$registerJson = $registered.Content | ConvertFrom-Json
if ($registerJson.email -ne $email) { throw 'Registration did not return the created email.' }
if ($registered.Headers['Set-Cookie']) { throw 'Registration unexpectedly issued an auth cookie.' }

$login = Invoke-Api -Method Post -Path '/api/v1/auth/login' -Body @{ email = $email; password = $password } -Expected @(200)
$loginJson = $login.Content | ConvertFrom-Json
$cookieHeader = @($login.Headers['Set-Cookie']) -join '; '
if ([string]::IsNullOrWhiteSpace($loginJson.accessToken) -or $cookieHeader -notmatch 'refresh_token=') { throw 'Login did not return accessToken and refresh_token.' }
$cookie = (($cookieHeader -split ';')[0]).Trim()
$null = Invoke-Api -Method Get -Path '/api/v1/me/home' -Headers (@{ Authorization = "Bearer $($loginJson.accessToken)" }) -Expected @(200)

$refresh = Invoke-Api -Method Post -Path '/api/v1/auth/refresh' -Headers (@{ Cookie = $cookie }) -Expected @(200)
$refreshJson = $refresh.Content | ConvertFrom-Json
$refreshCookieHeader = @($refresh.Headers['Set-Cookie']) -join '; '
if ([string]::IsNullOrWhiteSpace($refreshJson.accessToken) -or $refreshCookieHeader -notmatch 'refresh_token=') { throw 'Refresh did not rotate the token/cookie.' }
$rotatedCookie = (($refreshCookieHeader -split ';')[0]).Trim()
if ($rotatedCookie -eq $cookie) { throw 'Refresh cookie did not rotate.' }
$null = Invoke-Api -Method Get -Path '/api/v1/me/home' -Headers (@{ Authorization = "Bearer $($refreshJson.accessToken)" }) -Expected @(200)
$null = Invoke-Api -Method Post -Path '/api/v1/auth/logout' -Headers (@{ Cookie = $rotatedCookie }) -Expected @(204)
$null = Invoke-Api -Method Post -Path '/api/v1/auth/refresh' -Headers (@{ Cookie = $rotatedCookie }) -Expected @(401)
Write-Host 'LIVE API AUTH CONTRACT PASSED.' -ForegroundColor Green
