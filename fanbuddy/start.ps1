param([ValidateRange(1, 65535)][int]$Port = 8765)

$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
$cache = Join-Path $PSScriptRoot 'cache'
$temp = Join-Path $cache 'temp'
$pipCache = Join-Path $cache 'pip'
New-Item -ItemType Directory -Force -Path $temp, $pipCache | Out-Null
$env:PIP_CACHE_DIR = $pipCache
$env:TEMP = $temp
$env:TMP = $temp
$env:PYTHONDONTWRITEBYTECODE = '1'
$venv = Join-Path $PSScriptRoot '.venv'
$localPython = Join-Path $venv 'Scripts\python.exe'
if (-not (Test-Path -LiteralPath $localPython)) {
    $versionCheck = 'import sys; sys.exit(0 if sys.version_info >= (3, 10) else 1)'
    $useLauncher = $false
    if (Get-Command py.exe -ErrorAction SilentlyContinue) {
        & py.exe -3 -c $versionCheck 2>$null
        $useLauncher = $LASTEXITCODE -eq 0
    }
    if ($useLauncher) {
        & py.exe -3 -m venv $venv
    } else {
        if (-not (Get-Command python.exe -ErrorAction SilentlyContinue)) {
            throw 'Install Python 3.10 or newer and add it to PATH, then start FanBuddy again.'
        }
        & python.exe -c $versionCheck
        if ($LASTEXITCODE -ne 0) {
            throw 'FanBuddy requires Python 3.10 or newer. Install a supported version and reopen PowerShell.'
        }
        & python.exe -m venv $venv
    }
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
& $localPython -c 'import sys; sys.exit(0 if sys.version_info >= (3, 10) else 1)'
if ($LASTEXITCODE -ne 0) {
    throw 'The existing .venv uses an unsupported Python version. Re-extract FanBuddy to a new folder and start it again.'
}
& $localPython -m pip show fastapi uvicorn *> $null
if ($LASTEXITCODE -ne 0) {
    & $localPython -m pip install -r requirements.txt
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
$keyFile = Join-Path $cache 'zhipu-key.dpapi'
if ((-not $env:FANBUDDY_ZHIPU_API_KEY) -and (Test-Path -LiteralPath $keyFile)) {
    $key = (Get-Content -LiteralPath $keyFile -Raw).Trim() | ConvertTo-SecureString
    $env:FANBUDDY_ZHIPU_API_KEY = [System.Net.NetworkCredential]::new('', $key).Password
}
& $localPython -m uvicorn app:app --host 127.0.0.1 --port $Port
exit $LASTEXITCODE


